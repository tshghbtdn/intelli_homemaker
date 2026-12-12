import 'package:intelli_homemaker_server/src/generated/protocol.dart';
import 'package:intelli_homemaker_server/src/services/service_exceptions.dart';
import 'package:serverpod/serverpod.dart';
import 'package:test/test.dart';

import 'support/auth_helpers.dart';
import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given MealSuggestionEndpoint', (sessionBuilder, endpoints) {
    Future<FoodItem> seedFood(String name) {
      final session = sessionBuilder.build();
      return FoodItem.db.insertRow(session, FoodItem(name: name));
    }

    Future<MeasuringUnit> seedUnit(String name) async {
      final session = sessionBuilder.build();
      final id = const Uuid().v7obj();
      return MeasuringUnit.db.insertRow(
        session,
        MeasuringUnit(id: id, name: name, baseUnitId: id, scaleFactor: 1),
      );
    }

    MealRecipe buildRecipe({
      required String name,
      required List<FoodItem> foods,
      bool isPublic = false,
    }) {
      return MealRecipe(
        name: name,
        isPublic: isPublic,
        ingredients: [
          for (final f in foods) FoodItemInstance(foodItem: f, quantity: 1),
        ],
        step: [MealRecipeStep(description: 'Chế biến $name')],
      );
    }

    test('when unauthenticated then rejected', () async {
      await expectLater(
        endpoints.mealSuggestion.suggestForFamily(
          sessionBuilder,
          UuidValue.fromString('00000000-0000-4000-8000-000000000001'),
        ),
        throwsA(isA<ServerpodUnauthenticatedException>()),
      );
    });

    test('when not a member of familyGroup then ForbiddenException', () async {
      final owner = await signedInAs(sessionBuilder);
      final outsider = await signedInAs(sessionBuilder);
      final group = await endpoints.familyGroup.create(
        owner.session,
        'Nhà A',
      );

      await expectLater(
        endpoints.mealSuggestion.suggestForFamily(outsider.session, group.id!),
        throwsA(isA<ForbiddenException>()),
      );
    });

    test(
      'range filters respect personal, publicOnly, all, privacy and caps',
      () async {
        final me = await signedInAs(sessionBuilder);
        final other = await signedInAs(sessionBuilder);
        final group = await endpoints.familyGroup.create(me.session, 'Nhà B');
        final egg = await seedFood('Trứng');

        // Công thức private của người khác -> tuyệt đối không lộ.
        await endpoints.mealRecipe.create(
          other.session,
          buildRecipe(name: 'Private Other', foods: [egg], isPublic: false),
        );

        // Công thức public của người khác, user chưa bookmark.
        final pubOther = await endpoints.mealRecipe.create(
          other.session,
          buildRecipe(name: 'Public Other', foods: [egg], isPublic: true),
        );

        // Công thức public được user bookmark -> xuất hiện trong cả personal & publicOnly, nhưng không trùng trong all.
        final bookmarkedPub = await endpoints.mealRecipe.create(
          other.session,
          buildRecipe(name: 'Bookmarked Public', foods: [egg], isPublic: true),
        );
        await endpoints.mealRecipe.saveBookmark(me.session, bookmarkedPub.id!);

        // personal: chỉ có bookmarkedPub
        final personal = await endpoints.mealSuggestion.suggestForFamily(
          me.session,
          group.id!,
          range: MealSuggestionRange.personal,
        );
        expect(personal.map((s) => s.mealRecipe.id), [bookmarkedPub.id]);

        // publicOnly: có cả pubOther và bookmarkedPub, không có Private Other
        final publicOnly = await endpoints.mealSuggestion.suggestForFamily(
          me.session,
          group.id!,
          range: MealSuggestionRange.publicOnly,
        );
        final publicIds = publicOnly.map((s) => s.mealRecipe.id).toSet();
        expect(publicIds, {pubOther.id, bookmarkedPub.id});

        // all: gộp personal + public, không trùng ID
        final all = await endpoints.mealSuggestion.suggestForFamily(
          me.session,
          group.id!,
          range: MealSuggestionRange.all,
        );
        expect(all.length, 2);
        expect(all.map((s) => s.mealRecipe.id).toSet(), {
          pubOther.id,
          bookmarkedPub.id,
        });

        // Kiểm tra giới hạn tối đa 20 món ngoài khi range=all và 30 món ngoài khi range=publicOnly
        for (var i = 0; i < 32; i++) {
          await endpoints.mealRecipe.create(
            other.session,
            buildRecipe(name: 'Extra Public $i', foods: [egg], isPublic: true),
          );
        }

        final allCapped = await endpoints.mealSuggestion.suggestForFamily(
          me.session,
          group.id!,
          range: MealSuggestionRange.all,
        );
        // 1 bookmark + tối đa 20 công thức public mới nhất (bookmarkedPub cũ hơn không nằm trong top 20 mới nhất)
        expect(allCapped.length, 21);

        final publicCapped = await endpoints.mealSuggestion.suggestForFamily(
          me.session,
          group.id!,
          range: MealSuggestionRange.publicOnly,
        );
        expect(publicCapped.length, 30);
      },
    );

    test(
      'skips expired items, deduplicates fridge food, computes missingFoodItems and sorts accurately',
      () async {
        final me = await signedInAs(sessionBuilder);
        final group = await endpoints.familyGroup.create(me.session, 'Nhà C');
        final unit = await seedUnit('Cái');

        final milk = await seedFood('Sữa');
        final egg = await seedFood('Trứng');
        final flour = await seedFood('Bột mì');
        final expiredCheese = await seedFood('Phô mai hết hạn');

        final now = DateTime.now().toUtc();
        final today = DateTime.utc(now.year, now.month, now.day);

        // Sữa: 1 hộp còn 1 ngày (3đ), 1 hộp còn 10 ngày (0đ) -> lấy 3đ.
        await endpoints.fridgeItem.create(
          me.session,
          FridgeItem(
            familyId: group.id!,
            foodItemId: milk.id!,
            quantity: 1,
            measuringUnitId: unit.id!,
            expiry: today.add(const Duration(days: 1)),
          ),
        );
        await endpoints.fridgeItem.create(
          me.session,
          FridgeItem(
            familyId: group.id!,
            foodItemId: milk.id!,
            quantity: 1,
            measuringUnitId: unit.id!,
            expiry: today.add(const Duration(days: 10)),
          ),
        );

        // Trứng: còn 3 ngày -> 1đ.
        await endpoints.fridgeItem.create(
          me.session,
          FridgeItem(
            familyId: group.id!,
            foodItemId: egg.id!,
            quantity: 6,
            measuringUnitId: unit.id!,
            expiry: today.add(const Duration(days: 3)),
          ),
        );

        // Phô mai đã quá hạn hôm qua -> bị skip hoàn toàn.
        await endpoints.fridgeItem.create(
          me.session,
          FridgeItem(
            familyId: group.id!,
            foodItemId: expiredCheese.id!,
            quantity: 1,
            measuringUnitId: unit.id!,
            expiry: today.subtract(const Duration(days: 1)),
          ),
        );

        // Món A (1 nguyên liệu: Sữa): matched=1, count=1, expiryScore=3/1=3.0, matchRatio=(1+1)/1=2.0, smart=2.0*4.0=8.0
        final recipeA = await endpoints.mealRecipe.create(
          me.session,
          buildRecipe(name: 'Sữa ấm', foods: [milk], isPublic: true),
        );

        // Món B (2 nguyên liệu: Trứng, Bột mì): matched=1, count=2, expiryScore=1/2=0.5, matchRatio=(1+1)/2=1.0, smart=1.0*1.5=1.5
        final recipeB = await endpoints.mealRecipe.create(
          me.session,
          buildRecipe(name: 'Bánh trứng', foods: [egg, flour], isPublic: true),
        );

        // Món C (2 nguyên liệu: Sữa, Phô mai hết hạn): phô mai bị skip -> matched=1, count=2, expiryScore=3/2=1.5, matchRatio=(1+1)/2=1.0, smart=1.0*2.5=2.5
        final recipeC = await endpoints.mealRecipe.create(
          me.session,
          buildRecipe(
            name: 'Sữa phô mai',
            foods: [milk, expiredCheese],
            isPublic: true,
          ),
        );

        // 1. Smart sort: A (8.0) > C (2.5) > B (1.5)
        final smartRes = await endpoints.mealSuggestion.suggestForFamily(
          me.session,
          group.id!,
          sort: MealSuggestionSort.smart,
          range: MealSuggestionRange.publicOnly,
        );
        expect(smartRes.map((s) => s.mealRecipe.id), [
          recipeA.id,
          recipeC.id,
          recipeB.id,
        ]);
        expect(smartRes.first.score, closeTo(8.0, 1e-9));
        expect(smartRes.first.missingFoodItems, isEmpty);

        // Kiểm tra missingFoodItems của B (thiếu Bột mì) và C (thiếu Phô mai hết hạn vì đã skip)
        final sugB = smartRes.firstWhere((s) => s.mealRecipe.id == recipeB.id);
        expect(sugB.missingFoodItems.map((f) => f.id), [flour.id]);
        final sugC = smartRes.firstWhere((s) => s.mealRecipe.id == recipeC.id);
        expect(sugC.missingFoodItems.map((f) => f.id), [expiredCheese.id]);

        // 2. ExpiringFirst: A (3.0) > C (1.5) > B (0.5)
        final expiringRes = await endpoints.mealSuggestion.suggestForFamily(
          me.session,
          group.id!,
          sort: MealSuggestionSort.expiringFirst,
          range: MealSuggestionRange.publicOnly,
        );
        expect(expiringRes.map((s) => s.mealRecipe.id), [
          recipeA.id,
          recipeC.id,
          recipeB.id,
        ]);

        // 3. MatchRatio với tie-breaker:
        // B và C cùng có matchRatio = (1+1)/2 = 1.0, nhưng C có expiryScore = 1.5 > B (0.5) -> C đứng trước B!
        final matchRes = await endpoints.mealSuggestion.suggestForFamily(
          me.session,
          group.id!,
          sort: MealSuggestionSort.matchRatio,
          range: MealSuggestionRange.publicOnly,
        );
        expect(matchRes.map((s) => s.mealRecipe.id), [
          recipeA.id,
          recipeC.id,
          recipeB.id,
        ]);
      },
    );
  });
}
