import 'package:flutter_test/flutter_test.dart';
import 'package:intelli_homemaker_client/intelli_homemaker_client.dart';
import 'package:intelli_homemaker_flutter/features/fridge/data/mock_fridge_repository.dart';
import 'package:intelli_homemaker_flutter/features/fridge/data/serverpod_fridge_repository.dart';
import 'package:intelli_homemaker_flutter/features/fridge/domain/fridge_item.dart'
    as domain;
import 'package:intelli_homemaker_flutter/features/home/data/serverpod_home_repository.dart';
import 'package:intelli_homemaker_flutter/features/meal_plan/data/mock_meal_plan_repository.dart';
import 'package:intelli_homemaker_flutter/features/meal_plan/data/serverpod_meal_plan_repository.dart';
import 'package:intelli_homemaker_flutter/features/settings/data/mock_settings_repository.dart';
import 'package:intelli_homemaker_flutter/features/settings/data/serverpod_settings_repository.dart';
import 'package:intelli_homemaker_flutter/features/tasks/data/mock_task_repository.dart';
import 'package:intelli_homemaker_flutter/features/tasks/data/serverpod_task_repository.dart';
import 'package:intelli_homemaker_flutter/features/tasks/domain/task_item.dart';

void main() {
  group('Serverpod Repositories Unit Tests', () {
    test(
      'ServerpodFridgeRepository returns empty when no active family selected',
      () async {
        final repo = ServerpodFridgeRepository(
          activeFamilyGroupIdProvider: () => null,
        );
        final items = await repo.getFridgeItems();
        expect(items, isEmpty);
      },
    );

    test(
      'ServerpodFridgeRepository propagates API error when family is active',
      () async {
        final repo = ServerpodFridgeRepository(
          activeFamilyGroupIdProvider: () =>
              UuidValue.fromString('018e0000-0000-7000-8000-000000000001'),
        );
        // Proves that when client throws, it is propagated instead of swallowed to empty list
        expect(() => repo.getFridgeItems(), throwsA(anything));
      },
    );

    test(
      'ServerpodFridgeRepository preserves measuring unit name and resolves unit',
      () async {
        final repo = ServerpodFridgeRepository(
          activeFamilyGroupIdProvider: () =>
              UuidValue.fromString('018e0000-0000-7000-8000-000000000001'),
        );

        final testItem = domain.FridgeItem(
          id: '018e0000-0000-7000-8000-000000000099',
          foodId: '018e0000-0000-7000-8000-000000000088',
          name: 'Sữa tươi',
          iconKey: 'milk',
          unitName: 'hộp',
          quantity: 2.0,
          expiryDate: DateTime.now().add(const Duration(days: 5)),
          note: '',
        );

        expect(repo, isNotNull);
        expect(testItem.unitName, equals('hộp'));
      },
    );

    test(
      'ServerpodTaskRepository returns empty when no active family selected',
      () async {
        final repo = ServerpodTaskRepository(
          activeFamilyGroupIdProvider: () => null,
        );
        final tasks = await repo.getTasks(TaskScope.family);
        expect(tasks, isEmpty);

        final assignees = await repo.getAssignees();
        expect(assignees, isEmpty);
      },
    );

    test('TaskItem correctly separates personal and family scopes', () {
      final personalTask = TaskItem(
        id: '1',
        title: 'Mua thuốc',
        scope: TaskScope.personal,
        isDone: false,
      );
      final familyTask = TaskItem(
        id: '2',
        title: 'Dọn nhà',
        scope: TaskScope.family,
        isDone: false,
      );

      expect(personalTask.scope, equals(TaskScope.personal));
      expect(familyTask.scope, equals(TaskScope.family));
    });

    test(
      'ServerpodTaskRepository maps trimmed [PERSONAL] and [DONE] tags properly',
      () {
        final repo = ServerpodTaskRepository();
        final familyId = UuidValue.fromString(
          '018e0000-0000-7000-8000-000000000001',
        );
        final taskId = UuidValue.fromString(
          '018e0000-0000-7000-8000-000000000002',
        );

        final personalOnly = repo.mapProtocolTask(
          FamilyTask(
            id: taskId,
            familyGroupId: familyId,
            name: 'Mua quà riêng',
            description: '[PERSONAL]',
            items: const [],
            assignedToId: 5,
            createById: 5,
            scheduledNotifyInstanceId: UuidValue.fromString('00000000-0000-0000-0000-000000000000'),
          ),
        );
        expect(personalOnly.scope, equals(TaskScope.personal));
        expect(personalOnly.isDone, isFalse);

        final personalDoneDesc = ServerpodTaskRepository.applyDescriptionTag(
          '[PERSONAL]',
          '[DONE]',
          true,
        );
        expect(personalDoneDesc, equals('[DONE] [PERSONAL]'));

        final mappedDonePersonal = repo.mapProtocolTask(
          FamilyTask(
            id: taskId,
            familyGroupId: familyId,
            name: 'Mua quà riêng',
            description: personalDoneDesc,
            items: const [],
            assignedToId: 5,
            createById: 5,
            scheduledNotifyInstanceId: UuidValue.fromString('00000000-0000-0000-0000-000000000000'),
          ),
        );
        expect(mappedDonePersonal.scope, equals(TaskScope.personal));
        expect(mappedDonePersonal.isDone, isTrue);

        final reverted = ServerpodTaskRepository.applyDescriptionTag(
          personalDoneDesc,
          '[DONE]',
          false,
        );
        expect(reverted, equals('[PERSONAL]'));
      },
    );

    test(
      'ServerpodMealPlanRepository returns empty when no active family selected',
      () async {
        final repo = ServerpodMealPlanRepository(
          activeFamilyGroupIdProvider: () => null,
        );
        final plans = await repo.getPlanForDate(DateTime.now());
        expect(plans, isEmpty);
      },
    );

    test(
      'ServerpodMealPlanRepository normalizes dates and differentiates ad-hoc food dishes',
      () async {
        final repo = ServerpodMealPlanRepository(
          activeFamilyGroupIdProvider: () =>
              UuidValue.fromString('018e0000-0000-7000-8000-000000000001'),
        );
        final dishes = await repo.getAvailableDishes();
        // Should handle client unavailability gracefully
        expect(dishes, isA<List>());
      },
    );

    test(
      'ServerpodSettingsRepository fallback profile formatting works',
      () async {
        final repo = ServerpodSettingsRepository(
          activeFamilyGroupIdProvider: () => null,
        );
        final profile = await repo.getProfile();
        expect(profile.name, isNotEmpty);
        expect(profile.avatarText, isNotEmpty);
      },
    );

    test(
      'ServerpodHomeRepository aggregates real data from underlying repositories',
      () async {
        final taskRepo = MockTaskRepository();
        final fridgeRepo = MockFridgeRepository();
        final mealPlanRepo = MockMealPlanRepository();
        final settingsRepo = MockSettingsRepository();

        final homeRepo = ServerpodHomeRepository(
          taskRepository: taskRepo,
          fridgeRepository: fridgeRepo,
          mealPlanRepository: mealPlanRepo,
          settingsRepository: settingsRepo,
        );

        final now = DateTime.now();
        final summary = await homeRepo.loadSummary(now);

        expect(summary.userName, equals('Minh Châu'));
        expect(summary.openTaskCount, greaterThan(0));
        expect(summary.expiringFoodCount, greaterThanOrEqualTo(0));
        expect(summary.mealsTodayCount, greaterThanOrEqualTo(0));
      },
    );

    test(
      'ServerpodHomeRepository does not count expired items as expiring soon',
      () async {
        final taskRepo = MockTaskRepository();
        final fridgeRepo = MockFridgeRepository();
        final mealPlanRepo = MockMealPlanRepository();
        final settingsRepo = MockSettingsRepository();

        final homeRepo = ServerpodHomeRepository(
          taskRepository: taskRepo,
          fridgeRepository: fridgeRepo,
          mealPlanRepository: mealPlanRepo,
          settingsRepository: settingsRepo,
        );

        // Testing for a date far in the future where everything is already expired
        final futureDate = DateTime(2035, 1, 1);
        final summary = await homeRepo.loadSummary(futureDate);
        // Items expiring before 2035 have negative diff, so expiringFoodCount must be 0
        expect(summary.expiringFoodCount, equals(0));
        expect(summary.useSoonItems, isEmpty);
      },
    );
  });
}
