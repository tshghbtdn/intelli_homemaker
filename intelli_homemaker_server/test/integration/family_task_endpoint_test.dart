import 'package:intelli_homemaker_server/src/generated/protocol.dart';
import 'package:intelli_homemaker_server/src/services/family_task_service.dart';
import 'package:intelli_homemaker_server/src/services/service_exceptions.dart';
import 'package:serverpod/serverpod.dart';
import 'package:test/test.dart';

import 'support/auth_helpers.dart';
import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given FamilyTaskEndpoint and FamilyTaskService', (
    sessionBuilder,
    endpoints,
  ) {
    final taskService = FamilyTaskService();

    Future<AppUser> getAppUser(SignedInUser user) async {
      final session = sessionBuilder.build();
      final appUser = await AppUser.db.findFirstRow(
        session,
        where: (t) => t.authUserId.equals(user.authUserId),
      );
      return appUser!;
    }

    test('when unauthenticated then calls are rejected', () async {
      await expectLater(
        endpoints.familyTask.listByFamily(
          sessionBuilder,
          UuidValue.fromString('00000000-0000-4000-8000-000000000000'),
        ),
        throwsA(isA<ServerpodUnauthenticatedException>()),
      );
    });

    test(
      'when caller is not a member of the group then access is forbidden',
      () async {
        final alice = await signedInAs(sessionBuilder);
        final bob = await signedInAs(sessionBuilder);

        final group = await endpoints.familyGroup.create(
          alice.session,
          'Nhà Alice',
        );

        await expectLater(
          endpoints.familyTask.listByFamily(bob.session, group.id!),
          throwsA(isA<ForbiddenException>()),
        );
      },
    );

    test('when member lists tasks then returns family tasks', () async {
      final alice = await signedInAs(sessionBuilder);
      final group = await endpoints.familyGroup.create(
        alice.session,
        'Gia đình Hạnh Phúc',
      );
      final aliceAppUser = await getAppUser(alice);

      final session = sessionBuilder.build();
      await taskService.create(
        session,
        FamilyTask(
          scheduledNotifyInstanceId: UuidValue.fromString('00000000-0000-0000-0000-000000000000'),
          name: 'Mua thực phẩm',
          description: 'Mua thịt bò và rau cải',
          items: [],
          familyGroupId: group.id!,
          assignedToId: aliceAppUser.id!,
          createById: aliceAppUser.id!,
        ),
        creatorAppUserId: aliceAppUser.id!,
      );

      final tasks = await endpoints.familyTask.listByFamily(
        alice.session,
        group.id!,
      );

      expect(tasks, hasLength(1));
      expect(tasks.first.name, 'Mua thực phẩm');
      expect(tasks.first.familyGroupId, group.id);
    });

    test('when getById then returns task details', () async {
      final alice = await signedInAs(sessionBuilder);
      final group = await endpoints.familyGroup.create(
        alice.session,
        'Gia đình Vui Vẻ',
      );
      final aliceAppUser = await getAppUser(alice);

      final session = sessionBuilder.build();
      final created = await taskService.create(
        session,
        FamilyTask(
          scheduledNotifyInstanceId: UuidValue.fromString('00000000-0000-0000-0000-000000000000'),
          name: 'Rửa bát',
          items: [],
          familyGroupId: group.id!,
          assignedToId: aliceAppUser.id!,
          createById: aliceAppUser.id!,
        ),
        creatorAppUserId: aliceAppUser.id!,
      );

      final detail = await endpoints.familyTask.getById(
        alice.session,
        created.id!,
      );

      expect(detail.id, created.id);
      expect(detail.name, 'Rửa bát');
    });

    test('when updating task then updates are persisted', () async {
      final alice = await signedInAs(sessionBuilder);
      final group = await endpoints.familyGroup.create(
        alice.session,
        'Gia đình Thân Yêu',
      );
      final aliceAppUser = await getAppUser(alice);

      final session = sessionBuilder.build();
      final created = await taskService.create(
        session,
        FamilyTask(
          scheduledNotifyInstanceId: UuidValue.fromString('00000000-0000-0000-0000-000000000000'),
          name: 'Dọn nhà',
          description: 'Quét phòng khách',
          items: [],
          familyGroupId: group.id!,
          assignedToId: aliceAppUser.id!,
          createById: aliceAppUser.id!,
        ),
        creatorAppUserId: aliceAppUser.id!,
      );

      final updated = await endpoints.familyTask.update(
        alice.session,
        created.copyWith(name: 'Dọn nhà và lau sàn'),
      );

      expect(updated.name, 'Dọn nhà và lau sàn');
    });

    test(
      'when updating task with assignee outside group then validation error',
      () async {
        final alice = await signedInAs(sessionBuilder);
        final stranger = await signedInAs(sessionBuilder);

        final group = await endpoints.familyGroup.create(
          alice.session,
          'Gia đình A',
        );
        final aliceAppUser = await getAppUser(alice);

        // Stranger gọi một API để có AppUser record
        await endpoints.familyGroup.listMine(stranger.session);
        final strangerAppUser = await getAppUser(stranger);

        final session = sessionBuilder.build();
        final created = await taskService.create(
          session,
          FamilyTask(
            scheduledNotifyInstanceId: UuidValue.fromString('00000000-0000-0000-0000-000000000000'),
            name: 'Nấu cơm',
            items: [],
            familyGroupId: group.id!,
            assignedToId: aliceAppUser.id!,
            createById: aliceAppUser.id!,
          ),
          creatorAppUserId: aliceAppUser.id!,
        );

        await expectLater(
          endpoints.familyTask.update(
            alice.session,
            created.copyWith(assignedToId: strangerAppUser.id),
          ),
          throwsA(isA<ValidationException>()),
        );
      },
    );

    test('when deleting task then it is removed', () async {
      final alice = await signedInAs(sessionBuilder);
      final group = await endpoints.familyGroup.create(
        alice.session,
        'Gia đình B',
      );
      final aliceAppUser = await getAppUser(alice);

      final session = sessionBuilder.build();
      final created = await taskService.create(
        session,
        FamilyTask(
          scheduledNotifyInstanceId: UuidValue.fromString('00000000-0000-0000-0000-000000000000'),
          name: 'Gấp quần áo',
          items: [],
          familyGroupId: group.id!,
          assignedToId: aliceAppUser.id!,
          createById: aliceAppUser.id!,
        ),
        creatorAppUserId: aliceAppUser.id!,
      );

      final result = await endpoints.familyTask.delete(
        alice.session,
        created.id!,
      );
      expect(result, isTrue);

      await expectLater(
        endpoints.familyTask.getById(alice.session, created.id!),
        throwsA(isA<NotFoundException>()),
      );
    });

    test('when creating task with valid data then task is persisted', () async {
      final alice = await signedInAs(sessionBuilder);
      final group = await endpoints.familyGroup.create(
        alice.session,
        'Gia đình Mới',
      );
      final aliceAppUser = await getAppUser(alice);

      final task = await endpoints.familyTask.create(
        alice.session,
        FamilyTask(
          scheduledNotifyInstanceId: UuidValue.fromString('00000000-0000-0000-0000-000000000000'),
          name: 'Đi chợ',
          description: 'Mua thịt và cá',
          items: [],
          familyGroupId: group.id!,
          assignedToId: aliceAppUser.id!,
          createById: aliceAppUser.id!,
        ),
      );

      expect(task.id, isNotNull);
      expect(task.name, 'Đi chợ');
      expect(task.createById, aliceAppUser.id);
    });

    test(
      'when creating task with assignee and dueDate then creates notification',
      () async {
        final alice = await signedInAs(sessionBuilder);
        final group = await endpoints.familyGroup.create(
          alice.session,
          'Gia đình Nhắc Việc',
        );
        final aliceAppUser = await getAppUser(alice);
        final dueDate = DateTime.now().add(const Duration(days: 2));

        final task = await endpoints.familyTask.create(
          alice.session,
          FamilyTask(
            scheduledNotifyInstanceId: UuidValue.fromString('00000000-0000-0000-0000-000000000000'),
            name: 'Nấu bữa tối',
            items: [],
            familyGroupId: group.id!,
            assignedToId: aliceAppUser.id!,
            createById: aliceAppUser.id!,
            dueDate: dueDate,
          ),
        );

        expect(task.id, isNotNull);

        final session = sessionBuilder.build();
        final notis = await ScheduledNotifyInstance.db.find(
          session,
          where: (t) => t.targetId.equals(aliceAppUser.id!),
        );

        expect(notis, isNotEmpty);
        expect(
          notis.any((n) => n.description == 'Nhắc việc: Nấu bữa tối'),
          isTrue,
        );
      },
    );

    test('when creating task without dueDate then no notification', () async {
      final alice = await signedInAs(sessionBuilder);
      final group = await endpoints.familyGroup.create(
        alice.session,
        'Gia đình Không DueDate',
      );
      final aliceAppUser = await getAppUser(alice);

      await endpoints.familyTask.create(
        alice.session,
        FamilyTask(
          scheduledNotifyInstanceId: UuidValue.fromString('00000000-0000-0000-0000-000000000000'),
          name: 'Việc không hạn chót',
          items: [],
          familyGroupId: group.id!,
          assignedToId: aliceAppUser.id!,
          createById: aliceAppUser.id!,
          dueDate: null,
        ),
      );

      final session = sessionBuilder.build();
      final notis = await ScheduledNotifyInstance.db.find(
        session,
        where: (t) => t.targetId.equals(aliceAppUser.id!),
      );

      expect(
        notis.where((n) => n.description == 'Nhắc việc: Việc không hạn chót'),
        isEmpty,
      );
    });

    test(
      'when creating task with assignee outside group then validation error',
      () async {
        final alice = await signedInAs(sessionBuilder);
        final stranger = await signedInAs(sessionBuilder);
        final group = await endpoints.familyGroup.create(
          alice.session,
          'Gia đình C',
        );
        final aliceAppUser = await getAppUser(alice);

        await endpoints.familyGroup.listMine(stranger.session);
        final strangerAppUser = await getAppUser(stranger);

        await expectLater(
          endpoints.familyTask.create(
            alice.session,
            FamilyTask(
              scheduledNotifyInstanceId: UuidValue.fromString('00000000-0000-0000-0000-000000000000'),
              name: 'Việc lạ',
              items: [],
              familyGroupId: group.id!,
              assignedToId: strangerAppUser.id!,
              createById: aliceAppUser.id!,
            ),
          ),
          throwsA(isA<ValidationException>()),
        );
      },
    );

    test('when non-member creates task then forbidden', () async {
      final alice = await signedInAs(sessionBuilder);
      final bob = await signedInAs(sessionBuilder);
      final group = await endpoints.familyGroup.create(
        alice.session,
        'Gia đình D',
      );

      await expectLater(
        endpoints.familyTask.create(
          bob.session,
          FamilyTask(
            scheduledNotifyInstanceId: UuidValue.fromString('00000000-0000-0000-0000-000000000000'),
            name: 'Hack việc',
            items: [],
            familyGroupId: group.id!,
            assignedToId: 999999,
            createById: 999999,
          ),
        ),
        throwsA(isA<ForbiddenException>()),
      );
    });

    test(
      'personal tasks are hidden from other members and blocked on get/update/delete',
      () async {
        final alice = await signedInAs(sessionBuilder);
        final bob = await signedInAs(sessionBuilder);
        final group = await endpoints.familyGroup.create(
          alice.session,
          'Gia đình E',
        );
        await endpoints.familyGroup.listMine(bob.session);
        final aliceAppUser = await getAppUser(alice);
        final bobAppUser = await getAppUser(bob);

        final session = sessionBuilder.build();
        await FamilyGroupAppUser.db.insertRow(
          session,
          FamilyGroupAppUser(
            familyGroupId: group.id!,
            appUserId: bobAppUser.id!,
          ),
        );

        final personal = await endpoints.familyTask.create(
          alice.session,
          FamilyTask(
            scheduledNotifyInstanceId: UuidValue.fromString('00000000-0000-0000-0000-000000000000'),
            name: 'Mua quà riêng',
            description: '[PERSONAL] ',
            items: [],
            familyGroupId: group.id!,
            // Kể cả client gửi assignedToId là bob, server phải gán về alice
            assignedToId: bobAppUser.id!,
            createById: aliceAppUser.id!,
          ),
        );
        expect(personal.assignedToId, aliceAppUser.id);

        final shared = await endpoints.familyTask.create(
          alice.session,
          FamilyTask(
            scheduledNotifyInstanceId: UuidValue.fromString('00000000-0000-0000-0000-000000000000'),
            name: 'Quét nhà',
            items: [],
            familyGroupId: group.id!,
            assignedToId: bobAppUser.id!,
            createById: aliceAppUser.id!,
          ),
        );

        final aliceList = await endpoints.familyTask.listByFamily(
          alice.session,
          group.id!,
        );
        expect(
          aliceList.map((t) => t.id),
          containsAll([personal.id, shared.id]),
        );

        final bobList = await endpoints.familyTask.listByFamily(
          bob.session,
          group.id!,
        );
        expect(bobList.map((t) => t.id), contains(shared.id));
        expect(bobList.map((t) => t.id), isNot(contains(personal.id)));

        await expectLater(
          endpoints.familyTask.getById(bob.session, personal.id!),
          throwsA(isA<ForbiddenException>()),
        );
        await expectLater(
          endpoints.familyTask.update(
            bob.session,
            personal.copyWith(name: 'Đổi lén'),
          ),
          throwsA(isA<ForbiddenException>()),
        );
        await expectLater(
          endpoints.familyTask.delete(bob.session, personal.id!),
          throwsA(isA<ForbiddenException>()),
        );
      },
    );
  });
}
