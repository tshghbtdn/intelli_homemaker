import 'package:intelli_homemaker_server/src/generated/protocol.dart';
import 'package:intelli_homemaker_server/src/services/fridge_item_service.dart';
import 'package:intelli_homemaker_server/src/services/service_exceptions.dart';
import 'package:serverpod/serverpod.dart';

class FridgeStatsService {
  /// Lấy báo cáo biến động thực phẩm của nhóm [familyGroupId] trong [year]/[month].
  Future<List<FridgeFoodMonthlyStat>> getMonthlyStats(
    Session session,
    UuidValue familyGroupId, {
    required int year,
    required int month,
  }) async {
    if (month < 1 || month > 12) {
      throw const ValidationException('Tháng không hợp lệ (1-12).');
    }

    final startOfMonth = DateTime(year, month, 1);
    final startOfNextMonth = DateTime(year, month + 1, 1);

    final allUnits = await MeasuringUnit.db.find(session);
    final unitMap = <UuidValue, MeasuringUnit>{
      for (final u in allUnits)
        if (u.id != null) u.id!: u,
    };
    final unitByName = <String, MeasuringUnit>{
      for (final u in allUnits) u.name.trim().toLowerCase(): u,
    };

    final currentFridgeItems = await FridgeItem.db.find(
      session,
      where: (t) => t.familyId.equals(familyGroupId),
      include: FridgeItem.include(
        foodItem: FoodItem.include(),
        measuringUnit: MeasuringUnit.include(),
      ),
    );

    final transactions = await FridgeTransaction.db.find(
      session,
      where: (t) => t.familyId.equals(familyGroupId),
      include: FridgeTransaction.include(
        foodItem: FoodItem.include(),
        measuringUnit: MeasuringUnit.include(),
      ),
      orderBy: (t) => t.createdAt,
    );

    final foodMap = <UuidValue, FoodItem>{};
    final preferredUnitByFood = <UuidValue, MeasuringUnit>{};
    final currentStockItemsByFood = <UuidValue, List<FridgeItem>>{};
    final txInMonthByFood = <UuidValue, List<FridgeTransaction>>{};
    final txAfterMonthByFood = <UuidValue, List<FridgeTransaction>>{};

    for (final item in currentFridgeItems) {
      if (item.foodItem != null) {
        foodMap[item.foodItemId] = item.foodItem!;
      }
      if (item.measuringUnit != null) {
        preferredUnitByFood[item.foodItemId] = item.measuringUnit!;
      }
      currentStockItemsByFood.putIfAbsent(item.foodItemId, () => []).add(item);
    }

    for (final tx in transactions) {
      if (tx.foodItem != null) {
        foodMap[tx.foodItemId] = tx.foodItem!;
      }
      if (!preferredUnitByFood.containsKey(tx.foodItemId) &&
          tx.measuringUnit != null) {
        preferredUnitByFood[tx.foodItemId] = tx.measuringUnit!;
      }

      final ts = tx.createdAt ?? DateTime.now();
      if (!ts.isBefore(startOfMonth) && ts.isBefore(startOfNextMonth)) {
        txInMonthByFood.putIfAbsent(tx.foodItemId, () => []).add(tx);
      } else if (!ts.isBefore(startOfNextMonth)) {
        txAfterMonthByFood.putIfAbsent(tx.foodItemId, () => []).add(tx);
      }
    }

    // Ưu tiên đơn vị cố định do Admin gán trên FoodItem làm đơn vị chuẩn duy nhất
    for (final entry in foodMap.entries) {
      final lockedUnitName = FridgeItemService.extractUnitName(
        entry.value.description,
      );
      if (lockedUnitName != null) {
        final matchedUnit = unitByName[lockedUnitName.toLowerCase()];
        if (matchedUnit != null) {
          preferredUnitByFood[entry.key] = matchedUnit;
        }
      }
    }

    final results = <FridgeFoodMonthlyStat>[];

    for (final entry in txInMonthByFood.entries) {
      final foodId = entry.key;
      final monthTxs = entry.value;
      final food = foodMap[foodId];
      if (food == null) continue;

      final targetUnit = preferredUnitByFood[foodId];
      final lockedName = FridgeItemService.extractUnitName(food.description);
      final targetUnitName = lockedName ?? targetUnit?.name ?? 'phần';

      double currentStock = 0;
      for (final fi in currentStockItemsByFood[foodId] ?? const <FridgeItem>[]) {
        currentStock += _convertQuantity(
          fi.quantity ?? 0,
          fi.measuringUnit,
          targetUnit,
          unitMap,
        );
      }

      double netAfterMonth = 0;
      for (final tx in txAfterMonthByFood[foodId] ?? const <FridgeTransaction>[]) {
        netAfterMonth += _convertQuantity(
          tx.quantityChange,
          tx.measuringUnit,
          targetUnit,
          unitMap,
        );
      }

      double totalAdded = 0;
      double totalConsumed = 0;
      double netInMonth = 0;
      final statEntries = <FridgeStatEntry>[];

      for (final tx in monthTxs) {
        // Bỏ qua các giao dịch lịch sử không cùng hệ đơn vị để tránh cộng sai đơn vị
        if (!_isCompatibleUnit(tx.measuringUnit, targetUnit, unitMap)) {
          continue;
        }

        final convertedDelta = _convertQuantity(
          tx.quantityChange,
          tx.measuringUnit,
          targetUnit,
          unitMap,
        );
        netInMonth += convertedDelta;
        if (convertedDelta > 0) {
          totalAdded += convertedDelta;
        } else if (convertedDelta < 0) {
          totalConsumed += convertedDelta.abs();
        }

        statEntries.add(
          FridgeStatEntry(
            timestamp: tx.createdAt ?? startOfMonth,
            quantityChange: _round2(convertedDelta),
            unitName: targetUnitName,
          ),
        );
      }

      if (statEntries.isEmpty) continue;

      final rawClosing = currentStock - netAfterMonth;
      final closingQuantity = rawClosing < 0 ? 0.0 : _round2(rawClosing);
      final rawOpening = closingQuantity - netInMonth;
      final openingQuantity = rawOpening < 0 ? 0.0 : _round2(rawOpening);

      results.add(
        FridgeFoodMonthlyStat(
          foodItem: food,
          unitName: targetUnitName,
          openingQuantity: openingQuantity,
          totalAdded: _round2(totalAdded),
          totalConsumed: _round2(totalConsumed),
          closingQuantity: closingQuantity,
          entries: statEntries,
        ),
      );
    }

    results.sort(
      (a, b) => b.entries.last.timestamp.compareTo(a.entries.last.timestamp),
    );
    return results;
  }

  bool _isCompatibleUnit(
    MeasuringUnit? from,
    MeasuringUnit? to,
    Map<UuidValue, MeasuringUnit> unitMap,
  ) {
    if (from == null || to == null) return true;
    if (from.id == to.id) return true;
    final fromRoot = _resolveRoot(from, unitMap);
    final toRoot = _resolveRoot(to, unitMap);
    return fromRoot.rootId == toRoot.rootId && toRoot.factorToRoot != 0;
  }

  double _convertQuantity(
    double qty,
    MeasuringUnit? from,
    MeasuringUnit? to,
    Map<UuidValue, MeasuringUnit> unitMap,
  ) {
    if (from == null || to == null || from.id == to.id) return qty;

    final fromRoot = _resolveRoot(from, unitMap);
    final toRoot = _resolveRoot(to, unitMap);
    // Không cùng hệ quy đổi (ví dụ bó vs g) -> không được cộng gộp
    if (fromRoot.rootId != toRoot.rootId || toRoot.factorToRoot == 0) {
      return 0.0;
    }
    return qty * fromRoot.factorToRoot / toRoot.factorToRoot;
  }

  ({UuidValue? rootId, double factorToRoot}) _resolveRoot(
    MeasuringUnit unit,
    Map<UuidValue, MeasuringUnit> unitMap,
  ) {
    var current = unit;
    var factor = 1.0;
    final visited = <UuidValue>{};

    while (true) {
      final currentId = current.id;
      if (currentId != null && !visited.add(currentId)) break;

      final parentId = current.baseUnitId;
      if (currentId != null && parentId == currentId) break;

      final parent = unitMap[parentId];
      if (parent == null) break;

      factor *= current.scaleFactor ?? 1.0;
      current = parent;
    }
    return (rootId: current.id, factorToRoot: factor);
  }

  double _round2(double value) => (value * 100).roundToDouble() / 100;
}