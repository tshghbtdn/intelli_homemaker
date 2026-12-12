/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:typed_data' as _idt;
import 'package:intelli_homemaker_server/src/generated/family_task.dart'
    as _in30pp4x;
import 'package:intelli_homemaker_server/src/generated/fridge_Item.dart'
    as _iopgzxz2;
import 'package:intelli_homemaker_server/src/generated/meal_plan_entry.dart'
    as _iex3noqm;
import 'package:intelli_homemaker_server/src/generated/meal_recipe.dart'
    as _ivpng59x;
import 'package:intelli_homemaker_server/src/generated/meal_suggestion_range.dart'
    as _i6kagzvg;
import 'package:intelli_homemaker_server/src/generated/meal_suggestion_sort.dart'
    as _iiz1bjye;
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    as _iais;
import '../auth/email_idp_endpoint.dart' as _iuc1hd5t;
import '../auth/jwt_refresh_endpoint.dart' as _inwq3ztq;
import '../endpoints/family_group_endpoint.dart' as _is7fgvcm;
import '../endpoints/family_task_endpoint.dart' as _iac57e8u;
import '../endpoints/fridge_item_endpoint.dart' as _id6k2vj4;
import '../endpoints/fridge_stats_endpoint.dart' as _ivbwkp4f;
import '../endpoints/image_endpoint.dart' as _iu0td00j;
import '../endpoints/meal_plan_entry_endpoint.dart' as _i9wzaosp;
import '../endpoints/meal_recipe_endpoint.dart' as _iw8wqjnk;
import '../endpoints/meal_suggestion_endpoint.dart' as _iigivsz3;
import '../endpoints/system/app_user_admin_endpoint.dart' as _ifaoy76d;
import '../endpoints/system/category_admin_endpoint.dart' as _iis72jmi;
import '../endpoints/system/category_endpoint.dart' as _iwsngajf;
import '../endpoints/system/food_item_admin_endpoint.dart' as _it89sx7r;
import '../endpoints/system/food_item_endpoint.dart' as _ikz5giy9;
import '../endpoints/system/measuring_unit_admin_endpoint.dart' as _ii16ul12;
import '../endpoints/system/measuring_unit_endpoint.dart' as _ir9e9ju4;
import '../endpoints/user_profile_endpoint.dart' as _i5r4pchv;

class Endpoints extends _is.EndpointDispatch {
  @override
  void initializeEndpoints(_is.Server server) {
    var endpoints = <String, _is.Endpoint>{
      'emailIdp': _iuc1hd5t.EmailIdpEndpoint()
        ..initialize(
          server,
          'emailIdp',
          null,
        ),
      'jwtRefresh': _inwq3ztq.JwtRefreshEndpoint()
        ..initialize(
          server,
          'jwtRefresh',
          null,
        ),
      'familyGroup': _is7fgvcm.FamilyGroupEndpoint()
        ..initialize(
          server,
          'familyGroup',
          null,
        ),
      'familyTask': _iac57e8u.FamilyTaskEndpoint()
        ..initialize(
          server,
          'familyTask',
          null,
        ),
      'fridgeItem': _id6k2vj4.FridgeItemEndpoint()
        ..initialize(
          server,
          'fridgeItem',
          null,
        ),
      'fridgeStats': _ivbwkp4f.FridgeStatsEndpoint()
        ..initialize(
          server,
          'fridgeStats',
          null,
        ),
      'image': _iu0td00j.ImageEndpoint()
        ..initialize(
          server,
          'image',
          null,
        ),
      'mealPlanEntry': _i9wzaosp.MealPlanEntryEndpoint()
        ..initialize(
          server,
          'mealPlanEntry',
          null,
        ),
      'mealRecipe': _iw8wqjnk.MealRecipeEndpoint()
        ..initialize(
          server,
          'mealRecipe',
          null,
        ),
      'mealSuggestion': _iigivsz3.MealSuggestionEndpoint()
        ..initialize(
          server,
          'mealSuggestion',
          null,
        ),
      'userAdmin': _ifaoy76d.UserAdminEndpoint()
        ..initialize(
          server,
          'userAdmin',
          null,
        ),
      'categoryAdmin': _iis72jmi.CategoryAdminEndpoint()
        ..initialize(
          server,
          'categoryAdmin',
          null,
        ),
      'category': _iwsngajf.CategoryEndpoint()
        ..initialize(
          server,
          'category',
          null,
        ),
      'foodItemAdmin': _it89sx7r.FoodItemAdminEndpoint()
        ..initialize(
          server,
          'foodItemAdmin',
          null,
        ),
      'foodItem': _ikz5giy9.FoodItemEndpoint()
        ..initialize(
          server,
          'foodItem',
          null,
        ),
      'measuringUnitAdmin': _ii16ul12.MeasuringUnitAdminEndpoint()
        ..initialize(
          server,
          'measuringUnitAdmin',
          null,
        ),
      'measuringUnit': _ir9e9ju4.MeasuringUnitEndpoint()
        ..initialize(
          server,
          'measuringUnit',
          null,
        ),
      'userProfile': _i5r4pchv.UserProfileEndpoint()
        ..initialize(
          server,
          'userProfile',
          null,
        ),
    };
    connectors['emailIdp'] = _is.EndpointConnector(
      name: 'emailIdp',
      endpoint: endpoints['emailIdp']!,
      methodConnectors: {
        'login': _is.MethodConnector(
          name: 'login',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint).login(
                    session,
                    email: params['email'],
                    password: params['password'],
                  ),
        ),
        'startRegistration': _is.MethodConnector(
          name: 'startRegistration',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .startRegistration(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyRegistrationCode': _is.MethodConnector(
          name: 'verifyRegistrationCode',
          params: {
            'accountRequestId': _is.ParameterDescription(
              name: 'accountRequestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _is.ParameterDescription(
              name: 'verificationCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .verifyRegistrationCode(
                    session,
                    accountRequestId: params['accountRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishRegistration': _is.MethodConnector(
          name: 'finishRegistration',
          params: {
            'registrationToken': _is.ParameterDescription(
              name: 'registrationToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishRegistration(
                    session,
                    registrationToken: params['registrationToken'],
                    password: params['password'],
                  ),
        ),
        'startPasswordReset': _is.MethodConnector(
          name: 'startPasswordReset',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .startPasswordReset(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyPasswordResetCode': _is.MethodConnector(
          name: 'verifyPasswordResetCode',
          params: {
            'passwordResetRequestId': _is.ParameterDescription(
              name: 'passwordResetRequestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _is.ParameterDescription(
              name: 'verificationCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .verifyPasswordResetCode(
                    session,
                    passwordResetRequestId: params['passwordResetRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishPasswordReset': _is.MethodConnector(
          name: 'finishPasswordReset',
          params: {
            'finishPasswordResetToken': _is.ParameterDescription(
              name: 'finishPasswordResetToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'newPassword': _is.ParameterDescription(
              name: 'newPassword',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishPasswordReset(
                    session,
                    finishPasswordResetToken:
                        params['finishPasswordResetToken'],
                    newPassword: params['newPassword'],
                  ),
        ),
        'hasAccount': _is.MethodConnector(
          name: 'hasAccount',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .hasAccount(session),
        ),
      },
    );
    connectors['jwtRefresh'] = _is.EndpointConnector(
      name: 'jwtRefresh',
      endpoint: endpoints['jwtRefresh']!,
      methodConnectors: {
        'refreshAccessToken': _is.MethodConnector(
          name: 'refreshAccessToken',
          params: {
            'refreshToken': _is.ParameterDescription(
              name: 'refreshToken',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['jwtRefresh'] as _inwq3ztq.JwtRefreshEndpoint)
                      .refreshAccessToken(
                        session,
                        refreshToken: params['refreshToken'],
                      ),
        ),
      },
    );
    connectors['familyGroup'] = _is.EndpointConnector(
      name: 'familyGroup',
      endpoint: endpoints['familyGroup']!,
      methodConnectors: {
        'create': _is.MethodConnector(
          name: 'create',
          params: {
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['familyGroup'] as _is7fgvcm.FamilyGroupEndpoint)
                      .create(
                        session,
                        params['name'],
                      ),
        ),
        'listMine': _is.MethodConnector(
          name: 'listMine',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['familyGroup'] as _is7fgvcm.FamilyGroupEndpoint)
                      .listMine(session),
        ),
        'getById': _is.MethodConnector(
          name: 'getById',
          params: {
            'groupId': _is.ParameterDescription(
              name: 'groupId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['familyGroup'] as _is7fgvcm.FamilyGroupEndpoint)
                      .getById(
                        session,
                        params['groupId'],
                      ),
        ),
        'listMembers': _is.MethodConnector(
          name: 'listMembers',
          params: {
            'groupId': _is.ParameterDescription(
              name: 'groupId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['familyGroup'] as _is7fgvcm.FamilyGroupEndpoint)
                      .listMembers(
                        session,
                        params['groupId'],
                      ),
        ),
        'rename': _is.MethodConnector(
          name: 'rename',
          params: {
            'groupId': _is.ParameterDescription(
              name: 'groupId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['familyGroup'] as _is7fgvcm.FamilyGroupEndpoint)
                      .rename(
                        session,
                        params['groupId'],
                        params['name'],
                      ),
        ),
        'addMemberByEmail': _is.MethodConnector(
          name: 'addMemberByEmail',
          params: {
            'groupId': _is.ParameterDescription(
              name: 'groupId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['familyGroup'] as _is7fgvcm.FamilyGroupEndpoint)
                      .addMemberByEmail(
                        session,
                        params['groupId'],
                        params['email'],
                      ),
        ),
        'removeMember': _is.MethodConnector(
          name: 'removeMember',
          params: {
            'groupId': _is.ParameterDescription(
              name: 'groupId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'appUserId': _is.ParameterDescription(
              name: 'appUserId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['familyGroup'] as _is7fgvcm.FamilyGroupEndpoint)
                      .removeMember(
                        session,
                        params['groupId'],
                        params['appUserId'],
                      ),
        ),
        'delete': _is.MethodConnector(
          name: 'delete',
          params: {
            'groupId': _is.ParameterDescription(
              name: 'groupId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['familyGroup'] as _is7fgvcm.FamilyGroupEndpoint)
                      .delete(
                        session,
                        params['groupId'],
                      ),
        ),
      },
    );
    connectors['familyTask'] = _is.EndpointConnector(
      name: 'familyTask',
      endpoint: endpoints['familyTask']!,
      methodConnectors: {
        'create': _is.MethodConnector(
          name: 'create',
          params: {
            'task': _is.ParameterDescription(
              name: 'task',
              type: _is.getType<_in30pp4x.FamilyTask>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['familyTask'] as _iac57e8u.FamilyTaskEndpoint)
                      .create(
                        session,
                        params['task'],
                      ),
        ),
        'listByFamily': _is.MethodConnector(
          name: 'listByFamily',
          params: {
            'familyGroupId': _is.ParameterDescription(
              name: 'familyGroupId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'limit': _is.ParameterDescription(
              name: 'limit',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'offset': _is.ParameterDescription(
              name: 'offset',
              type: _is.getType<int?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['familyTask'] as _iac57e8u.FamilyTaskEndpoint)
                      .listByFamily(
                        session,
                        params['familyGroupId'],
                        limit: params['limit'],
                        offset: params['offset'],
                      ),
        ),
        'getById': _is.MethodConnector(
          name: 'getById',
          params: {
            'taskId': _is.ParameterDescription(
              name: 'taskId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['familyTask'] as _iac57e8u.FamilyTaskEndpoint)
                      .getById(
                        session,
                        params['taskId'],
                      ),
        ),
        'update': _is.MethodConnector(
          name: 'update',
          params: {
            'task': _is.ParameterDescription(
              name: 'task',
              type: _is.getType<_in30pp4x.FamilyTask>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['familyTask'] as _iac57e8u.FamilyTaskEndpoint)
                      .update(
                        session,
                        params['task'],
                      ),
        ),
        'delete': _is.MethodConnector(
          name: 'delete',
          params: {
            'taskId': _is.ParameterDescription(
              name: 'taskId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['familyTask'] as _iac57e8u.FamilyTaskEndpoint)
                      .delete(
                        session,
                        params['taskId'],
                      ),
        ),
      },
    );
    connectors['fridgeItem'] = _is.EndpointConnector(
      name: 'fridgeItem',
      endpoint: endpoints['fridgeItem']!,
      methodConnectors: {
        'listByFamily': _is.MethodConnector(
          name: 'listByFamily',
          params: {
            'familyGroupId': _is.ParameterDescription(
              name: 'familyGroupId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'limit': _is.ParameterDescription(
              name: 'limit',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'offset': _is.ParameterDescription(
              name: 'offset',
              type: _is.getType<int?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['fridgeItem'] as _id6k2vj4.FridgeItemEndpoint)
                      .listByFamily(
                        session,
                        params['familyGroupId'],
                        limit: params['limit'],
                        offset: params['offset'],
                      ),
        ),
        'getById': _is.MethodConnector(
          name: 'getById',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['fridgeItem'] as _id6k2vj4.FridgeItemEndpoint)
                      .getById(
                        session,
                        params['id'],
                      ),
        ),
        'create': _is.MethodConnector(
          name: 'create',
          params: {
            'item': _is.ParameterDescription(
              name: 'item',
              type: _is.getType<_iopgzxz2.FridgeItem>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['fridgeItem'] as _id6k2vj4.FridgeItemEndpoint)
                      .create(
                        session,
                        params['item'],
                      ),
        ),
        'update': _is.MethodConnector(
          name: 'update',
          params: {
            'item': _is.ParameterDescription(
              name: 'item',
              type: _is.getType<_iopgzxz2.FridgeItem>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['fridgeItem'] as _id6k2vj4.FridgeItemEndpoint)
                      .update(
                        session,
                        params['item'],
                      ),
        ),
        'delete': _is.MethodConnector(
          name: 'delete',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['fridgeItem'] as _id6k2vj4.FridgeItemEndpoint)
                      .delete(
                        session,
                        params['id'],
                      ),
        ),
      },
    );
    connectors['fridgeStats'] = _is.EndpointConnector(
      name: 'fridgeStats',
      endpoint: endpoints['fridgeStats']!,
      methodConnectors: {
        'getMonthlyStats': _is.MethodConnector(
          name: 'getMonthlyStats',
          params: {
            'familyGroupId': _is.ParameterDescription(
              name: 'familyGroupId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'year': _is.ParameterDescription(
              name: 'year',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'month': _is.ParameterDescription(
              name: 'month',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['fridgeStats'] as _ivbwkp4f.FridgeStatsEndpoint)
                      .getMonthlyStats(
                        session,
                        params['familyGroupId'],
                        year: params['year'],
                        month: params['month'],
                      ),
        ),
      },
    );
    connectors['image'] = _is.EndpointConnector(
      name: 'image',
      endpoint: endpoints['image']!,
      methodConnectors: {
        'createFoodItemImage': _is.MethodConnector(
          name: 'createFoodItemImage',
          params: {
            'foodItemId': _is.ParameterDescription(
              name: 'foodItemId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'data': _is.ParameterDescription(
              name: 'data',
              type: _is.getType<_idt.ByteData>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['image'] as _iu0td00j.ImageEndpoint)
                  .createFoodItemImage(
                    session,
                    params['foodItemId'],
                    params['data'],
                  ),
        ),
        'deleteFoodItemImage': _is.MethodConnector(
          name: 'deleteFoodItemImage',
          params: {
            'foodItemId': _is.ParameterDescription(
              name: 'foodItemId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['image'] as _iu0td00j.ImageEndpoint)
                  .deleteFoodItemImage(
                    session,
                    params['foodItemId'],
                  ),
        ),
        'getFoodItemImage': _is.MethodConnector(
          name: 'getFoodItemImage',
          params: {
            'foodItemId': _is.ParameterDescription(
              name: 'foodItemId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['image'] as _iu0td00j.ImageEndpoint)
                  .getFoodItemImage(
                    session,
                    params['foodItemId'],
                  ),
        ),
        'createCategoryImage': _is.MethodConnector(
          name: 'createCategoryImage',
          params: {
            'categoryId': _is.ParameterDescription(
              name: 'categoryId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'data': _is.ParameterDescription(
              name: 'data',
              type: _is.getType<_idt.ByteData>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['image'] as _iu0td00j.ImageEndpoint)
                  .createCategoryImage(
                    session,
                    params['categoryId'],
                    params['data'],
                  ),
        ),
        'deleteCategoryImage': _is.MethodConnector(
          name: 'deleteCategoryImage',
          params: {
            'categoryId': _is.ParameterDescription(
              name: 'categoryId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['image'] as _iu0td00j.ImageEndpoint)
                  .deleteCategoryImage(
                    session,
                    params['categoryId'],
                  ),
        ),
        'getCategoryImage': _is.MethodConnector(
          name: 'getCategoryImage',
          params: {
            'categoryId': _is.ParameterDescription(
              name: 'categoryId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['image'] as _iu0td00j.ImageEndpoint)
                  .getCategoryImage(
                    session,
                    params['categoryId'],
                  ),
        ),
        'createUserAvatar': _is.MethodConnector(
          name: 'createUserAvatar',
          params: {
            'data': _is.ParameterDescription(
              name: 'data',
              type: _is.getType<_idt.ByteData>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['image'] as _iu0td00j.ImageEndpoint)
                  .createUserAvatar(
                    session,
                    params['data'],
                  ),
        ),
        'deleteUserAvatar': _is.MethodConnector(
          name: 'deleteUserAvatar',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['image'] as _iu0td00j.ImageEndpoint)
                  .deleteUserAvatar(session),
        ),
        'getUserAvatar': _is.MethodConnector(
          name: 'getUserAvatar',
          params: {
            'appUserId': _is.ParameterDescription(
              name: 'appUserId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['image'] as _iu0td00j.ImageEndpoint).getUserAvatar(
                    session,
                    params['appUserId'],
                  ),
        ),
        'getMyAvatar': _is.MethodConnector(
          name: 'getMyAvatar',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['image'] as _iu0td00j.ImageEndpoint)
                  .getMyAvatar(session),
        ),
        'createMealRecipeImage': _is.MethodConnector(
          name: 'createMealRecipeImage',
          params: {
            'recipeId': _is.ParameterDescription(
              name: 'recipeId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'data': _is.ParameterDescription(
              name: 'data',
              type: _is.getType<_idt.ByteData>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['image'] as _iu0td00j.ImageEndpoint)
                  .createMealRecipeImage(
                    session,
                    params['recipeId'],
                    params['data'],
                  ),
        ),
        'deleteMealRecipeImage': _is.MethodConnector(
          name: 'deleteMealRecipeImage',
          params: {
            'recipeId': _is.ParameterDescription(
              name: 'recipeId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['image'] as _iu0td00j.ImageEndpoint)
                  .deleteMealRecipeImage(
                    session,
                    params['recipeId'],
                  ),
        ),
        'getMealRecipeImage': _is.MethodConnector(
          name: 'getMealRecipeImage',
          params: {
            'recipeId': _is.ParameterDescription(
              name: 'recipeId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['image'] as _iu0td00j.ImageEndpoint)
                  .getMealRecipeImage(
                    session,
                    params['recipeId'],
                  ),
        ),
      },
    );
    connectors['mealPlanEntry'] = _is.EndpointConnector(
      name: 'mealPlanEntry',
      endpoint: endpoints['mealPlanEntry']!,
      methodConnectors: {
        'listByFamily': _is.MethodConnector(
          name: 'listByFamily',
          params: {
            'familyGroupId': _is.ParameterDescription(
              name: 'familyGroupId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'limit': _is.ParameterDescription(
              name: 'limit',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'offset': _is.ParameterDescription(
              name: 'offset',
              type: _is.getType<int?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['mealPlanEntry']
                          as _i9wzaosp.MealPlanEntryEndpoint)
                      .listByFamily(
                        session,
                        params['familyGroupId'],
                        limit: params['limit'],
                        offset: params['offset'],
                      ),
        ),
        'getById': _is.MethodConnector(
          name: 'getById',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['mealPlanEntry']
                          as _i9wzaosp.MealPlanEntryEndpoint)
                      .getById(
                        session,
                        params['id'],
                      ),
        ),
        'create': _is.MethodConnector(
          name: 'create',
          params: {
            'entry': _is.ParameterDescription(
              name: 'entry',
              type: _is.getType<_iex3noqm.MealPlanEntry>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['mealPlanEntry']
                          as _i9wzaosp.MealPlanEntryEndpoint)
                      .create(
                        session,
                        params['entry'],
                      ),
        ),
        'update': _is.MethodConnector(
          name: 'update',
          params: {
            'entry': _is.ParameterDescription(
              name: 'entry',
              type: _is.getType<_iex3noqm.MealPlanEntry>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['mealPlanEntry']
                          as _i9wzaosp.MealPlanEntryEndpoint)
                      .update(
                        session,
                        params['entry'],
                      ),
        ),
        'delete': _is.MethodConnector(
          name: 'delete',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['mealPlanEntry']
                          as _i9wzaosp.MealPlanEntryEndpoint)
                      .delete(
                        session,
                        params['id'],
                      ),
        ),
      },
    );
    connectors['mealRecipe'] = _is.EndpointConnector(
      name: 'mealRecipe',
      endpoint: endpoints['mealRecipe']!,
      methodConnectors: {
        'create': _is.MethodConnector(
          name: 'create',
          params: {
            'recipe': _is.ParameterDescription(
              name: 'recipe',
              type: _is.getType<_ivpng59x.MealRecipe>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['mealRecipe'] as _iw8wqjnk.MealRecipeEndpoint)
                      .create(
                        session,
                        params['recipe'],
                      ),
        ),
        'update': _is.MethodConnector(
          name: 'update',
          params: {
            'recipe': _is.ParameterDescription(
              name: 'recipe',
              type: _is.getType<_ivpng59x.MealRecipe>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['mealRecipe'] as _iw8wqjnk.MealRecipeEndpoint)
                      .update(
                        session,
                        params['recipe'],
                      ),
        ),
        'delete': _is.MethodConnector(
          name: 'delete',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['mealRecipe'] as _iw8wqjnk.MealRecipeEndpoint)
                      .delete(
                        session,
                        params['id'],
                      ),
        ),
        'getById': _is.MethodConnector(
          name: 'getById',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['mealRecipe'] as _iw8wqjnk.MealRecipeEndpoint)
                      .getById(
                        session,
                        params['id'],
                      ),
        ),
        'listMine': _is.MethodConnector(
          name: 'listMine',
          params: {
            'limit': _is.ParameterDescription(
              name: 'limit',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'offset': _is.ParameterDescription(
              name: 'offset',
              type: _is.getType<int?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['mealRecipe'] as _iw8wqjnk.MealRecipeEndpoint)
                      .listMine(
                        session,
                        limit: params['limit'],
                        offset: params['offset'],
                      ),
        ),
        'listFamily': _is.MethodConnector(
          name: 'listFamily',
          params: {
            'familyGroupId': _is.ParameterDescription(
              name: 'familyGroupId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'limit': _is.ParameterDescription(
              name: 'limit',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'offset': _is.ParameterDescription(
              name: 'offset',
              type: _is.getType<int?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['mealRecipe'] as _iw8wqjnk.MealRecipeEndpoint)
                      .listFamily(
                        session,
                        params['familyGroupId'],
                        limit: params['limit'],
                        offset: params['offset'],
                      ),
        ),
        'listPublic': _is.MethodConnector(
          name: 'listPublic',
          params: {
            'search': _is.ParameterDescription(
              name: 'search',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'limit': _is.ParameterDescription(
              name: 'limit',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'offset': _is.ParameterDescription(
              name: 'offset',
              type: _is.getType<int?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['mealRecipe'] as _iw8wqjnk.MealRecipeEndpoint)
                      .listPublic(
                        session,
                        search: params['search'],
                        limit: params['limit'],
                        offset: params['offset'],
                      ),
        ),
        'listSaved': _is.MethodConnector(
          name: 'listSaved',
          params: {
            'limit': _is.ParameterDescription(
              name: 'limit',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'offset': _is.ParameterDescription(
              name: 'offset',
              type: _is.getType<int?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['mealRecipe'] as _iw8wqjnk.MealRecipeEndpoint)
                      .listSaved(
                        session,
                        limit: params['limit'],
                        offset: params['offset'],
                      ),
        ),
        'saveBookmark': _is.MethodConnector(
          name: 'saveBookmark',
          params: {
            'recipeId': _is.ParameterDescription(
              name: 'recipeId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['mealRecipe'] as _iw8wqjnk.MealRecipeEndpoint)
                      .saveBookmark(
                        session,
                        params['recipeId'],
                      ),
        ),
        'removeBookmark': _is.MethodConnector(
          name: 'removeBookmark',
          params: {
            'recipeId': _is.ParameterDescription(
              name: 'recipeId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['mealRecipe'] as _iw8wqjnk.MealRecipeEndpoint)
                      .removeBookmark(
                        session,
                        params['recipeId'],
                      ),
        ),
        'list': _is.MethodConnector(
          name: 'list',
          params: {
            'limit': _is.ParameterDescription(
              name: 'limit',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'offset': _is.ParameterDescription(
              name: 'offset',
              type: _is.getType<int?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['mealRecipe'] as _iw8wqjnk.MealRecipeEndpoint)
                      .list(
                        session,
                        limit: params['limit'],
                        offset: params['offset'],
                      ),
        ),
      },
    );
    connectors['mealSuggestion'] = _is.EndpointConnector(
      name: 'mealSuggestion',
      endpoint: endpoints['mealSuggestion']!,
      methodConnectors: {
        'suggestForFamily': _is.MethodConnector(
          name: 'suggestForFamily',
          params: {
            'familyGroupId': _is.ParameterDescription(
              name: 'familyGroupId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'sort': _is.ParameterDescription(
              name: 'sort',
              type: _is.getType<_iiz1bjye.MealSuggestionSort?>(),
              nullable: true,
            ),
            'range': _is.ParameterDescription(
              name: 'range',
              type: _is.getType<_i6kagzvg.MealSuggestionRange?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['mealSuggestion']
                          as _iigivsz3.MealSuggestionEndpoint)
                      .suggestForFamily(
                        session,
                        params['familyGroupId'],
                        sort: params['sort'],
                        range: params['range'],
                      ),
        ),
      },
    );
    connectors['userAdmin'] = _is.EndpointConnector(
      name: 'userAdmin',
      endpoint: endpoints['userAdmin']!,
      methodConnectors: {
        'listUsers': _is.MethodConnector(
          name: 'listUsers',
          params: {
            'limit': _is.ParameterDescription(
              name: 'limit',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'offset': _is.ParameterDescription(
              name: 'offset',
              type: _is.getType<int?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['userAdmin'] as _ifaoy76d.UserAdminEndpoint)
                  .listUsers(
                    session,
                    limit: params['limit'],
                    offset: params['offset'],
                  ),
        ),
        'findByEmail': _is.MethodConnector(
          name: 'findByEmail',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['userAdmin'] as _ifaoy76d.UserAdminEndpoint)
                  .findByEmail(
                    session,
                    params['email'],
                  ),
        ),
        'getEmail': _is.MethodConnector(
          name: 'getEmail',
          params: {
            'authUserId': _is.ParameterDescription(
              name: 'authUserId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['userAdmin'] as _ifaoy76d.UserAdminEndpoint)
                  .getEmail(
                    session,
                    params['authUserId'],
                  ),
        ),
        'setAdminRole': _is.MethodConnector(
          name: 'setAdminRole',
          params: {
            'authUserId': _is.ParameterDescription(
              name: 'authUserId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'isAdmin': _is.ParameterDescription(
              name: 'isAdmin',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['userAdmin'] as _ifaoy76d.UserAdminEndpoint)
                  .setAdminRole(
                    session,
                    params['authUserId'],
                    params['isAdmin'],
                  ),
        ),
        'setBlocked': _is.MethodConnector(
          name: 'setBlocked',
          params: {
            'authUserId': _is.ParameterDescription(
              name: 'authUserId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'blocked': _is.ParameterDescription(
              name: 'blocked',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['userAdmin'] as _ifaoy76d.UserAdminEndpoint)
                  .setBlocked(
                    session,
                    params['authUserId'],
                    params['blocked'],
                  ),
        ),
        'deleteUser': _is.MethodConnector(
          name: 'deleteUser',
          params: {
            'authUserId': _is.ParameterDescription(
              name: 'authUserId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['userAdmin'] as _ifaoy76d.UserAdminEndpoint)
                  .deleteUser(
                    session,
                    params['authUserId'],
                  ),
        ),
      },
    );
    connectors['categoryAdmin'] = _is.EndpointConnector(
      name: 'categoryAdmin',
      endpoint: endpoints['categoryAdmin']!,
      methodConnectors: {
        'create': _is.MethodConnector(
          name: 'create',
          params: {
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'description': _is.ParameterDescription(
              name: 'description',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['categoryAdmin']
                          as _iis72jmi.CategoryAdminEndpoint)
                      .create(
                        session,
                        params['name'],
                        description: params['description'],
                      ),
        ),
        'update': _is.MethodConnector(
          name: 'update',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'description': _is.ParameterDescription(
              name: 'description',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['categoryAdmin']
                          as _iis72jmi.CategoryAdminEndpoint)
                      .update(
                        session,
                        params['id'],
                        params['name'],
                        description: params['description'],
                      ),
        ),
        'delete': _is.MethodConnector(
          name: 'delete',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['categoryAdmin']
                          as _iis72jmi.CategoryAdminEndpoint)
                      .delete(
                        session,
                        params['id'],
                      ),
        ),
        'assignFoodItem': _is.MethodConnector(
          name: 'assignFoodItem',
          params: {
            'categoryId': _is.ParameterDescription(
              name: 'categoryId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'foodItemId': _is.ParameterDescription(
              name: 'foodItemId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['categoryAdmin']
                          as _iis72jmi.CategoryAdminEndpoint)
                      .assignFoodItem(
                        session,
                        params['categoryId'],
                        params['foodItemId'],
                      ),
        ),
        'removeFoodItem': _is.MethodConnector(
          name: 'removeFoodItem',
          params: {
            'categoryId': _is.ParameterDescription(
              name: 'categoryId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'foodItemId': _is.ParameterDescription(
              name: 'foodItemId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['categoryAdmin']
                          as _iis72jmi.CategoryAdminEndpoint)
                      .removeFoodItem(
                        session,
                        params['categoryId'],
                        params['foodItemId'],
                      ),
        ),
      },
    );
    connectors['category'] = _is.EndpointConnector(
      name: 'category',
      endpoint: endpoints['category']!,
      methodConnectors: {
        'getById': _is.MethodConnector(
          name: 'getById',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['category'] as _iwsngajf.CategoryEndpoint).getById(
                    session,
                    params['id'],
                  ),
        ),
        'search': _is.MethodConnector(
          name: 'search',
          params: {
            'query': _is.ParameterDescription(
              name: 'query',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'limit': _is.ParameterDescription(
              name: 'limit',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'offset': _is.ParameterDescription(
              name: 'offset',
              type: _is.getType<int?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['category'] as _iwsngajf.CategoryEndpoint).search(
                    session,
                    query: params['query'],
                    limit: params['limit'],
                    offset: params['offset'],
                  ),
        ),
        'listFoodItems': _is.MethodConnector(
          name: 'listFoodItems',
          params: {
            'categoryId': _is.ParameterDescription(
              name: 'categoryId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['category'] as _iwsngajf.CategoryEndpoint)
                  .listFoodItems(
                    session,
                    params['categoryId'],
                  ),
        ),
        'listCategoriesForFoodItem': _is.MethodConnector(
          name: 'listCategoriesForFoodItem',
          params: {
            'foodItemId': _is.ParameterDescription(
              name: 'foodItemId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['category'] as _iwsngajf.CategoryEndpoint)
                  .listCategoriesForFoodItem(
                    session,
                    params['foodItemId'],
                  ),
        ),
      },
    );
    connectors['foodItemAdmin'] = _is.EndpointConnector(
      name: 'foodItemAdmin',
      endpoint: endpoints['foodItemAdmin']!,
      methodConnectors: {
        'create': _is.MethodConnector(
          name: 'create',
          params: {
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'description': _is.ParameterDescription(
              name: 'description',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['foodItemAdmin']
                          as _it89sx7r.FoodItemAdminEndpoint)
                      .create(
                        session,
                        params['name'],
                        description: params['description'],
                      ),
        ),
        'update': _is.MethodConnector(
          name: 'update',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'description': _is.ParameterDescription(
              name: 'description',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['foodItemAdmin']
                          as _it89sx7r.FoodItemAdminEndpoint)
                      .update(
                        session,
                        params['id'],
                        params['name'],
                        description: params['description'],
                      ),
        ),
        'delete': _is.MethodConnector(
          name: 'delete',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['foodItemAdmin']
                          as _it89sx7r.FoodItemAdminEndpoint)
                      .delete(
                        session,
                        params['id'],
                      ),
        ),
      },
    );
    connectors['foodItem'] = _is.EndpointConnector(
      name: 'foodItem',
      endpoint: endpoints['foodItem']!,
      methodConnectors: {
        'getById': _is.MethodConnector(
          name: 'getById',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['foodItem'] as _ikz5giy9.FoodItemEndpoint).getById(
                    session,
                    params['id'],
                  ),
        ),
        'search': _is.MethodConnector(
          name: 'search',
          params: {
            'query': _is.ParameterDescription(
              name: 'query',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'limit': _is.ParameterDescription(
              name: 'limit',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'offset': _is.ParameterDescription(
              name: 'offset',
              type: _is.getType<int?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['foodItem'] as _ikz5giy9.FoodItemEndpoint).search(
                    session,
                    query: params['query'],
                    limit: params['limit'],
                    offset: params['offset'],
                  ),
        ),
      },
    );
    connectors['measuringUnitAdmin'] = _is.EndpointConnector(
      name: 'measuringUnitAdmin',
      endpoint: endpoints['measuringUnitAdmin']!,
      methodConnectors: {
        'create': _is.MethodConnector(
          name: 'create',
          params: {
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'baseUnitId': _is.ParameterDescription(
              name: 'baseUnitId',
              type: _is.getType<_is.UuidValue?>(),
              nullable: true,
            ),
            'scaleFactor': _is.ParameterDescription(
              name: 'scaleFactor',
              type: _is.getType<double?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['measuringUnitAdmin']
                          as _ii16ul12.MeasuringUnitAdminEndpoint)
                      .create(
                        session,
                        params['name'],
                        baseUnitId: params['baseUnitId'],
                        scaleFactor: params['scaleFactor'],
                      ),
        ),
        'update': _is.MethodConnector(
          name: 'update',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'baseUnitId': _is.ParameterDescription(
              name: 'baseUnitId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'scaleFactor': _is.ParameterDescription(
              name: 'scaleFactor',
              type: _is.getType<double?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['measuringUnitAdmin']
                          as _ii16ul12.MeasuringUnitAdminEndpoint)
                      .update(
                        session,
                        params['id'],
                        params['name'],
                        baseUnitId: params['baseUnitId'],
                        scaleFactor: params['scaleFactor'],
                      ),
        ),
        'delete': _is.MethodConnector(
          name: 'delete',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['measuringUnitAdmin']
                          as _ii16ul12.MeasuringUnitAdminEndpoint)
                      .delete(
                        session,
                        params['id'],
                      ),
        ),
      },
    );
    connectors['measuringUnit'] = _is.EndpointConnector(
      name: 'measuringUnit',
      endpoint: endpoints['measuringUnit']!,
      methodConnectors: {
        'getById': _is.MethodConnector(
          name: 'getById',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['measuringUnit']
                          as _ir9e9ju4.MeasuringUnitEndpoint)
                      .getById(
                        session,
                        params['id'],
                      ),
        ),
        'list': _is.MethodConnector(
          name: 'list',
          params: {
            'query': _is.ParameterDescription(
              name: 'query',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'baseUnitId': _is.ParameterDescription(
              name: 'baseUnitId',
              type: _is.getType<_is.UuidValue?>(),
              nullable: true,
            ),
            'limit': _is.ParameterDescription(
              name: 'limit',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'offset': _is.ParameterDescription(
              name: 'offset',
              type: _is.getType<int?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['measuringUnit']
                          as _ir9e9ju4.MeasuringUnitEndpoint)
                      .list(
                        session,
                        query: params['query'],
                        baseUnitId: params['baseUnitId'],
                        limit: params['limit'],
                        offset: params['offset'],
                      ),
        ),
      },
    );
    connectors['userProfile'] = _is.EndpointConnector(
      name: 'userProfile',
      endpoint: endpoints['userProfile']!,
      methodConnectors: {
        'get': _is.MethodConnector(
          name: 'get',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['userProfile'] as _i5r4pchv.UserProfileEndpoint)
                      .get(session),
        ),
        'changeUserName': _is.MethodConnector(
          name: 'changeUserName',
          params: {
            'userName': _is.ParameterDescription(
              name: 'userName',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['userProfile'] as _i5r4pchv.UserProfileEndpoint)
                      .changeUserName(
                        session,
                        params['userName'],
                      ),
        ),
        'changeFullName': _is.MethodConnector(
          name: 'changeFullName',
          params: {
            'fullName': _is.ParameterDescription(
              name: 'fullName',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['userProfile'] as _i5r4pchv.UserProfileEndpoint)
                      .changeFullName(
                        session,
                        params['fullName'],
                      ),
        ),
        'updateFcmToken': _is.MethodConnector(
          name: 'updateFcmToken',
          params: {
            'fcmToken': _is.ParameterDescription(
              name: 'fcmToken',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['userProfile'] as _i5r4pchv.UserProfileEndpoint)
                      .updateFcmToken(
                        session,
                        params['fcmToken'],
                      ),
        ),
        'deleteMe': _is.MethodConnector(
          name: 'deleteMe',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['userProfile'] as _i5r4pchv.UserProfileEndpoint)
                      .deleteMe(session),
        ),
        'removeUserImage': _is.MethodConnector(
          name: 'removeUserImage',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['userProfile'] as _i5r4pchv.UserProfileEndpoint)
                      .removeUserImage(session),
        ),
        'setUserImage': _is.MethodConnector(
          name: 'setUserImage',
          params: {
            'image': _is.ParameterDescription(
              name: 'image',
              type: _is.getType<_idt.ByteData>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['userProfile'] as _i5r4pchv.UserProfileEndpoint)
                      .setUserImage(
                        session,
                        params['image'],
                      ),
        ),
      },
    );
    modules['serverpod_auth_idp'] = _iais.Endpoints()
      ..initializeEndpoints(server);
    modules['serverpod_auth_core'] = _iacs.Endpoints()
      ..initializeEndpoints(server);
  }
}
