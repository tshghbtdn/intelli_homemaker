import 'dart:async';

import 'package:flutter/foundation.dart' hide Category;
import 'package:intelli_homemaker_client/intelli_homemaker_client.dart';

import '../../client.dart';
import '../../shared/utils/catalog_fetch_helper.dart';

enum AdminSection { overview, users, foods, categories, recipes }

class AdminItem {
  AdminItem({
    this.id,
    required this.name,
    required this.detail,
    required this.extra,
    this.active = true,
    this.imageBytes,
    this.categoryId,
    this.unitName,
    this.description,
  });

  UuidValue? id;
  String name;
  String detail;
  String extra;
  bool active;
  UuidValue? categoryId;
  String? unitName;
  String? description;

  /// Ảnh admin vừa chọn khi tạo/sửa. Chỉ dùng để đẩy lên server sau khi bản
  /// ghi đã có id; không được đọc lại từ server.
  Uint8List? imageBytes;
}

/// Lỗi khi tải ảnh lên sau khi bản ghi đã được lưu.
class ImageUploadFailure implements Exception {
  const ImageUploadFailure(this.message);

  final String message;

  @override
  String toString() => message;
}

class AdminStore extends ChangeNotifier {
  /// Dung lượng ảnh tối đa (khớp giới hạn 2MB của server).
  static const int maxImageBytes = 2 * 1024 * 1024;

  /// Cache theo key `food:<uuid>` / `category:<uuid>` để mỗi dòng danh sách
  /// chỉ gọi server 1 lần, không fetch lại mỗi lần rebuild (đổi ô tìm kiếm...).
  final Map<String, Future<Uint8List?>> _imageCache = {};

  /// Ảnh thực phẩm (version mới nhất); `null` nếu chưa có hoặc chưa đăng nhập.
  Future<Uint8List?> foodImage(UuidValue id) => _fetchImage(
    'food:${id.uuid}',
    () => client.image.getFoodItemImage(id),
  );

  /// Ảnh danh mục (version mới nhất); `null` nếu chưa có hoặc chưa đăng nhập.
  Future<Uint8List?> categoryImage(UuidValue id) => _fetchImage(
    'category:${id.uuid}',
    () => client.image.getCategoryImage(id),
  );

  Future<Uint8List?> _fetchImage(
    String key,
    Future<ByteData?> Function() call,
  ) async {
    if (!_connected) return null;
    try {
      return await _imageCache.putIfAbsent(key, () async {
        final data = await call();
        if (data == null) return null;
        return data.buffer.asUint8List(data.offsetInBytes, data.lengthInBytes);
      });
    } catch (_) {
      _imageCache.remove(key);
      return null;
    }
  }

  AdminStore() {
    if (!_connected) {
      _seedDemoData();
    }
  }

  bool get _connected => defaultAuthClient.isAuthenticated;

  final users = <AdminItem>[];
  final foods = <AdminItem>[];
  final categoryItems = <AdminItem>[];
  final recipes = <AdminItem>[];

  /// Dữ liệu thật từ endpoint Category & MeasuringUnit.
  final categories = <Category>[];
  final measuringUnits = <MeasuringUnit>[];

  String? errorMessage;

  void _seedDemoData() {
    users.addAll([
      AdminItem(
        name: 'Nguyễn Minh Anh',
        detail: 'minhanh@example.com',
        extra: 'Thành viên',
      ),
      AdminItem(
        name: 'Trần Gia Huy',
        detail: 'giahuy@example.com',
        extra: 'Thành viên',
      ),
      AdminItem(
        name: 'Lê Thu Hà',
        detail: 'thuha@example.com',
        extra: 'Thành viên',
      ),
      AdminItem(
        name: 'Phạm Hoàng Nam',
        detail: 'hoangnam@example.com',
        extra: 'Thành viên',
        active: false,
      ),
    ]);
    foods.addAll([
      AdminItem(
        name: 'Cà chua',
        detail: 'Rau củ',
        extra: 'kg',
        unitName: 'kg',
      ),
      AdminItem(
        name: 'Trứng gà',
        detail: 'Trứng & sữa',
        extra: 'quả',
        unitName: 'quả',
      ),
      AdminItem(
        name: 'Thịt heo',
        detail: 'Thịt & hải sản',
        extra: 'kg',
        unitName: 'kg',
      ),
      AdminItem(
        name: 'Sữa tươi',
        detail: 'Trứng & sữa',
        extra: 'hộp',
        unitName: 'hộp',
      ),
      AdminItem(
        name: 'Cải bó xôi',
        detail: 'Rau củ',
        extra: 'bó',
        unitName: 'bó',
      ),
    ]);
    categoryItems.addAll([
      AdminItem(name: 'Rau củ', detail: 'Rau xanh và củ quả', extra: ''),
      AdminItem(
        name: 'Trứng & sữa',
        detail: 'Trứng, sữa và chế phẩm',
        extra: '',
      ),
      AdminItem(
        name: 'Thịt & hải sản',
        detail: 'Thịt tươi, cá, tôm',
        extra: '',
      ),
    ]);
    recipes.addAll([
      AdminItem(
        name: 'Canh cà chua trứng',
        detail: 'Món canh',
        extra: '20 phút',
      ),
      AdminItem(name: 'Thịt kho trứng', detail: 'Món chính', extra: '45 phút'),
      AdminItem(name: 'Salad rau củ', detail: 'Món khai vị', extra: '15 phút'),
    ]);
  }

  List<AdminItem> items(AdminSection section) => switch (section) {
    AdminSection.users => users,
    AdminSection.foods => foods,
    AdminSection.categories => categoryItems,
    AdminSection.recipes => recipes,
    AdminSection.overview => [],
  };
  int get activeUsers => users.where((item) => item.active).length;
  List<AdminItem> search(AdminSection section, String query) {
    final term = query.trim().toLowerCase();
    return items(section)
        .where(
          (item) => '${item.name} ${item.detail} ${item.extra}'
              .toLowerCase()
              .contains(term),
        )
        .toList();
  }

  Future<void> loadAll() async {
    if (!_connected) return;
    errorMessage = null;
    try {
      await _loadCategories();
      await Future.wait([
        _loadUsers(),
        _loadFoods(),
        _loadMeasuringUnits(),
        _loadRecipes(),
      ]);
    } catch (e) {
      errorMessage = _readableError(e);
    }
    notifyListeners();
  }

  Future<void> add(AdminSection section, AdminItem item) {
    if (!_connected) {
      items(section).add(item);
      notifyListeners();
      return Future.value();
    }
    return _runRemote(() async {
      switch (section) {
        case AdminSection.users:
          final found = await client.userAdmin.findByEmail(item.detail);
          if (found == null) {
            throw Exception(
              'Không tìm thấy tài khoản với email ${item.detail}.',
            );
          }
          if (_wantsAdmin(item.extra)) {
            await client.userAdmin.setAdminRole(found.authUserId, true);
          }
          await _loadUsers();
        case AdminSection.foods:
          final cleanUnit = item.unitName?.trim() ?? '';
          if (cleanUnit.isEmpty) {
            throw Exception('Vui lòng chọn đơn vị cố định cho thực phẩm.');
          }
          // 1) Tạo thực phẩm (kèm thẻ đơn vị cố định), 2) gán danh mục, 3) đẩy ảnh.
          final matchedCat = _resolveCategory(
            categoryId: item.categoryId,
            categoryName: item.detail,
          );
          final resolvedDesc = _resolveFoodDescription(
            explicitDescription: item.description,
            detail: item.detail,
            extra: item.extra,
            matchedCategory: matchedCat,
          );
          final encodedDesc = encodeFoodDescription(
            unitName: cleanUnit,
            description: resolvedDesc,
          );
          final created = await client.foodItemAdmin.create(
            item.name,
            description: encodedDesc,
          );
          if (matchedCat?.id != null && created.id != null) {
            await client.categoryAdmin.assignFoodItem(
              matchedCat!.id!,
              created.id!,
            );
          }
          try {
            await _uploadImage(
              item.imageBytes,
              id: created.id,
              what: 'thực phẩm',
              upload: client.image.createFoodItemImage,
            );
          } finally {
            if (created.id != null) {
              _imageCache.remove('food:${created.id!.uuid}');
            }
            await _loadFoods();
          }
        case AdminSection.categories:
          await _createCategory(
            item.name,
            description: item.detail.isEmpty ? null : item.detail,
            imageBytes: item.imageBytes,
          );
        case AdminSection.recipes:
        case AdminSection.overview:
          break;
      }
    });
  }

  Future<void> update(
    AdminSection section,
    AdminItem item, {
    required String name,
    required String detail,
    required String extra,
    Uint8List? imageBytes,
    bool removeImage = false,
    UuidValue? categoryId,
    String? unitName,
    String? description,
    bool updateCategoryLink = false,
    bool updateUnit = false,
  }) {
    if (!_connected) {
      item.name = name;
      item.detail = detail;
      item.extra = extra;
      if (updateCategoryLink) item.categoryId = categoryId;
      if (updateUnit) item.unitName = unitName;
      if (description != null) item.description = description;
      if (removeImage) item.imageBytes = null;
      if (imageBytes != null) item.imageBytes = imageBytes;
      notifyListeners();
      return Future.value();
    }
    final id = item.id;
    if (id == null) return Future.value();
    return _runRemote(() async {
      switch (section) {
        case AdminSection.users:
          await client.userAdmin.setAdminRole(id, _wantsAdmin(extra));
          await _loadUsers();
        case AdminSection.foods:
          final effectiveUnit = (updateUnit
                  ? unitName
                  : (unitName ?? item.unitName))
              ?.trim() ??
              '';
          if (effectiveUnit.isEmpty) {
            throw Exception('Vui lòng chọn đơn vị cố định cho thực phẩm.');
          }
          final matchedCat = _resolveCategory(
            categoryId: categoryId,
            categoryName: detail,
          );
          final resolvedDesc = _resolveFoodDescription(
            explicitDescription: description,
            detail: detail,
            extra: extra,
            matchedCategory: matchedCat,
          );
          final encodedDesc = encodeFoodDescription(
            unitName: effectiveUnit,
            description: resolvedDesc,
          );
          await client.foodItemAdmin.update(
            id,
            name,
            description: encodedDesc,
          );
          if (updateCategoryLink || matchedCat != null) {
            await _syncFoodCategoryLink(
              foodId: id,
              oldCategoryId: item.categoryId,
              newCategoryId: categoryId ?? matchedCat?.id,
            );
          }
          try {
            if (removeImage) await client.image.deleteFoodItemImage(id);
            await _uploadImage(
              imageBytes,
              id: id,
              what: 'thực phẩm',
              upload: client.image.createFoodItemImage,
            );
          } finally {
            _imageCache.remove('food:${id.uuid}');
            await _loadFoods();
          }
        case AdminSection.categories:
          await _updateCategory(
            id,
            name,
            description: detail.isEmpty ? null : detail,
            imageBytes: imageBytes,
            removeImage: removeImage,
          );
        case AdminSection.recipes:
        case AdminSection.overview:
          break;
      }
    });
  }

  Future<void> remove(AdminSection section, AdminItem item) {
    if (!_connected) {
      items(section).remove(item);
      notifyListeners();
      return Future.value();
    }
    final id = item.id;
    if (id == null) return Future.value();
    return _runRemote(() async {
      switch (section) {
        case AdminSection.users:
          await client.userAdmin.deleteUser(id);
          await _loadUsers();
        case AdminSection.foods:
          // Server tự xóa mọi version ảnh của thực phẩm.
          await client.foodItemAdmin.delete(id);
          await _loadFoods();
        case AdminSection.categories:
          // Server tự xóa mọi version ảnh của danh mục.
          await client.categoryAdmin.delete(id);
          await _loadCategories();
          await _loadFoods();
        case AdminSection.recipes:
        case AdminSection.overview:
          break;
      }
    });
  }

  void toggle(AdminItem item) {
    if (!_connected || !users.contains(item) || item.id == null) {
      item.active = !item.active;
      notifyListeners();
      return;
    }
    unawaited(
      _runRemote(() async {
        await client.userAdmin.setBlocked(item.id!, item.active);
        await _loadUsers();
      }),
    );
  }

  // Nối endpoint Category
  Future<void> createCategory(
    String name, {
    String? description,
    Uint8List? imageBytes,
  }) => _runRemote(
    () => _createCategory(
      name,
      description: description,
      imageBytes: imageBytes,
    ),
  );

  Future<void> updateCategory(
    UuidValue id,
    String name, {
    String? description,
    Uint8List? imageBytes,
  }) => _runRemote(
    () => _updateCategory(
      id,
      name,
      description: description,
      imageBytes: imageBytes,
    ),
  );

  Future<void> deleteCategory(UuidValue id) => _runRemote(() async {
    await client.categoryAdmin.delete(id);
    await _loadCategories();
  });

  // Nối endpoint MeasuringUnit
  Future<void> createMeasuringUnit(
    String name, {
    required UuidValue baseUnitId,
    double? scaleFactor,
  }) => _runRemote(() async {
    await client.measuringUnitAdmin.create(
      name,
      baseUnitId: baseUnitId,
      scaleFactor: scaleFactor,
    );
    await _loadMeasuringUnits();
  });

  Future<void> updateMeasuringUnit(
    UuidValue id,
    String name, {
    required UuidValue baseUnitId,
    double? scaleFactor,
  }) => _runRemote(() async {
    await client.measuringUnitAdmin.update(
      id,
      name,
      baseUnitId: baseUnitId,
      scaleFactor: scaleFactor,
    );
    await _loadMeasuringUnits();
  });

  Future<void> deleteMeasuringUnit(UuidValue id) => _runRemote(() async {
    await client.measuringUnitAdmin.delete(id);
    await _loadMeasuringUnits();
  });

  // Private loaders

  Future<void> _loadUsers() async {
    final list = await client.userAdmin.listUsers(limit: 100);
    final mapped = await Future.wait(
      list.map((u) async {
        final email = await client.userAdmin.getEmail(u.authUserId);
        final scopes = u.authUser?.scopeNames ?? const <String>[];
        final isAdmin =
            scopes.contains('serverpod.admin') || scopes.contains('admin');
        return AdminItem(
          id: u.authUserId,
          name: email != null ? email.split('@').first : 'User #${u.id}',
          detail: email ?? u.authUserId.uuid,
          extra: isAdmin ? 'Quản trị viên' : 'Thành viên',
          active: !(u.authUser?.blocked ?? false),
        );
      }),
    );
    users
      ..clear()
      ..addAll(mapped);
  }

  Future<void> _loadFoods() async {
    final list = await fetchAllFoodItems(client);
    if (categories.isEmpty) {
      await _loadCategories();
    }
    final categoryByFoodId = await fetchPrimaryCategoryByFoodId(
      client,
      categories,
    );
    foods
      ..clear()
      ..addAll(
        list.map((f) {
          final foodUuid = f.id?.uuid;
          final cat = foodUuid == null ? null : categoryByFoodId[foodUuid];
          final parsed = parseFoodDescription(f.description);
          return AdminItem(
            id: f.id,
            name: f.name,
            detail: cat?.name ?? 'Chưa phân loại',
            extra: formatFoodExtra(
              unitName: parsed.unitName,
              description: parsed.description,
            ),
            categoryId: cat?.id,
            unitName: parsed.unitName,
            description: parsed.description,
          );
        }),
      );
  }

  /// Tạo chuỗi phụ gọn cho từng dòng thực phẩm trong Admin (hiển thị đơn vị và mô tả).
  static String formatFoodExtra({
    String? unitName,
    String? description,
  }) {
    final unit = unitName?.trim() ?? '';
    final desc = description?.trim() ?? '';
    final parts = [
      if (unit.isNotEmpty) unit,
      if (desc.isNotEmpty) desc,
    ];
    return parts.isEmpty ? 'Thực phẩm hệ thống' : parts.join(' · ');
  }

  Future<void> _loadCategories() async {
    final list = await fetchAllCategories(client);
    categories
      ..clear()
      ..addAll(list);
    categoryItems
      ..clear()
      ..addAll(
        list.map(
          (c) => AdminItem(
            id: c.id,
            name: c.name,
            detail: c.description ?? '',
            extra: '',
          ),
        ),
      );
  }

  Future<void> _loadMeasuringUnits() async {
    final list = await client.measuringUnit.list(limit: 100);
    measuringUnits
      ..clear()
      ..addAll(list);
  }

  Future<void> _loadRecipes() async {
    final list = await client.mealRecipe.list(limit: 100);
    recipes
      ..clear()
      ..addAll(
        list.map(
          (r) => AdminItem(
            id: r.id,
            name: 'Công thức #${r.id?.uuid.substring(0, 6) ?? ''}',
            detail: '${r.ingredients.length} nguyên liệu',
            extra: '${r.step.length} bước',
          ),
        ),
      );
  }

  /// Tạo danh mục, lấy id từ response rồi đẩy ảnh (nếu có) theo id đó.
  Future<void> _createCategory(
    String name, {
    String? description,
    Uint8List? imageBytes,
  }) async {
    final created = await client.categoryAdmin.create(
      name,
      description: description,
    );
    try {
      await _uploadImage(
        imageBytes,
        id: created.id,
        what: 'danh mục',
        upload: client.image.createCategoryImage,
      );
    } finally {
      if (created.id != null) {
        _imageCache.remove('category:${created.id!.uuid}');
      }
      await _loadCategories();
    }
  }

  Future<void> _updateCategory(
    UuidValue id,
    String name, {
    String? description,
    Uint8List? imageBytes,
    bool removeImage = false,
  }) async {
    await client.categoryAdmin.update(id, name, description: description);
    try {
      if (removeImage) await client.image.deleteCategoryImage(id);
      await _uploadImage(
        imageBytes,
        id: id,
        what: 'danh mục',
        upload: client.image.createCategoryImage,
      );
    } finally {
      _imageCache.remove('category:${id.uuid}');
      await _loadCategories();
      await _loadFoods();
    }
  }

  /// Đẩy [bytes] lên theo [id] của bản ghi vừa lưu. Không làm gì nếu không
  /// có ảnh. Lỗi được gói thành [ImageUploadFailure] để báo rõ là bản ghi đã
  /// được lưu, chỉ riêng ảnh chưa lên.
  Future<void> _uploadImage(
    Uint8List? bytes, {
    required UuidValue? id,
    required String what,
    required Future<String> Function(UuidValue id, ByteData data) upload,
  }) async {
    if (bytes == null) return;
    if (id == null) {
      throw ImageUploadFailure('Không lấy được id của $what để tải ảnh lên.');
    }
    if (bytes.lengthInBytes > maxImageBytes) {
      throw ImageUploadFailure('Đã lưu $what nhưng ảnh vượt quá 2MB.');
    }
    try {
      await upload(id, ByteData.sublistView(bytes));
    } catch (e) {
      throw ImageUploadFailure('Đã lưu $what nhưng tải ảnh lên thất bại: $e');
    }
  }

  Future<void> _runRemote(Future<void> Function() action) async {
    errorMessage = null;
    try {
      await action();
    } catch (e) {
      errorMessage = _readableError(e);
    }
    notifyListeners();
  }

  Category? _resolveCategory({
    UuidValue? categoryId,
    required String categoryName,
  }) {
    if (categoryId != null) {
      for (final c in categories) {
        if (c.id?.uuid == categoryId.uuid) return c;
      }
    }
    return _findCategoryByName(categoryName);
  }

  String? _resolveFoodDescription({
    String? explicitDescription,
    required String detail,
    required String extra,
    required Category? matchedCategory,
  }) {
    final explicit = explicitDescription?.trim();
    if (explicit != null) {
      return explicit.isEmpty ? null : explicit;
    }
    if (matchedCategory == null && detail.trim().isNotEmpty) {
      final d = detail.trim();
      if (d != 'Chưa phân loại') return d;
    }
    final fallbackExtra = extra.trim();
    if (fallbackExtra.isNotEmpty &&
        fallbackExtra != 'Thực phẩm hệ thống' &&
        fallbackExtra != 'Hệ thống') {
      return fallbackExtra;
    }
    return null;
  }

  Future<void> _syncFoodCategoryLink({
    required UuidValue foodId,
    required UuidValue? oldCategoryId,
    required UuidValue? newCategoryId,
  }) async {
    if (oldCategoryId?.uuid == newCategoryId?.uuid) return;
    if (oldCategoryId != null) {
      try {
        await client.categoryAdmin.removeFoodItem(oldCategoryId, foodId);
      } catch (e) {
        final msg = e.toString();
        if (!msg.contains('404') && !msg.contains('không nằm trong danh mục')) {
          rethrow;
        }
      }
    }
    if (newCategoryId != null) {
      await client.categoryAdmin.assignFoodItem(newCategoryId, foodId);
    }
  }

  Category? _findCategoryByName(String name) {
    final target = name.trim().toLowerCase();
    for (final c in categories) {
      if (c.name.trim().toLowerCase() == target) return c;
    }
    return null;
  }

  bool _wantsAdmin(String roleText) {
    final text = roleText.trim().toLowerCase();
    return text.contains('admin') || text.contains('quản trị');
  }

  String _readableError(Object e) {
    if (e is ImageUploadFailure) return e.message;
    final text = e.toString();
    if (text.contains('403') || text.contains('Insufficient')) {
      return 'Tài khoản chưa có quyền quản trị (Scope.admin).';
    }
    return 'Lỗi kết nối API: $text';
  }
}
