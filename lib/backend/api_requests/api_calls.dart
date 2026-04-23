import 'dart:convert';
import '../schema/structs/index.dart';

import 'package:flutter/foundation.dart';

import '/flutter_flow/flutter_flow_util.dart';
import 'package:ff_commons/api_requests/api_manager.dart';


export 'package:ff_commons/api_requests/api_manager.dart' show ApiCallResponse;

const _kPrivateApiFunctionName = 'ffPrivateApiCall';

/// Start Chronobiology Group Code

class ChronobiologyGroup {
  static String getBaseUrl({
    String? authToken =
        'eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiIsImp0aSI6ImRhYzcxODFjZWVkYmFjNzc2M2E2ZjEzZTI2ZjQxZjQyNWZiZThhOTAzZWVmY2ZhMDQ5ZDExM2MzNjg1NTlmZDE2Y2U2OTcxMWE5MzVkOGMxIn0.eyJhdWQiOiIxIiwianRpIjoiZGFjNzE4MWNlZWRiYWM3NzYzYTZmMTNlMjZmNDFmNDI1ZmJlOGE5MDNlZWZjZmEwNDlkMTEzYzM2ODU1OWZkMTZjZTY5NzExYTkzNWQ4YzEiLCJpYXQiOjE3NTE5Njc1MjIsIm5iZiI6MTc1MTk2NzUyMiwiZXhwIjo0OTA3NjQxMTIxLCJzdWIiOiIzOTE2NSIsInNjb3BlcyI6WyIqIl19.WIspC7L75EVqfrc1-OVW2hE1lTXU2SOBTaZWfHjPcSp3KqN6pTshrek2u72BXyY-L1bMbWUuHFFnsw5xcz5z0iD_PLSa5lS-yAF0q5kgN64Lv_mHHYMPXkGkGOzc9McGNo5hYW-HoNVohNGXocrTqEJfT7M1y_NGHWWz71XCyvQnFo9BZJip7VeXiSCvtvYFRoFiOlMIkRaY8qqTssB3eHu6dOIF3GgvPeBd-Z8ev2SqiOSy0jwPEciMlWi0hHsy8HP0vCkJMJYgjlJjwpgAXjR8zxHYZt14E1q_kvh09jSuZ-W7l83SG3KzgYRppsCU41K3IAOjc40p-4o8UHIgIk2fVL2E_Sy4_pXwzdNp_AySEzPQxxTJmKllJ66WbJaz5M2RMkQIjgpVhFkYiV5q8TOwQ8_8Xy6QUcUDiq1dtZf1x2zUFwJvC0ICE9f2UdvBmWfMlbyk-MvSruDoCrux42_WSF9Ye-MlHvG5dZktBjqP30-fI1HedsCwNzgZxhx32PQXETn5aUAhqlNl91VPqnqfUGMRQ2-ik13vgF5H9KJaGjTJ_-rmhFPv17NFDKUx7PJv41_UVm5cgZjBTFln-mi9eIXRHl0WmRQQNCFYPnT58LcKVbijao2qVvh22TB-KKxsQSQO-mlw8ipUk44_U013wXk69g_Etsf4x4xuk8E',
    String? baseURL = 'https://dev-api.shae.ai',
    String? appToken =
        'egw9bnSf8TYwruUU0wlf0OAn689fgbEk5OKVFvhRnTu3vwSnheHuXD3N1iMi6RGzIcSAktKQGV1ndXJ4Nsp7FcUD2GndJ68dKoybchEF8HQ3rKoYmunZJIUe44hwryuP4Sr5Iecv3Hgi2zGmWryZCbHWpHg',
    String? version = 'v1',
  }) =>
      '${baseURL}/${version}';
  static Map<String, String> headers = {
    'Accept': 'application/json',
    'App': 'shae',
    'AppToken': '[appToken]',
    'Content-Type': 'application/x-www-form-urlencoded',
    'Authorization': 'Bearer [authToken]',
  };
  static GetBestTimesForUserCall getBestTimesForUserCall =
      GetBestTimesForUserCall();
}

class GetBestTimesForUserCall {
  Future<ApiCallResponse> call({
    String? category = 'food',
    String? authToken =
        'eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiIsImp0aSI6ImRhYzcxODFjZWVkYmFjNzc2M2E2ZjEzZTI2ZjQxZjQyNWZiZThhOTAzZWVmY2ZhMDQ5ZDExM2MzNjg1NTlmZDE2Y2U2OTcxMWE5MzVkOGMxIn0.eyJhdWQiOiIxIiwianRpIjoiZGFjNzE4MWNlZWRiYWM3NzYzYTZmMTNlMjZmNDFmNDI1ZmJlOGE5MDNlZWZjZmEwNDlkMTEzYzM2ODU1OWZkMTZjZTY5NzExYTkzNWQ4YzEiLCJpYXQiOjE3NTE5Njc1MjIsIm5iZiI6MTc1MTk2NzUyMiwiZXhwIjo0OTA3NjQxMTIxLCJzdWIiOiIzOTE2NSIsInNjb3BlcyI6WyIqIl19.WIspC7L75EVqfrc1-OVW2hE1lTXU2SOBTaZWfHjPcSp3KqN6pTshrek2u72BXyY-L1bMbWUuHFFnsw5xcz5z0iD_PLSa5lS-yAF0q5kgN64Lv_mHHYMPXkGkGOzc9McGNo5hYW-HoNVohNGXocrTqEJfT7M1y_NGHWWz71XCyvQnFo9BZJip7VeXiSCvtvYFRoFiOlMIkRaY8qqTssB3eHu6dOIF3GgvPeBd-Z8ev2SqiOSy0jwPEciMlWi0hHsy8HP0vCkJMJYgjlJjwpgAXjR8zxHYZt14E1q_kvh09jSuZ-W7l83SG3KzgYRppsCU41K3IAOjc40p-4o8UHIgIk2fVL2E_Sy4_pXwzdNp_AySEzPQxxTJmKllJ66WbJaz5M2RMkQIjgpVhFkYiV5q8TOwQ8_8Xy6QUcUDiq1dtZf1x2zUFwJvC0ICE9f2UdvBmWfMlbyk-MvSruDoCrux42_WSF9Ye-MlHvG5dZktBjqP30-fI1HedsCwNzgZxhx32PQXETn5aUAhqlNl91VPqnqfUGMRQ2-ik13vgF5H9KJaGjTJ_-rmhFPv17NFDKUx7PJv41_UVm5cgZjBTFln-mi9eIXRHl0WmRQQNCFYPnT58LcKVbijao2qVvh22TB-KKxsQSQO-mlw8ipUk44_U013wXk69g_Etsf4x4xuk8E',
    String? baseURL = 'https://dev-api.shae.ai',
    String? appToken =
        'egw9bnSf8TYwruUU0wlf0OAn689fgbEk5OKVFvhRnTu3vwSnheHuXD3N1iMi6RGzIcSAktKQGV1ndXJ4Nsp7FcUD2GndJ68dKoybchEF8HQ3rKoYmunZJIUe44hwryuP4Sr5Iecv3Hgi2zGmWryZCbHWpHg',
    String? version = 'v1',
  }) async {
    final baseUrl = ChronobiologyGroup.getBaseUrl(
      authToken: authToken,
      baseURL: baseURL,
      appToken: appToken,
      version: version,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'Get Best Times For User',
      apiUrl: '${baseUrl}/chrono',
      callType: ApiCallType.GET,
      headers: {
        'Accept': 'application/json',
        'App': 'shae',
        'AppToken': '${appToken}',
        'Content-Type': 'application/x-www-form-urlencoded',
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'category': category,
        'result_format': "flatten",
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List? list(dynamic response) => getJsonField(
        response,
        r'''$[:]''',
        true,
      ) as List?;
}

/// End Chronobiology Group Code

/// Start Dashboard Group Code

class DashboardGroup {
  static String getBaseUrl({
    String? authToken =
        'eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiIsImp0aSI6ImRhYzcxODFjZWVkYmFjNzc2M2E2ZjEzZTI2ZjQxZjQyNWZiZThhOTAzZWVmY2ZhMDQ5ZDExM2MzNjg1NTlmZDE2Y2U2OTcxMWE5MzVkOGMxIn0.eyJhdWQiOiIxIiwianRpIjoiZGFjNzE4MWNlZWRiYWM3NzYzYTZmMTNlMjZmNDFmNDI1ZmJlOGE5MDNlZWZjZmEwNDlkMTEzYzM2ODU1OWZkMTZjZTY5NzExYTkzNWQ4YzEiLCJpYXQiOjE3NTE5Njc1MjIsIm5iZiI6MTc1MTk2NzUyMiwiZXhwIjo0OTA3NjQxMTIxLCJzdWIiOiIzOTE2NSIsInNjb3BlcyI6WyIqIl19.WIspC7L75EVqfrc1-OVW2hE1lTXU2SOBTaZWfHjPcSp3KqN6pTshrek2u72BXyY-L1bMbWUuHFFnsw5xcz5z0iD_PLSa5lS-yAF0q5kgN64Lv_mHHYMPXkGkGOzc9McGNo5hYW-HoNVohNGXocrTqEJfT7M1y_NGHWWz71XCyvQnFo9BZJip7VeXiSCvtvYFRoFiOlMIkRaY8qqTssB3eHu6dOIF3GgvPeBd-Z8ev2SqiOSy0jwPEciMlWi0hHsy8HP0vCkJMJYgjlJjwpgAXjR8zxHYZt14E1q_kvh09jSuZ-W7l83SG3KzgYRppsCU41K3IAOjc40p-4o8UHIgIk2fVL2E_Sy4_pXwzdNp_AySEzPQxxTJmKllJ66WbJaz5M2RMkQIjgpVhFkYiV5q8TOwQ8_8Xy6QUcUDiq1dtZf1x2zUFwJvC0ICE9f2UdvBmWfMlbyk-MvSruDoCrux42_WSF9Ye-MlHvG5dZktBjqP30-fI1HedsCwNzgZxhx32PQXETn5aUAhqlNl91VPqnqfUGMRQ2-ik13vgF5H9KJaGjTJ_-rmhFPv17NFDKUx7PJv41_UVm5cgZjBTFln-mi9eIXRHl0WmRQQNCFYPnT58LcKVbijao2qVvh22TB-KKxsQSQO-mlw8ipUk44_U013wXk69g_Etsf4x4xuk8E',
    String? baseURL = 'https://dev-api.shae.ai',
    String? appToken =
        'egw9bnSf8TYwruUU0wlf0OAn689fgbEk5OKVFvhRnTu3vwSnheHuXD3N1iMi6RGzIcSAktKQGV1ndXJ4Nsp7FcUD2GndJ68dKoybchEF8HQ3rKoYmunZJIUe44hwryuP4Sr5Iecv3Hgi2zGmWryZCbHWpHg',
    String? version = 'v1',
  }) =>
      '${baseURL}/${version}';
  static Map<String, String> headers = {
    'Accept': 'application/json',
    'App': 'shae',
    'AppToken': '[appToken]',
    'Content-Type': 'application/x-www-form-urlencoded',
    'Authorization': 'Bearer [authToken]',
  };
  static GetDashboardInsightsCall getDashboardInsightsCall =
      GetDashboardInsightsCall();
}

class GetDashboardInsightsCall {
  Future<ApiCallResponse> call({
    String? category = 'food',
    String? authToken =
        'eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiIsImp0aSI6ImRhYzcxODFjZWVkYmFjNzc2M2E2ZjEzZTI2ZjQxZjQyNWZiZThhOTAzZWVmY2ZhMDQ5ZDExM2MzNjg1NTlmZDE2Y2U2OTcxMWE5MzVkOGMxIn0.eyJhdWQiOiIxIiwianRpIjoiZGFjNzE4MWNlZWRiYWM3NzYzYTZmMTNlMjZmNDFmNDI1ZmJlOGE5MDNlZWZjZmEwNDlkMTEzYzM2ODU1OWZkMTZjZTY5NzExYTkzNWQ4YzEiLCJpYXQiOjE3NTE5Njc1MjIsIm5iZiI6MTc1MTk2NzUyMiwiZXhwIjo0OTA3NjQxMTIxLCJzdWIiOiIzOTE2NSIsInNjb3BlcyI6WyIqIl19.WIspC7L75EVqfrc1-OVW2hE1lTXU2SOBTaZWfHjPcSp3KqN6pTshrek2u72BXyY-L1bMbWUuHFFnsw5xcz5z0iD_PLSa5lS-yAF0q5kgN64Lv_mHHYMPXkGkGOzc9McGNo5hYW-HoNVohNGXocrTqEJfT7M1y_NGHWWz71XCyvQnFo9BZJip7VeXiSCvtvYFRoFiOlMIkRaY8qqTssB3eHu6dOIF3GgvPeBd-Z8ev2SqiOSy0jwPEciMlWi0hHsy8HP0vCkJMJYgjlJjwpgAXjR8zxHYZt14E1q_kvh09jSuZ-W7l83SG3KzgYRppsCU41K3IAOjc40p-4o8UHIgIk2fVL2E_Sy4_pXwzdNp_AySEzPQxxTJmKllJ66WbJaz5M2RMkQIjgpVhFkYiV5q8TOwQ8_8Xy6QUcUDiq1dtZf1x2zUFwJvC0ICE9f2UdvBmWfMlbyk-MvSruDoCrux42_WSF9Ye-MlHvG5dZktBjqP30-fI1HedsCwNzgZxhx32PQXETn5aUAhqlNl91VPqnqfUGMRQ2-ik13vgF5H9KJaGjTJ_-rmhFPv17NFDKUx7PJv41_UVm5cgZjBTFln-mi9eIXRHl0WmRQQNCFYPnT58LcKVbijao2qVvh22TB-KKxsQSQO-mlw8ipUk44_U013wXk69g_Etsf4x4xuk8E',
    String? baseURL = 'https://dev-api.shae.ai',
    String? appToken =
        'egw9bnSf8TYwruUU0wlf0OAn689fgbEk5OKVFvhRnTu3vwSnheHuXD3N1iMi6RGzIcSAktKQGV1ndXJ4Nsp7FcUD2GndJ68dKoybchEF8HQ3rKoYmunZJIUe44hwryuP4Sr5Iecv3Hgi2zGmWryZCbHWpHg',
    String? version = 'v1',
  }) async {
    final baseUrl = DashboardGroup.getBaseUrl(
      authToken: authToken,
      baseURL: baseURL,
      appToken: appToken,
      version: version,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'Get Dashboard Insights',
      apiUrl: '${baseUrl}/foods/dashboard',
      callType: ApiCallType.GET,
      headers: {
        'Accept': 'application/json',
        'App': 'shae',
        'AppToken': '${appToken}',
        'Content-Type': 'application/x-www-form-urlencoded',
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List? list(dynamic response) => getJsonField(
        response,
        r'''$[:]''',
        true,
      ) as List?;
}

/// End Dashboard Group Code

/// Start Meal planner Group Code

class MealPlannerGroup {
  static String getBaseUrl({
    String? authToken =
        'eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiIsImp0aSI6ImRhYzcxODFjZWVkYmFjNzc2M2E2ZjEzZTI2ZjQxZjQyNWZiZThhOTAzZWVmY2ZhMDQ5ZDExM2MzNjg1NTlmZDE2Y2U2OTcxMWE5MzVkOGMxIn0.eyJhdWQiOiIxIiwianRpIjoiZGFjNzE4MWNlZWRiYWM3NzYzYTZmMTNlMjZmNDFmNDI1ZmJlOGE5MDNlZWZjZmEwNDlkMTEzYzM2ODU1OWZkMTZjZTY5NzExYTkzNWQ4YzEiLCJpYXQiOjE3NTE5Njc1MjIsIm5iZiI6MTc1MTk2NzUyMiwiZXhwIjo0OTA3NjQxMTIxLCJzdWIiOiIzOTE2NSIsInNjb3BlcyI6WyIqIl19.WIspC7L75EVqfrc1-OVW2hE1lTXU2SOBTaZWfHjPcSp3KqN6pTshrek2u72BXyY-L1bMbWUuHFFnsw5xcz5z0iD_PLSa5lS-yAF0q5kgN64Lv_mHHYMPXkGkGOzc9McGNo5hYW-HoNVohNGXocrTqEJfT7M1y_NGHWWz71XCyvQnFo9BZJip7VeXiSCvtvYFRoFiOlMIkRaY8qqTssB3eHu6dOIF3GgvPeBd-Z8ev2SqiOSy0jwPEciMlWi0hHsy8HP0vCkJMJYgjlJjwpgAXjR8zxHYZt14E1q_kvh09jSuZ-W7l83SG3KzgYRppsCU41K3IAOjc40p-4o8UHIgIk2fVL2E_Sy4_pXwzdNp_AySEzPQxxTJmKllJ66WbJaz5M2RMkQIjgpVhFkYiV5q8TOwQ8_8Xy6QUcUDiq1dtZf1x2zUFwJvC0ICE9f2UdvBmWfMlbyk-MvSruDoCrux42_WSF9Ye-MlHvG5dZktBjqP30-fI1HedsCwNzgZxhx32PQXETn5aUAhqlNl91VPqnqfUGMRQ2-ik13vgF5H9KJaGjTJ_-rmhFPv17NFDKUx7PJv41_UVm5cgZjBTFln-mi9eIXRHl0WmRQQNCFYPnT58LcKVbijao2qVvh22TB-KKxsQSQO-mlw8ipUk44_U013wXk69g_Etsf4x4xuk8E',
    String? baseURL = 'https://dev-api.shae.ai',
    String? appToken =
        'egw9bnSf8TYwruUU0wlf0OAn689fgbEk5OKVFvhRnTu3vwSnheHuXD3N1iMi6RGzIcSAktKQGV1ndXJ4Nsp7FcUD2GndJ68dKoybchEF8HQ3rKoYmunZJIUe44hwryuP4Sr5Iecv3Hgi2zGmWryZCbHWpHg',
    String? version = 'v1',
  }) =>
      '${baseURL}/${version}';
  static Map<String, String> headers = {
    'Accept': 'application/json',
    'App': 'shae',
    'AppToken': '[appToken]',
    'Authorization': 'Bearer [authToken]',
  };
  static GetSavedMealByIdentifierCall getSavedMealByIdentifierCall =
      GetSavedMealByIdentifierCall();
  static DeleteSavedMealCall deleteSavedMealCall = DeleteSavedMealCall();
  static DeleteSavedMealCopyCall deleteSavedMealCopyCall =
      DeleteSavedMealCopyCall();
  static DeleteMealPlanPerDateCall deleteMealPlanPerDateCall =
      DeleteMealPlanPerDateCall();
  static GetSavedMealsCall getSavedMealsCall = GetSavedMealsCall();
  static AssignRecipeToMealPerDateCall assignRecipeToMealPerDateCall =
      AssignRecipeToMealPerDateCall();
  static CreateSavedMealsCall createSavedMealsCall = CreateSavedMealsCall();
  static DeleteFoodsCall deleteFoodsCall = DeleteFoodsCall();
  static GetNewRecipeForAMealOnADayCall getNewRecipeForAMealOnADayCall =
      GetNewRecipeForAMealOnADayCall();
  static UpdateSavedMealCall updateSavedMealCall = UpdateSavedMealCall();
  static GetMealPlansDayViewCall getMealPlansDayViewCall =
      GetMealPlansDayViewCall();
  static GetMealPlansPerDateRangeCall getMealPlansPerDateRangeCall =
      GetMealPlansPerDateRangeCall();
  static GetMealPlansDayViewPerMealCall getMealPlansDayViewPerMealCall =
      GetMealPlansDayViewPerMealCall();
}

class GetSavedMealByIdentifierCall {
  Future<ApiCallResponse> call({
    int? userSavedMeal,
    String? authToken =
        'eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiIsImp0aSI6ImRhYzcxODFjZWVkYmFjNzc2M2E2ZjEzZTI2ZjQxZjQyNWZiZThhOTAzZWVmY2ZhMDQ5ZDExM2MzNjg1NTlmZDE2Y2U2OTcxMWE5MzVkOGMxIn0.eyJhdWQiOiIxIiwianRpIjoiZGFjNzE4MWNlZWRiYWM3NzYzYTZmMTNlMjZmNDFmNDI1ZmJlOGE5MDNlZWZjZmEwNDlkMTEzYzM2ODU1OWZkMTZjZTY5NzExYTkzNWQ4YzEiLCJpYXQiOjE3NTE5Njc1MjIsIm5iZiI6MTc1MTk2NzUyMiwiZXhwIjo0OTA3NjQxMTIxLCJzdWIiOiIzOTE2NSIsInNjb3BlcyI6WyIqIl19.WIspC7L75EVqfrc1-OVW2hE1lTXU2SOBTaZWfHjPcSp3KqN6pTshrek2u72BXyY-L1bMbWUuHFFnsw5xcz5z0iD_PLSa5lS-yAF0q5kgN64Lv_mHHYMPXkGkGOzc9McGNo5hYW-HoNVohNGXocrTqEJfT7M1y_NGHWWz71XCyvQnFo9BZJip7VeXiSCvtvYFRoFiOlMIkRaY8qqTssB3eHu6dOIF3GgvPeBd-Z8ev2SqiOSy0jwPEciMlWi0hHsy8HP0vCkJMJYgjlJjwpgAXjR8zxHYZt14E1q_kvh09jSuZ-W7l83SG3KzgYRppsCU41K3IAOjc40p-4o8UHIgIk2fVL2E_Sy4_pXwzdNp_AySEzPQxxTJmKllJ66WbJaz5M2RMkQIjgpVhFkYiV5q8TOwQ8_8Xy6QUcUDiq1dtZf1x2zUFwJvC0ICE9f2UdvBmWfMlbyk-MvSruDoCrux42_WSF9Ye-MlHvG5dZktBjqP30-fI1HedsCwNzgZxhx32PQXETn5aUAhqlNl91VPqnqfUGMRQ2-ik13vgF5H9KJaGjTJ_-rmhFPv17NFDKUx7PJv41_UVm5cgZjBTFln-mi9eIXRHl0WmRQQNCFYPnT58LcKVbijao2qVvh22TB-KKxsQSQO-mlw8ipUk44_U013wXk69g_Etsf4x4xuk8E',
    String? baseURL = 'https://dev-api.shae.ai',
    String? appToken =
        'egw9bnSf8TYwruUU0wlf0OAn689fgbEk5OKVFvhRnTu3vwSnheHuXD3N1iMi6RGzIcSAktKQGV1ndXJ4Nsp7FcUD2GndJ68dKoybchEF8HQ3rKoYmunZJIUe44hwryuP4Sr5Iecv3Hgi2zGmWryZCbHWpHg',
    String? version = 'v1',
  }) async {
    final baseUrl = MealPlannerGroup.getBaseUrl(
      authToken: authToken,
      baseURL: baseURL,
      appToken: appToken,
      version: version,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'Get Saved Meal By Identifier',
      apiUrl: '${baseUrl}/savedmeals/${userSavedMeal}',
      callType: ApiCallType.GET,
      headers: {
        'Accept': 'application/json',
        'App': 'shae',
        'AppToken': '${appToken}',
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'userSavedMeal': userSavedMeal,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class DeleteSavedMealCall {
  Future<ApiCallResponse> call({
    int? userSavedMeal,
    String? authToken =
        'eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiIsImp0aSI6ImRhYzcxODFjZWVkYmFjNzc2M2E2ZjEzZTI2ZjQxZjQyNWZiZThhOTAzZWVmY2ZhMDQ5ZDExM2MzNjg1NTlmZDE2Y2U2OTcxMWE5MzVkOGMxIn0.eyJhdWQiOiIxIiwianRpIjoiZGFjNzE4MWNlZWRiYWM3NzYzYTZmMTNlMjZmNDFmNDI1ZmJlOGE5MDNlZWZjZmEwNDlkMTEzYzM2ODU1OWZkMTZjZTY5NzExYTkzNWQ4YzEiLCJpYXQiOjE3NTE5Njc1MjIsIm5iZiI6MTc1MTk2NzUyMiwiZXhwIjo0OTA3NjQxMTIxLCJzdWIiOiIzOTE2NSIsInNjb3BlcyI6WyIqIl19.WIspC7L75EVqfrc1-OVW2hE1lTXU2SOBTaZWfHjPcSp3KqN6pTshrek2u72BXyY-L1bMbWUuHFFnsw5xcz5z0iD_PLSa5lS-yAF0q5kgN64Lv_mHHYMPXkGkGOzc9McGNo5hYW-HoNVohNGXocrTqEJfT7M1y_NGHWWz71XCyvQnFo9BZJip7VeXiSCvtvYFRoFiOlMIkRaY8qqTssB3eHu6dOIF3GgvPeBd-Z8ev2SqiOSy0jwPEciMlWi0hHsy8HP0vCkJMJYgjlJjwpgAXjR8zxHYZt14E1q_kvh09jSuZ-W7l83SG3KzgYRppsCU41K3IAOjc40p-4o8UHIgIk2fVL2E_Sy4_pXwzdNp_AySEzPQxxTJmKllJ66WbJaz5M2RMkQIjgpVhFkYiV5q8TOwQ8_8Xy6QUcUDiq1dtZf1x2zUFwJvC0ICE9f2UdvBmWfMlbyk-MvSruDoCrux42_WSF9Ye-MlHvG5dZktBjqP30-fI1HedsCwNzgZxhx32PQXETn5aUAhqlNl91VPqnqfUGMRQ2-ik13vgF5H9KJaGjTJ_-rmhFPv17NFDKUx7PJv41_UVm5cgZjBTFln-mi9eIXRHl0WmRQQNCFYPnT58LcKVbijao2qVvh22TB-KKxsQSQO-mlw8ipUk44_U013wXk69g_Etsf4x4xuk8E',
    String? baseURL = 'https://dev-api.shae.ai',
    String? appToken =
        'egw9bnSf8TYwruUU0wlf0OAn689fgbEk5OKVFvhRnTu3vwSnheHuXD3N1iMi6RGzIcSAktKQGV1ndXJ4Nsp7FcUD2GndJ68dKoybchEF8HQ3rKoYmunZJIUe44hwryuP4Sr5Iecv3Hgi2zGmWryZCbHWpHg',
    String? version = 'v1',
  }) async {
    final baseUrl = MealPlannerGroup.getBaseUrl(
      authToken: authToken,
      baseURL: baseURL,
      appToken: appToken,
      version: version,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'Delete Saved Meal',
      apiUrl: '${baseUrl}/savedmeals/${userSavedMeal}',
      callType: ApiCallType.DELETE,
      headers: {
        'Accept': 'application/json',
        'App': 'shae',
        'AppToken': '${appToken}',
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'foods[]': "100",
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class DeleteSavedMealCopyCall {
  Future<ApiCallResponse> call({
    int? userSavedMeal,
    String? authToken =
        'eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiIsImp0aSI6ImRhYzcxODFjZWVkYmFjNzc2M2E2ZjEzZTI2ZjQxZjQyNWZiZThhOTAzZWVmY2ZhMDQ5ZDExM2MzNjg1NTlmZDE2Y2U2OTcxMWE5MzVkOGMxIn0.eyJhdWQiOiIxIiwianRpIjoiZGFjNzE4MWNlZWRiYWM3NzYzYTZmMTNlMjZmNDFmNDI1ZmJlOGE5MDNlZWZjZmEwNDlkMTEzYzM2ODU1OWZkMTZjZTY5NzExYTkzNWQ4YzEiLCJpYXQiOjE3NTE5Njc1MjIsIm5iZiI6MTc1MTk2NzUyMiwiZXhwIjo0OTA3NjQxMTIxLCJzdWIiOiIzOTE2NSIsInNjb3BlcyI6WyIqIl19.WIspC7L75EVqfrc1-OVW2hE1lTXU2SOBTaZWfHjPcSp3KqN6pTshrek2u72BXyY-L1bMbWUuHFFnsw5xcz5z0iD_PLSa5lS-yAF0q5kgN64Lv_mHHYMPXkGkGOzc9McGNo5hYW-HoNVohNGXocrTqEJfT7M1y_NGHWWz71XCyvQnFo9BZJip7VeXiSCvtvYFRoFiOlMIkRaY8qqTssB3eHu6dOIF3GgvPeBd-Z8ev2SqiOSy0jwPEciMlWi0hHsy8HP0vCkJMJYgjlJjwpgAXjR8zxHYZt14E1q_kvh09jSuZ-W7l83SG3KzgYRppsCU41K3IAOjc40p-4o8UHIgIk2fVL2E_Sy4_pXwzdNp_AySEzPQxxTJmKllJ66WbJaz5M2RMkQIjgpVhFkYiV5q8TOwQ8_8Xy6QUcUDiq1dtZf1x2zUFwJvC0ICE9f2UdvBmWfMlbyk-MvSruDoCrux42_WSF9Ye-MlHvG5dZktBjqP30-fI1HedsCwNzgZxhx32PQXETn5aUAhqlNl91VPqnqfUGMRQ2-ik13vgF5H9KJaGjTJ_-rmhFPv17NFDKUx7PJv41_UVm5cgZjBTFln-mi9eIXRHl0WmRQQNCFYPnT58LcKVbijao2qVvh22TB-KKxsQSQO-mlw8ipUk44_U013wXk69g_Etsf4x4xuk8E',
    String? baseURL = 'https://dev-api.shae.ai',
    String? appToken =
        'egw9bnSf8TYwruUU0wlf0OAn689fgbEk5OKVFvhRnTu3vwSnheHuXD3N1iMi6RGzIcSAktKQGV1ndXJ4Nsp7FcUD2GndJ68dKoybchEF8HQ3rKoYmunZJIUe44hwryuP4Sr5Iecv3Hgi2zGmWryZCbHWpHg',
    String? version = 'v1',
  }) async {
    final baseUrl = MealPlannerGroup.getBaseUrl(
      authToken: authToken,
      baseURL: baseURL,
      appToken: appToken,
      version: version,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'delete saved meal Copy',
      apiUrl: '${baseUrl}/savedmeals/${userSavedMeal}/foods',
      callType: ApiCallType.DELETE,
      headers: {
        'Accept': 'application/json',
        'App': 'shae',
        'AppToken': '${appToken}',
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'foods[]': "190",
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class DeleteMealPlanPerDateCall {
  Future<ApiCallResponse> call({
    String? date = '',
    String? mealType = '',
    String? authToken =
        'eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiIsImp0aSI6ImRhYzcxODFjZWVkYmFjNzc2M2E2ZjEzZTI2ZjQxZjQyNWZiZThhOTAzZWVmY2ZhMDQ5ZDExM2MzNjg1NTlmZDE2Y2U2OTcxMWE5MzVkOGMxIn0.eyJhdWQiOiIxIiwianRpIjoiZGFjNzE4MWNlZWRiYWM3NzYzYTZmMTNlMjZmNDFmNDI1ZmJlOGE5MDNlZWZjZmEwNDlkMTEzYzM2ODU1OWZkMTZjZTY5NzExYTkzNWQ4YzEiLCJpYXQiOjE3NTE5Njc1MjIsIm5iZiI6MTc1MTk2NzUyMiwiZXhwIjo0OTA3NjQxMTIxLCJzdWIiOiIzOTE2NSIsInNjb3BlcyI6WyIqIl19.WIspC7L75EVqfrc1-OVW2hE1lTXU2SOBTaZWfHjPcSp3KqN6pTshrek2u72BXyY-L1bMbWUuHFFnsw5xcz5z0iD_PLSa5lS-yAF0q5kgN64Lv_mHHYMPXkGkGOzc9McGNo5hYW-HoNVohNGXocrTqEJfT7M1y_NGHWWz71XCyvQnFo9BZJip7VeXiSCvtvYFRoFiOlMIkRaY8qqTssB3eHu6dOIF3GgvPeBd-Z8ev2SqiOSy0jwPEciMlWi0hHsy8HP0vCkJMJYgjlJjwpgAXjR8zxHYZt14E1q_kvh09jSuZ-W7l83SG3KzgYRppsCU41K3IAOjc40p-4o8UHIgIk2fVL2E_Sy4_pXwzdNp_AySEzPQxxTJmKllJ66WbJaz5M2RMkQIjgpVhFkYiV5q8TOwQ8_8Xy6QUcUDiq1dtZf1x2zUFwJvC0ICE9f2UdvBmWfMlbyk-MvSruDoCrux42_WSF9Ye-MlHvG5dZktBjqP30-fI1HedsCwNzgZxhx32PQXETn5aUAhqlNl91VPqnqfUGMRQ2-ik13vgF5H9KJaGjTJ_-rmhFPv17NFDKUx7PJv41_UVm5cgZjBTFln-mi9eIXRHl0WmRQQNCFYPnT58LcKVbijao2qVvh22TB-KKxsQSQO-mlw8ipUk44_U013wXk69g_Etsf4x4xuk8E',
    String? baseURL = 'https://dev-api.shae.ai',
    String? appToken =
        'egw9bnSf8TYwruUU0wlf0OAn689fgbEk5OKVFvhRnTu3vwSnheHuXD3N1iMi6RGzIcSAktKQGV1ndXJ4Nsp7FcUD2GndJ68dKoybchEF8HQ3rKoYmunZJIUe44hwryuP4Sr5Iecv3Hgi2zGmWryZCbHWpHg',
    String? version = 'v1',
  }) async {
    final baseUrl = MealPlannerGroup.getBaseUrl(
      authToken: authToken,
      baseURL: baseURL,
      appToken: appToken,
      version: version,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'Delete Meal Plan Per Date',
      apiUrl: '${baseUrl}/mealplan/${date}/${mealType}',
      callType: ApiCallType.DELETE,
      headers: {
        'Accept': 'application/json',
        'App': 'shae',
        'AppToken': '${appToken}',
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class GetSavedMealsCall {
  Future<ApiCallResponse> call({
    String? authToken =
        'eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiIsImp0aSI6ImRhYzcxODFjZWVkYmFjNzc2M2E2ZjEzZTI2ZjQxZjQyNWZiZThhOTAzZWVmY2ZhMDQ5ZDExM2MzNjg1NTlmZDE2Y2U2OTcxMWE5MzVkOGMxIn0.eyJhdWQiOiIxIiwianRpIjoiZGFjNzE4MWNlZWRiYWM3NzYzYTZmMTNlMjZmNDFmNDI1ZmJlOGE5MDNlZWZjZmEwNDlkMTEzYzM2ODU1OWZkMTZjZTY5NzExYTkzNWQ4YzEiLCJpYXQiOjE3NTE5Njc1MjIsIm5iZiI6MTc1MTk2NzUyMiwiZXhwIjo0OTA3NjQxMTIxLCJzdWIiOiIzOTE2NSIsInNjb3BlcyI6WyIqIl19.WIspC7L75EVqfrc1-OVW2hE1lTXU2SOBTaZWfHjPcSp3KqN6pTshrek2u72BXyY-L1bMbWUuHFFnsw5xcz5z0iD_PLSa5lS-yAF0q5kgN64Lv_mHHYMPXkGkGOzc9McGNo5hYW-HoNVohNGXocrTqEJfT7M1y_NGHWWz71XCyvQnFo9BZJip7VeXiSCvtvYFRoFiOlMIkRaY8qqTssB3eHu6dOIF3GgvPeBd-Z8ev2SqiOSy0jwPEciMlWi0hHsy8HP0vCkJMJYgjlJjwpgAXjR8zxHYZt14E1q_kvh09jSuZ-W7l83SG3KzgYRppsCU41K3IAOjc40p-4o8UHIgIk2fVL2E_Sy4_pXwzdNp_AySEzPQxxTJmKllJ66WbJaz5M2RMkQIjgpVhFkYiV5q8TOwQ8_8Xy6QUcUDiq1dtZf1x2zUFwJvC0ICE9f2UdvBmWfMlbyk-MvSruDoCrux42_WSF9Ye-MlHvG5dZktBjqP30-fI1HedsCwNzgZxhx32PQXETn5aUAhqlNl91VPqnqfUGMRQ2-ik13vgF5H9KJaGjTJ_-rmhFPv17NFDKUx7PJv41_UVm5cgZjBTFln-mi9eIXRHl0WmRQQNCFYPnT58LcKVbijao2qVvh22TB-KKxsQSQO-mlw8ipUk44_U013wXk69g_Etsf4x4xuk8E',
    String? baseURL = 'https://dev-api.shae.ai',
    String? appToken =
        'egw9bnSf8TYwruUU0wlf0OAn689fgbEk5OKVFvhRnTu3vwSnheHuXD3N1iMi6RGzIcSAktKQGV1ndXJ4Nsp7FcUD2GndJ68dKoybchEF8HQ3rKoYmunZJIUe44hwryuP4Sr5Iecv3Hgi2zGmWryZCbHWpHg',
    String? version = 'v1',
  }) async {
    final baseUrl = MealPlannerGroup.getBaseUrl(
      authToken: authToken,
      baseURL: baseURL,
      appToken: appToken,
      version: version,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'Get Saved Meals',
      apiUrl: '${baseUrl}/savedmeals',
      callType: ApiCallType.GET,
      headers: {
        'Accept': 'application/json',
        'App': 'shae',
        'AppToken': '${appToken}',
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List<SavedMealStruct>? savedMeals(dynamic response) => (getJsonField(
        response,
        r'''$.data''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => SavedMealStruct.maybeFromMap(x))
          .withoutNulls
          .toList();
  int? currentPage(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.meta.current_page''',
      ));
  int? totalPages(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.meta.last_page''',
      ));
}

class AssignRecipeToMealPerDateCall {
  Future<ApiCallResponse> call({
    String? date = '',
    String? mealType = '',
    int? recipeId,
    String? authToken =
        'eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiIsImp0aSI6ImRhYzcxODFjZWVkYmFjNzc2M2E2ZjEzZTI2ZjQxZjQyNWZiZThhOTAzZWVmY2ZhMDQ5ZDExM2MzNjg1NTlmZDE2Y2U2OTcxMWE5MzVkOGMxIn0.eyJhdWQiOiIxIiwianRpIjoiZGFjNzE4MWNlZWRiYWM3NzYzYTZmMTNlMjZmNDFmNDI1ZmJlOGE5MDNlZWZjZmEwNDlkMTEzYzM2ODU1OWZkMTZjZTY5NzExYTkzNWQ4YzEiLCJpYXQiOjE3NTE5Njc1MjIsIm5iZiI6MTc1MTk2NzUyMiwiZXhwIjo0OTA3NjQxMTIxLCJzdWIiOiIzOTE2NSIsInNjb3BlcyI6WyIqIl19.WIspC7L75EVqfrc1-OVW2hE1lTXU2SOBTaZWfHjPcSp3KqN6pTshrek2u72BXyY-L1bMbWUuHFFnsw5xcz5z0iD_PLSa5lS-yAF0q5kgN64Lv_mHHYMPXkGkGOzc9McGNo5hYW-HoNVohNGXocrTqEJfT7M1y_NGHWWz71XCyvQnFo9BZJip7VeXiSCvtvYFRoFiOlMIkRaY8qqTssB3eHu6dOIF3GgvPeBd-Z8ev2SqiOSy0jwPEciMlWi0hHsy8HP0vCkJMJYgjlJjwpgAXjR8zxHYZt14E1q_kvh09jSuZ-W7l83SG3KzgYRppsCU41K3IAOjc40p-4o8UHIgIk2fVL2E_Sy4_pXwzdNp_AySEzPQxxTJmKllJ66WbJaz5M2RMkQIjgpVhFkYiV5q8TOwQ8_8Xy6QUcUDiq1dtZf1x2zUFwJvC0ICE9f2UdvBmWfMlbyk-MvSruDoCrux42_WSF9Ye-MlHvG5dZktBjqP30-fI1HedsCwNzgZxhx32PQXETn5aUAhqlNl91VPqnqfUGMRQ2-ik13vgF5H9KJaGjTJ_-rmhFPv17NFDKUx7PJv41_UVm5cgZjBTFln-mi9eIXRHl0WmRQQNCFYPnT58LcKVbijao2qVvh22TB-KKxsQSQO-mlw8ipUk44_U013wXk69g_Etsf4x4xuk8E',
    String? baseURL = 'https://dev-api.shae.ai',
    String? appToken =
        'egw9bnSf8TYwruUU0wlf0OAn689fgbEk5OKVFvhRnTu3vwSnheHuXD3N1iMi6RGzIcSAktKQGV1ndXJ4Nsp7FcUD2GndJ68dKoybchEF8HQ3rKoYmunZJIUe44hwryuP4Sr5Iecv3Hgi2zGmWryZCbHWpHg',
    String? version = 'v1',
  }) async {
    final baseUrl = MealPlannerGroup.getBaseUrl(
      authToken: authToken,
      baseURL: baseURL,
      appToken: appToken,
      version: version,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'Assign Recipe To Meal Per Date',
      apiUrl: '${baseUrl}/mealplan/${date}/${mealType}/recipe',
      callType: ApiCallType.PUT,
      headers: {
        'Accept': 'application/json',
        'App': 'shae',
        'AppToken': '${appToken}',
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'recipeId': recipeId,
      },
      bodyType: BodyType.X_WWW_FORM_URL_ENCODED,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class CreateSavedMealsCall {
  Future<ApiCallResponse> call({
    String? name = '',
    double? carbs,
    double? protein,
    double? fat,
    dynamic foodsJson,
    String? authToken =
        'eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiIsImp0aSI6ImRhYzcxODFjZWVkYmFjNzc2M2E2ZjEzZTI2ZjQxZjQyNWZiZThhOTAzZWVmY2ZhMDQ5ZDExM2MzNjg1NTlmZDE2Y2U2OTcxMWE5MzVkOGMxIn0.eyJhdWQiOiIxIiwianRpIjoiZGFjNzE4MWNlZWRiYWM3NzYzYTZmMTNlMjZmNDFmNDI1ZmJlOGE5MDNlZWZjZmEwNDlkMTEzYzM2ODU1OWZkMTZjZTY5NzExYTkzNWQ4YzEiLCJpYXQiOjE3NTE5Njc1MjIsIm5iZiI6MTc1MTk2NzUyMiwiZXhwIjo0OTA3NjQxMTIxLCJzdWIiOiIzOTE2NSIsInNjb3BlcyI6WyIqIl19.WIspC7L75EVqfrc1-OVW2hE1lTXU2SOBTaZWfHjPcSp3KqN6pTshrek2u72BXyY-L1bMbWUuHFFnsw5xcz5z0iD_PLSa5lS-yAF0q5kgN64Lv_mHHYMPXkGkGOzc9McGNo5hYW-HoNVohNGXocrTqEJfT7M1y_NGHWWz71XCyvQnFo9BZJip7VeXiSCvtvYFRoFiOlMIkRaY8qqTssB3eHu6dOIF3GgvPeBd-Z8ev2SqiOSy0jwPEciMlWi0hHsy8HP0vCkJMJYgjlJjwpgAXjR8zxHYZt14E1q_kvh09jSuZ-W7l83SG3KzgYRppsCU41K3IAOjc40p-4o8UHIgIk2fVL2E_Sy4_pXwzdNp_AySEzPQxxTJmKllJ66WbJaz5M2RMkQIjgpVhFkYiV5q8TOwQ8_8Xy6QUcUDiq1dtZf1x2zUFwJvC0ICE9f2UdvBmWfMlbyk-MvSruDoCrux42_WSF9Ye-MlHvG5dZktBjqP30-fI1HedsCwNzgZxhx32PQXETn5aUAhqlNl91VPqnqfUGMRQ2-ik13vgF5H9KJaGjTJ_-rmhFPv17NFDKUx7PJv41_UVm5cgZjBTFln-mi9eIXRHl0WmRQQNCFYPnT58LcKVbijao2qVvh22TB-KKxsQSQO-mlw8ipUk44_U013wXk69g_Etsf4x4xuk8E',
    String? baseURL = 'https://dev-api.shae.ai',
    String? appToken =
        'egw9bnSf8TYwruUU0wlf0OAn689fgbEk5OKVFvhRnTu3vwSnheHuXD3N1iMi6RGzIcSAktKQGV1ndXJ4Nsp7FcUD2GndJ68dKoybchEF8HQ3rKoYmunZJIUe44hwryuP4Sr5Iecv3Hgi2zGmWryZCbHWpHg',
    String? version = 'v1',
  }) async {
    final baseUrl = MealPlannerGroup.getBaseUrl(
      authToken: authToken,
      baseURL: baseURL,
      appToken: appToken,
      version: version,
    );

    final foods = _serializeJson(foodsJson);
    final ffApiRequestBody = '''
{
  "name": "${escapeStringForJson(name)}",
  "carbs": ${carbs},
  "fat": ${fat},
  "protein": ${protein},
  "foods": ${foods}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Create Saved Meals',
      apiUrl: '${baseUrl}/savedmeals',
      callType: ApiCallType.POST,
      headers: {
        'Accept': 'application/json',
        'App': 'shae',
        'AppToken': '${appToken}',
        'Authorization': 'Bearer ${authToken}',
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class DeleteFoodsCall {
  Future<ApiCallResponse> call({
    int? userSavedMeal,
    String? authToken =
        'eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiIsImp0aSI6ImRhYzcxODFjZWVkYmFjNzc2M2E2ZjEzZTI2ZjQxZjQyNWZiZThhOTAzZWVmY2ZhMDQ5ZDExM2MzNjg1NTlmZDE2Y2U2OTcxMWE5MzVkOGMxIn0.eyJhdWQiOiIxIiwianRpIjoiZGFjNzE4MWNlZWRiYWM3NzYzYTZmMTNlMjZmNDFmNDI1ZmJlOGE5MDNlZWZjZmEwNDlkMTEzYzM2ODU1OWZkMTZjZTY5NzExYTkzNWQ4YzEiLCJpYXQiOjE3NTE5Njc1MjIsIm5iZiI6MTc1MTk2NzUyMiwiZXhwIjo0OTA3NjQxMTIxLCJzdWIiOiIzOTE2NSIsInNjb3BlcyI6WyIqIl19.WIspC7L75EVqfrc1-OVW2hE1lTXU2SOBTaZWfHjPcSp3KqN6pTshrek2u72BXyY-L1bMbWUuHFFnsw5xcz5z0iD_PLSa5lS-yAF0q5kgN64Lv_mHHYMPXkGkGOzc9McGNo5hYW-HoNVohNGXocrTqEJfT7M1y_NGHWWz71XCyvQnFo9BZJip7VeXiSCvtvYFRoFiOlMIkRaY8qqTssB3eHu6dOIF3GgvPeBd-Z8ev2SqiOSy0jwPEciMlWi0hHsy8HP0vCkJMJYgjlJjwpgAXjR8zxHYZt14E1q_kvh09jSuZ-W7l83SG3KzgYRppsCU41K3IAOjc40p-4o8UHIgIk2fVL2E_Sy4_pXwzdNp_AySEzPQxxTJmKllJ66WbJaz5M2RMkQIjgpVhFkYiV5q8TOwQ8_8Xy6QUcUDiq1dtZf1x2zUFwJvC0ICE9f2UdvBmWfMlbyk-MvSruDoCrux42_WSF9Ye-MlHvG5dZktBjqP30-fI1HedsCwNzgZxhx32PQXETn5aUAhqlNl91VPqnqfUGMRQ2-ik13vgF5H9KJaGjTJ_-rmhFPv17NFDKUx7PJv41_UVm5cgZjBTFln-mi9eIXRHl0WmRQQNCFYPnT58LcKVbijao2qVvh22TB-KKxsQSQO-mlw8ipUk44_U013wXk69g_Etsf4x4xuk8E',
    String? baseURL = 'https://dev-api.shae.ai',
    String? appToken =
        'egw9bnSf8TYwruUU0wlf0OAn689fgbEk5OKVFvhRnTu3vwSnheHuXD3N1iMi6RGzIcSAktKQGV1ndXJ4Nsp7FcUD2GndJ68dKoybchEF8HQ3rKoYmunZJIUe44hwryuP4Sr5Iecv3Hgi2zGmWryZCbHWpHg',
    String? version = 'v1',
  }) async {
    final baseUrl = MealPlannerGroup.getBaseUrl(
      authToken: authToken,
      baseURL: baseURL,
      appToken: appToken,
      version: version,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'Delete Foods',
      apiUrl: '${baseUrl}/savedmeals/${userSavedMeal}/foods',
      callType: ApiCallType.DELETE,
      headers: {
        'Accept': 'application/json',
        'App': 'shae',
        'AppToken': '${appToken}',
        'Authorization': 'Bearer ${authToken}',
        'Content-Type': 'application/x-www-form-urlencoded',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class GetNewRecipeForAMealOnADayCall {
  Future<ApiCallResponse> call({
    String? date = '',
    String? mealType = '',
    String? authToken =
        'eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiIsImp0aSI6ImRhYzcxODFjZWVkYmFjNzc2M2E2ZjEzZTI2ZjQxZjQyNWZiZThhOTAzZWVmY2ZhMDQ5ZDExM2MzNjg1NTlmZDE2Y2U2OTcxMWE5MzVkOGMxIn0.eyJhdWQiOiIxIiwianRpIjoiZGFjNzE4MWNlZWRiYWM3NzYzYTZmMTNlMjZmNDFmNDI1ZmJlOGE5MDNlZWZjZmEwNDlkMTEzYzM2ODU1OWZkMTZjZTY5NzExYTkzNWQ4YzEiLCJpYXQiOjE3NTE5Njc1MjIsIm5iZiI6MTc1MTk2NzUyMiwiZXhwIjo0OTA3NjQxMTIxLCJzdWIiOiIzOTE2NSIsInNjb3BlcyI6WyIqIl19.WIspC7L75EVqfrc1-OVW2hE1lTXU2SOBTaZWfHjPcSp3KqN6pTshrek2u72BXyY-L1bMbWUuHFFnsw5xcz5z0iD_PLSa5lS-yAF0q5kgN64Lv_mHHYMPXkGkGOzc9McGNo5hYW-HoNVohNGXocrTqEJfT7M1y_NGHWWz71XCyvQnFo9BZJip7VeXiSCvtvYFRoFiOlMIkRaY8qqTssB3eHu6dOIF3GgvPeBd-Z8ev2SqiOSy0jwPEciMlWi0hHsy8HP0vCkJMJYgjlJjwpgAXjR8zxHYZt14E1q_kvh09jSuZ-W7l83SG3KzgYRppsCU41K3IAOjc40p-4o8UHIgIk2fVL2E_Sy4_pXwzdNp_AySEzPQxxTJmKllJ66WbJaz5M2RMkQIjgpVhFkYiV5q8TOwQ8_8Xy6QUcUDiq1dtZf1x2zUFwJvC0ICE9f2UdvBmWfMlbyk-MvSruDoCrux42_WSF9Ye-MlHvG5dZktBjqP30-fI1HedsCwNzgZxhx32PQXETn5aUAhqlNl91VPqnqfUGMRQ2-ik13vgF5H9KJaGjTJ_-rmhFPv17NFDKUx7PJv41_UVm5cgZjBTFln-mi9eIXRHl0WmRQQNCFYPnT58LcKVbijao2qVvh22TB-KKxsQSQO-mlw8ipUk44_U013wXk69g_Etsf4x4xuk8E',
    String? baseURL = 'https://dev-api.shae.ai',
    String? appToken =
        'egw9bnSf8TYwruUU0wlf0OAn689fgbEk5OKVFvhRnTu3vwSnheHuXD3N1iMi6RGzIcSAktKQGV1ndXJ4Nsp7FcUD2GndJ68dKoybchEF8HQ3rKoYmunZJIUe44hwryuP4Sr5Iecv3Hgi2zGmWryZCbHWpHg',
    String? version = 'v1',
  }) async {
    final baseUrl = MealPlannerGroup.getBaseUrl(
      authToken: authToken,
      baseURL: baseURL,
      appToken: appToken,
      version: version,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'get new recipe for a meal on a day',
      apiUrl: '${baseUrl}/mealplan/${date}/${mealType}',
      callType: ApiCallType.GET,
      headers: {
        'Accept': 'application/json',
        'App': 'shae',
        'AppToken': '${appToken}',
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'response_mode': "flutterflow",
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class UpdateSavedMealCall {
  Future<ApiCallResponse> call({
    String? name = '',
    double? carbs,
    double? protein,
    double? fat,
    dynamic foodsJson,
    int? userSavedMeal,
    String? authToken =
        'eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiIsImp0aSI6ImRhYzcxODFjZWVkYmFjNzc2M2E2ZjEzZTI2ZjQxZjQyNWZiZThhOTAzZWVmY2ZhMDQ5ZDExM2MzNjg1NTlmZDE2Y2U2OTcxMWE5MzVkOGMxIn0.eyJhdWQiOiIxIiwianRpIjoiZGFjNzE4MWNlZWRiYWM3NzYzYTZmMTNlMjZmNDFmNDI1ZmJlOGE5MDNlZWZjZmEwNDlkMTEzYzM2ODU1OWZkMTZjZTY5NzExYTkzNWQ4YzEiLCJpYXQiOjE3NTE5Njc1MjIsIm5iZiI6MTc1MTk2NzUyMiwiZXhwIjo0OTA3NjQxMTIxLCJzdWIiOiIzOTE2NSIsInNjb3BlcyI6WyIqIl19.WIspC7L75EVqfrc1-OVW2hE1lTXU2SOBTaZWfHjPcSp3KqN6pTshrek2u72BXyY-L1bMbWUuHFFnsw5xcz5z0iD_PLSa5lS-yAF0q5kgN64Lv_mHHYMPXkGkGOzc9McGNo5hYW-HoNVohNGXocrTqEJfT7M1y_NGHWWz71XCyvQnFo9BZJip7VeXiSCvtvYFRoFiOlMIkRaY8qqTssB3eHu6dOIF3GgvPeBd-Z8ev2SqiOSy0jwPEciMlWi0hHsy8HP0vCkJMJYgjlJjwpgAXjR8zxHYZt14E1q_kvh09jSuZ-W7l83SG3KzgYRppsCU41K3IAOjc40p-4o8UHIgIk2fVL2E_Sy4_pXwzdNp_AySEzPQxxTJmKllJ66WbJaz5M2RMkQIjgpVhFkYiV5q8TOwQ8_8Xy6QUcUDiq1dtZf1x2zUFwJvC0ICE9f2UdvBmWfMlbyk-MvSruDoCrux42_WSF9Ye-MlHvG5dZktBjqP30-fI1HedsCwNzgZxhx32PQXETn5aUAhqlNl91VPqnqfUGMRQ2-ik13vgF5H9KJaGjTJ_-rmhFPv17NFDKUx7PJv41_UVm5cgZjBTFln-mi9eIXRHl0WmRQQNCFYPnT58LcKVbijao2qVvh22TB-KKxsQSQO-mlw8ipUk44_U013wXk69g_Etsf4x4xuk8E',
    String? baseURL = 'https://dev-api.shae.ai',
    String? appToken =
        'egw9bnSf8TYwruUU0wlf0OAn689fgbEk5OKVFvhRnTu3vwSnheHuXD3N1iMi6RGzIcSAktKQGV1ndXJ4Nsp7FcUD2GndJ68dKoybchEF8HQ3rKoYmunZJIUe44hwryuP4Sr5Iecv3Hgi2zGmWryZCbHWpHg',
    String? version = 'v1',
  }) async {
    final baseUrl = MealPlannerGroup.getBaseUrl(
      authToken: authToken,
      baseURL: baseURL,
      appToken: appToken,
      version: version,
    );

    final foods = _serializeJson(foodsJson);
    final ffApiRequestBody = '''
{
  "name": "${escapeStringForJson(name)}",
  "carbs": ${carbs},
  "fat": ${fat},
  "protein": ${protein},
  "foods": ${foods}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Update Saved Meal',
      apiUrl: '${baseUrl}/savedmeals/${userSavedMeal}',
      callType: ApiCallType.PUT,
      headers: {
        'Accept': 'application/json',
        'App': 'shae',
        'AppToken': '${appToken}',
        'Authorization': 'Bearer ${authToken}',
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class GetMealPlansDayViewCall {
  Future<ApiCallResponse> call({
    String? date = '',
    String? authToken =
        'eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiIsImp0aSI6ImRhYzcxODFjZWVkYmFjNzc2M2E2ZjEzZTI2ZjQxZjQyNWZiZThhOTAzZWVmY2ZhMDQ5ZDExM2MzNjg1NTlmZDE2Y2U2OTcxMWE5MzVkOGMxIn0.eyJhdWQiOiIxIiwianRpIjoiZGFjNzE4MWNlZWRiYWM3NzYzYTZmMTNlMjZmNDFmNDI1ZmJlOGE5MDNlZWZjZmEwNDlkMTEzYzM2ODU1OWZkMTZjZTY5NzExYTkzNWQ4YzEiLCJpYXQiOjE3NTE5Njc1MjIsIm5iZiI6MTc1MTk2NzUyMiwiZXhwIjo0OTA3NjQxMTIxLCJzdWIiOiIzOTE2NSIsInNjb3BlcyI6WyIqIl19.WIspC7L75EVqfrc1-OVW2hE1lTXU2SOBTaZWfHjPcSp3KqN6pTshrek2u72BXyY-L1bMbWUuHFFnsw5xcz5z0iD_PLSa5lS-yAF0q5kgN64Lv_mHHYMPXkGkGOzc9McGNo5hYW-HoNVohNGXocrTqEJfT7M1y_NGHWWz71XCyvQnFo9BZJip7VeXiSCvtvYFRoFiOlMIkRaY8qqTssB3eHu6dOIF3GgvPeBd-Z8ev2SqiOSy0jwPEciMlWi0hHsy8HP0vCkJMJYgjlJjwpgAXjR8zxHYZt14E1q_kvh09jSuZ-W7l83SG3KzgYRppsCU41K3IAOjc40p-4o8UHIgIk2fVL2E_Sy4_pXwzdNp_AySEzPQxxTJmKllJ66WbJaz5M2RMkQIjgpVhFkYiV5q8TOwQ8_8Xy6QUcUDiq1dtZf1x2zUFwJvC0ICE9f2UdvBmWfMlbyk-MvSruDoCrux42_WSF9Ye-MlHvG5dZktBjqP30-fI1HedsCwNzgZxhx32PQXETn5aUAhqlNl91VPqnqfUGMRQ2-ik13vgF5H9KJaGjTJ_-rmhFPv17NFDKUx7PJv41_UVm5cgZjBTFln-mi9eIXRHl0WmRQQNCFYPnT58LcKVbijao2qVvh22TB-KKxsQSQO-mlw8ipUk44_U013wXk69g_Etsf4x4xuk8E',
    String? baseURL = 'https://dev-api.shae.ai',
    String? appToken =
        'egw9bnSf8TYwruUU0wlf0OAn689fgbEk5OKVFvhRnTu3vwSnheHuXD3N1iMi6RGzIcSAktKQGV1ndXJ4Nsp7FcUD2GndJ68dKoybchEF8HQ3rKoYmunZJIUe44hwryuP4Sr5Iecv3Hgi2zGmWryZCbHWpHg',
    String? version = 'v1',
  }) async {
    final baseUrl = MealPlannerGroup.getBaseUrl(
      authToken: authToken,
      baseURL: baseURL,
      appToken: appToken,
      version: version,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'Get Meal Plans Day View',
      apiUrl: '${baseUrl}/mealplan/${date}',
      callType: ApiCallType.GET,
      headers: {
        'Accept': 'application/json',
        'App': 'shae',
        'AppToken': '${appToken}',
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'response_mode': "flutterflow",
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class GetMealPlansPerDateRangeCall {
  Future<ApiCallResponse> call({
    String? dateFrom = '',
    String? dateTo = '',
    String? authToken =
        'eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiIsImp0aSI6ImRhYzcxODFjZWVkYmFjNzc2M2E2ZjEzZTI2ZjQxZjQyNWZiZThhOTAzZWVmY2ZhMDQ5ZDExM2MzNjg1NTlmZDE2Y2U2OTcxMWE5MzVkOGMxIn0.eyJhdWQiOiIxIiwianRpIjoiZGFjNzE4MWNlZWRiYWM3NzYzYTZmMTNlMjZmNDFmNDI1ZmJlOGE5MDNlZWZjZmEwNDlkMTEzYzM2ODU1OWZkMTZjZTY5NzExYTkzNWQ4YzEiLCJpYXQiOjE3NTE5Njc1MjIsIm5iZiI6MTc1MTk2NzUyMiwiZXhwIjo0OTA3NjQxMTIxLCJzdWIiOiIzOTE2NSIsInNjb3BlcyI6WyIqIl19.WIspC7L75EVqfrc1-OVW2hE1lTXU2SOBTaZWfHjPcSp3KqN6pTshrek2u72BXyY-L1bMbWUuHFFnsw5xcz5z0iD_PLSa5lS-yAF0q5kgN64Lv_mHHYMPXkGkGOzc9McGNo5hYW-HoNVohNGXocrTqEJfT7M1y_NGHWWz71XCyvQnFo9BZJip7VeXiSCvtvYFRoFiOlMIkRaY8qqTssB3eHu6dOIF3GgvPeBd-Z8ev2SqiOSy0jwPEciMlWi0hHsy8HP0vCkJMJYgjlJjwpgAXjR8zxHYZt14E1q_kvh09jSuZ-W7l83SG3KzgYRppsCU41K3IAOjc40p-4o8UHIgIk2fVL2E_Sy4_pXwzdNp_AySEzPQxxTJmKllJ66WbJaz5M2RMkQIjgpVhFkYiV5q8TOwQ8_8Xy6QUcUDiq1dtZf1x2zUFwJvC0ICE9f2UdvBmWfMlbyk-MvSruDoCrux42_WSF9Ye-MlHvG5dZktBjqP30-fI1HedsCwNzgZxhx32PQXETn5aUAhqlNl91VPqnqfUGMRQ2-ik13vgF5H9KJaGjTJ_-rmhFPv17NFDKUx7PJv41_UVm5cgZjBTFln-mi9eIXRHl0WmRQQNCFYPnT58LcKVbijao2qVvh22TB-KKxsQSQO-mlw8ipUk44_U013wXk69g_Etsf4x4xuk8E',
    String? baseURL = 'https://dev-api.shae.ai',
    String? appToken =
        'egw9bnSf8TYwruUU0wlf0OAn689fgbEk5OKVFvhRnTu3vwSnheHuXD3N1iMi6RGzIcSAktKQGV1ndXJ4Nsp7FcUD2GndJ68dKoybchEF8HQ3rKoYmunZJIUe44hwryuP4Sr5Iecv3Hgi2zGmWryZCbHWpHg',
    String? version = 'v1',
  }) async {
    final baseUrl = MealPlannerGroup.getBaseUrl(
      authToken: authToken,
      baseURL: baseURL,
      appToken: appToken,
      version: version,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'Get Meal Plans Per Date Range',
      apiUrl: '${baseUrl}/mealplan/date-range',
      callType: ApiCallType.GET,
      headers: {
        'Accept': 'application/json',
        'App': 'shae',
        'AppToken': '${appToken}',
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'date_from': dateFrom,
        'date_to': dateTo,
        'response_mode': "flutterflow",
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class GetMealPlansDayViewPerMealCall {
  Future<ApiCallResponse> call({
    String? date = '',
    String? meal = '',
    String? authToken =
        'eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiIsImp0aSI6ImRhYzcxODFjZWVkYmFjNzc2M2E2ZjEzZTI2ZjQxZjQyNWZiZThhOTAzZWVmY2ZhMDQ5ZDExM2MzNjg1NTlmZDE2Y2U2OTcxMWE5MzVkOGMxIn0.eyJhdWQiOiIxIiwianRpIjoiZGFjNzE4MWNlZWRiYWM3NzYzYTZmMTNlMjZmNDFmNDI1ZmJlOGE5MDNlZWZjZmEwNDlkMTEzYzM2ODU1OWZkMTZjZTY5NzExYTkzNWQ4YzEiLCJpYXQiOjE3NTE5Njc1MjIsIm5iZiI6MTc1MTk2NzUyMiwiZXhwIjo0OTA3NjQxMTIxLCJzdWIiOiIzOTE2NSIsInNjb3BlcyI6WyIqIl19.WIspC7L75EVqfrc1-OVW2hE1lTXU2SOBTaZWfHjPcSp3KqN6pTshrek2u72BXyY-L1bMbWUuHFFnsw5xcz5z0iD_PLSa5lS-yAF0q5kgN64Lv_mHHYMPXkGkGOzc9McGNo5hYW-HoNVohNGXocrTqEJfT7M1y_NGHWWz71XCyvQnFo9BZJip7VeXiSCvtvYFRoFiOlMIkRaY8qqTssB3eHu6dOIF3GgvPeBd-Z8ev2SqiOSy0jwPEciMlWi0hHsy8HP0vCkJMJYgjlJjwpgAXjR8zxHYZt14E1q_kvh09jSuZ-W7l83SG3KzgYRppsCU41K3IAOjc40p-4o8UHIgIk2fVL2E_Sy4_pXwzdNp_AySEzPQxxTJmKllJ66WbJaz5M2RMkQIjgpVhFkYiV5q8TOwQ8_8Xy6QUcUDiq1dtZf1x2zUFwJvC0ICE9f2UdvBmWfMlbyk-MvSruDoCrux42_WSF9Ye-MlHvG5dZktBjqP30-fI1HedsCwNzgZxhx32PQXETn5aUAhqlNl91VPqnqfUGMRQ2-ik13vgF5H9KJaGjTJ_-rmhFPv17NFDKUx7PJv41_UVm5cgZjBTFln-mi9eIXRHl0WmRQQNCFYPnT58LcKVbijao2qVvh22TB-KKxsQSQO-mlw8ipUk44_U013wXk69g_Etsf4x4xuk8E',
    String? baseURL = 'https://dev-api.shae.ai',
    String? appToken =
        'egw9bnSf8TYwruUU0wlf0OAn689fgbEk5OKVFvhRnTu3vwSnheHuXD3N1iMi6RGzIcSAktKQGV1ndXJ4Nsp7FcUD2GndJ68dKoybchEF8HQ3rKoYmunZJIUe44hwryuP4Sr5Iecv3Hgi2zGmWryZCbHWpHg',
    String? version = 'v1',
  }) async {
    final baseUrl = MealPlannerGroup.getBaseUrl(
      authToken: authToken,
      baseURL: baseURL,
      appToken: appToken,
      version: version,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'Get Meal Plans Day View Per Meal',
      apiUrl: '${baseUrl}/mealplan/${date}/${meal}',
      callType: ApiCallType.GET,
      headers: {
        'Accept': 'application/json',
        'App': 'shae',
        'AppToken': '${appToken}',
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'date': date,
        'meal': meal,
        'response_mode': "flutterflow",
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

/// End Meal planner Group Code

/// Start Food Guide Group Code

class FoodGuideGroup {
  static String getBaseUrl({
    String? authToken =
        'eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiIsImp0aSI6ImRhYzcxODFjZWVkYmFjNzc2M2E2ZjEzZTI2ZjQxZjQyNWZiZThhOTAzZWVmY2ZhMDQ5ZDExM2MzNjg1NTlmZDE2Y2U2OTcxMWE5MzVkOGMxIn0.eyJhdWQiOiIxIiwianRpIjoiZGFjNzE4MWNlZWRiYWM3NzYzYTZmMTNlMjZmNDFmNDI1ZmJlOGE5MDNlZWZjZmEwNDlkMTEzYzM2ODU1OWZkMTZjZTY5NzExYTkzNWQ4YzEiLCJpYXQiOjE3NTE5Njc1MjIsIm5iZiI6MTc1MTk2NzUyMiwiZXhwIjo0OTA3NjQxMTIxLCJzdWIiOiIzOTE2NSIsInNjb3BlcyI6WyIqIl19.WIspC7L75EVqfrc1-OVW2hE1lTXU2SOBTaZWfHjPcSp3KqN6pTshrek2u72BXyY-L1bMbWUuHFFnsw5xcz5z0iD_PLSa5lS-yAF0q5kgN64Lv_mHHYMPXkGkGOzc9McGNo5hYW-HoNVohNGXocrTqEJfT7M1y_NGHWWz71XCyvQnFo9BZJip7VeXiSCvtvYFRoFiOlMIkRaY8qqTssB3eHu6dOIF3GgvPeBd-Z8ev2SqiOSy0jwPEciMlWi0hHsy8HP0vCkJMJYgjlJjwpgAXjR8zxHYZt14E1q_kvh09jSuZ-W7l83SG3KzgYRppsCU41K3IAOjc40p-4o8UHIgIk2fVL2E_Sy4_pXwzdNp_AySEzPQxxTJmKllJ66WbJaz5M2RMkQIjgpVhFkYiV5q8TOwQ8_8Xy6QUcUDiq1dtZf1x2zUFwJvC0ICE9f2UdvBmWfMlbyk-MvSruDoCrux42_WSF9Ye-MlHvG5dZktBjqP30-fI1HedsCwNzgZxhx32PQXETn5aUAhqlNl91VPqnqfUGMRQ2-ik13vgF5H9KJaGjTJ_-rmhFPv17NFDKUx7PJv41_UVm5cgZjBTFln-mi9eIXRHl0WmRQQNCFYPnT58LcKVbijao2qVvh22TB-KKxsQSQO-mlw8ipUk44_U013wXk69g_Etsf4x4xuk8E',
    String? baseURL = 'https://dev-api.shae.ai',
    String? appToken =
        'egw9bnSf8TYwruUU0wlf0OAn689fgbEk5OKVFvhRnTu3vwSnheHuXD3N1iMi6RGzIcSAktKQGV1ndXJ4Nsp7FcUD2GndJ68dKoybchEF8HQ3rKoYmunZJIUe44hwryuP4Sr5Iecv3Hgi2zGmWryZCbHWpHg',
    String? version = 'v1',
  }) =>
      '${baseURL}/${version}';
  static Map<String, String> headers = {
    'Accept': 'application/json',
    'App': 'shae',
    'AppToken': '[appToken]',
    'Authorization': 'Bearer [authToken]',
  };
  static GetFoodGuideCall getFoodGuideCall = GetFoodGuideCall();
  static GetSingleFoodCall getSingleFoodCall = GetSingleFoodCall();
  static GetListOfFoodPreparationsForUserCall
      getListOfFoodPreparationsForUserCall =
      GetListOfFoodPreparationsForUserCall();
  static GetAllFoodCall getAllFoodCall = GetAllFoodCall();
  static SaveFavFoodToUserCall saveFavFoodToUserCall = SaveFavFoodToUserCall();
  static RemoveFavouriteRecipeForUserCall removeFavouriteRecipeForUserCall =
      RemoveFavouriteRecipeForUserCall();
  static GetAllRecipeUnitsCall getAllRecipeUnitsCall = GetAllRecipeUnitsCall();
  static FavoriteFoodCall favoriteFoodCall = FavoriteFoodCall();
}

class GetFoodGuideCall {
  Future<ApiCallResponse> call({
    String? page = '1',
    String? authToken =
        'eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiIsImp0aSI6ImRhYzcxODFjZWVkYmFjNzc2M2E2ZjEzZTI2ZjQxZjQyNWZiZThhOTAzZWVmY2ZhMDQ5ZDExM2MzNjg1NTlmZDE2Y2U2OTcxMWE5MzVkOGMxIn0.eyJhdWQiOiIxIiwianRpIjoiZGFjNzE4MWNlZWRiYWM3NzYzYTZmMTNlMjZmNDFmNDI1ZmJlOGE5MDNlZWZjZmEwNDlkMTEzYzM2ODU1OWZkMTZjZTY5NzExYTkzNWQ4YzEiLCJpYXQiOjE3NTE5Njc1MjIsIm5iZiI6MTc1MTk2NzUyMiwiZXhwIjo0OTA3NjQxMTIxLCJzdWIiOiIzOTE2NSIsInNjb3BlcyI6WyIqIl19.WIspC7L75EVqfrc1-OVW2hE1lTXU2SOBTaZWfHjPcSp3KqN6pTshrek2u72BXyY-L1bMbWUuHFFnsw5xcz5z0iD_PLSa5lS-yAF0q5kgN64Lv_mHHYMPXkGkGOzc9McGNo5hYW-HoNVohNGXocrTqEJfT7M1y_NGHWWz71XCyvQnFo9BZJip7VeXiSCvtvYFRoFiOlMIkRaY8qqTssB3eHu6dOIF3GgvPeBd-Z8ev2SqiOSy0jwPEciMlWi0hHsy8HP0vCkJMJYgjlJjwpgAXjR8zxHYZt14E1q_kvh09jSuZ-W7l83SG3KzgYRppsCU41K3IAOjc40p-4o8UHIgIk2fVL2E_Sy4_pXwzdNp_AySEzPQxxTJmKllJ66WbJaz5M2RMkQIjgpVhFkYiV5q8TOwQ8_8Xy6QUcUDiq1dtZf1x2zUFwJvC0ICE9f2UdvBmWfMlbyk-MvSruDoCrux42_WSF9Ye-MlHvG5dZktBjqP30-fI1HedsCwNzgZxhx32PQXETn5aUAhqlNl91VPqnqfUGMRQ2-ik13vgF5H9KJaGjTJ_-rmhFPv17NFDKUx7PJv41_UVm5cgZjBTFln-mi9eIXRHl0WmRQQNCFYPnT58LcKVbijao2qVvh22TB-KKxsQSQO-mlw8ipUk44_U013wXk69g_Etsf4x4xuk8E',
    String? baseURL = 'https://dev-api.shae.ai',
    String? appToken =
        'egw9bnSf8TYwruUU0wlf0OAn689fgbEk5OKVFvhRnTu3vwSnheHuXD3N1iMi6RGzIcSAktKQGV1ndXJ4Nsp7FcUD2GndJ68dKoybchEF8HQ3rKoYmunZJIUe44hwryuP4Sr5Iecv3Hgi2zGmWryZCbHWpHg',
    String? version = 'v1',
  }) async {
    final baseUrl = FoodGuideGroup.getBaseUrl(
      authToken: authToken,
      baseURL: baseURL,
      appToken: appToken,
      version: version,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'Get Food Guide',
      apiUrl: '${baseUrl}/foods/guide',
      callType: ApiCallType.GET,
      headers: {
        'Accept': 'application/json',
        'App': 'shae',
        'AppToken': '${appToken}',
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'page': page,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List<String>? foodTitle(dynamic response) => (getJsonField(
        response,
        r'''$[:].title''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List? foodDescription(dynamic response) => getJsonField(
        response,
        r'''$[:].texts''',
        true,
      ) as List?;
  List<String>? foodImageBaseUrl(dynamic response) => (getJsonField(
        response,
        r'''$[:].imageUrl''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List? foodImageImageUrl(dynamic response) => getJsonField(
        response,
        r'''$[:].images''',
        true,
      ) as List?;
  List? foodTips(dynamic response) => getJsonField(
        response,
        r'''$[:].tips''',
        true,
      ) as List?;
  List? foodGuideList(dynamic response) => getJsonField(
        response,
        r'''$''',
        true,
      ) as List?;
}

class GetSingleFoodCall {
  Future<ApiCallResponse> call({
    String? id = '',
    String? authToken =
        'eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiIsImp0aSI6ImRhYzcxODFjZWVkYmFjNzc2M2E2ZjEzZTI2ZjQxZjQyNWZiZThhOTAzZWVmY2ZhMDQ5ZDExM2MzNjg1NTlmZDE2Y2U2OTcxMWE5MzVkOGMxIn0.eyJhdWQiOiIxIiwianRpIjoiZGFjNzE4MWNlZWRiYWM3NzYzYTZmMTNlMjZmNDFmNDI1ZmJlOGE5MDNlZWZjZmEwNDlkMTEzYzM2ODU1OWZkMTZjZTY5NzExYTkzNWQ4YzEiLCJpYXQiOjE3NTE5Njc1MjIsIm5iZiI6MTc1MTk2NzUyMiwiZXhwIjo0OTA3NjQxMTIxLCJzdWIiOiIzOTE2NSIsInNjb3BlcyI6WyIqIl19.WIspC7L75EVqfrc1-OVW2hE1lTXU2SOBTaZWfHjPcSp3KqN6pTshrek2u72BXyY-L1bMbWUuHFFnsw5xcz5z0iD_PLSa5lS-yAF0q5kgN64Lv_mHHYMPXkGkGOzc9McGNo5hYW-HoNVohNGXocrTqEJfT7M1y_NGHWWz71XCyvQnFo9BZJip7VeXiSCvtvYFRoFiOlMIkRaY8qqTssB3eHu6dOIF3GgvPeBd-Z8ev2SqiOSy0jwPEciMlWi0hHsy8HP0vCkJMJYgjlJjwpgAXjR8zxHYZt14E1q_kvh09jSuZ-W7l83SG3KzgYRppsCU41K3IAOjc40p-4o8UHIgIk2fVL2E_Sy4_pXwzdNp_AySEzPQxxTJmKllJ66WbJaz5M2RMkQIjgpVhFkYiV5q8TOwQ8_8Xy6QUcUDiq1dtZf1x2zUFwJvC0ICE9f2UdvBmWfMlbyk-MvSruDoCrux42_WSF9Ye-MlHvG5dZktBjqP30-fI1HedsCwNzgZxhx32PQXETn5aUAhqlNl91VPqnqfUGMRQ2-ik13vgF5H9KJaGjTJ_-rmhFPv17NFDKUx7PJv41_UVm5cgZjBTFln-mi9eIXRHl0WmRQQNCFYPnT58LcKVbijao2qVvh22TB-KKxsQSQO-mlw8ipUk44_U013wXk69g_Etsf4x4xuk8E',
    String? baseURL = 'https://dev-api.shae.ai',
    String? appToken =
        'egw9bnSf8TYwruUU0wlf0OAn689fgbEk5OKVFvhRnTu3vwSnheHuXD3N1iMi6RGzIcSAktKQGV1ndXJ4Nsp7FcUD2GndJ68dKoybchEF8HQ3rKoYmunZJIUe44hwryuP4Sr5Iecv3Hgi2zGmWryZCbHWpHg',
    String? version = 'v1',
  }) async {
    final baseUrl = FoodGuideGroup.getBaseUrl(
      authToken: authToken,
      baseURL: baseURL,
      appToken: appToken,
      version: version,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'getSingleFood',
      apiUrl: '${baseUrl}/foods/${id}',
      callType: ApiCallType.GET,
      headers: {
        'Accept': 'application/json',
        'App': 'shae',
        'AppToken': '${appToken}',
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'with': "weights,properties",
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  int? foodId(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.id''',
      ));
  String? foodName(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.name''',
      ));
  String? foodDescription(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.description''',
      ));
  String? glycemicIndex(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.glycemic_index''',
      ));
  String? portion(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.portion''',
      ));
  String? portionUnit(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.portion_unit''',
      ));
  String? image(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.image''',
      ));
  String? grading5(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.grading_5''',
      ));
  String? grading4(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.grading_4''',
      ));
  String? grading3(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.grading_3''',
      ));
  String? grading2(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.grading_2''',
      ));
  String? grading1(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.grading_1''',
      ));
  String? gradingAvoid(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.grading_avoid''',
      ));
  int? isUserFavorite(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.user_fav''',
      ));
  int? userImportanceVal(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.user_importance_val''',
      ));
  String? userImportantText(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.user_important_text''',
      ));
  String? userImportantTip(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.user_important_tip''',
      ));
  String? categoryName(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.category.name''',
      ));
  dynamic whyText(dynamic response) => getJsonField(
        response,
        r'''$.whyText''',
      );
}

class GetListOfFoodPreparationsForUserCall {
  Future<ApiCallResponse> call({
    String? resultFormat = 'flatten',
    String? authToken =
        'eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiIsImp0aSI6ImRhYzcxODFjZWVkYmFjNzc2M2E2ZjEzZTI2ZjQxZjQyNWZiZThhOTAzZWVmY2ZhMDQ5ZDExM2MzNjg1NTlmZDE2Y2U2OTcxMWE5MzVkOGMxIn0.eyJhdWQiOiIxIiwianRpIjoiZGFjNzE4MWNlZWRiYWM3NzYzYTZmMTNlMjZmNDFmNDI1ZmJlOGE5MDNlZWZjZmEwNDlkMTEzYzM2ODU1OWZkMTZjZTY5NzExYTkzNWQ4YzEiLCJpYXQiOjE3NTE5Njc1MjIsIm5iZiI6MTc1MTk2NzUyMiwiZXhwIjo0OTA3NjQxMTIxLCJzdWIiOiIzOTE2NSIsInNjb3BlcyI6WyIqIl19.WIspC7L75EVqfrc1-OVW2hE1lTXU2SOBTaZWfHjPcSp3KqN6pTshrek2u72BXyY-L1bMbWUuHFFnsw5xcz5z0iD_PLSa5lS-yAF0q5kgN64Lv_mHHYMPXkGkGOzc9McGNo5hYW-HoNVohNGXocrTqEJfT7M1y_NGHWWz71XCyvQnFo9BZJip7VeXiSCvtvYFRoFiOlMIkRaY8qqTssB3eHu6dOIF3GgvPeBd-Z8ev2SqiOSy0jwPEciMlWi0hHsy8HP0vCkJMJYgjlJjwpgAXjR8zxHYZt14E1q_kvh09jSuZ-W7l83SG3KzgYRppsCU41K3IAOjc40p-4o8UHIgIk2fVL2E_Sy4_pXwzdNp_AySEzPQxxTJmKllJ66WbJaz5M2RMkQIjgpVhFkYiV5q8TOwQ8_8Xy6QUcUDiq1dtZf1x2zUFwJvC0ICE9f2UdvBmWfMlbyk-MvSruDoCrux42_WSF9Ye-MlHvG5dZktBjqP30-fI1HedsCwNzgZxhx32PQXETn5aUAhqlNl91VPqnqfUGMRQ2-ik13vgF5H9KJaGjTJ_-rmhFPv17NFDKUx7PJv41_UVm5cgZjBTFln-mi9eIXRHl0WmRQQNCFYPnT58LcKVbijao2qVvh22TB-KKxsQSQO-mlw8ipUk44_U013wXk69g_Etsf4x4xuk8E',
    String? baseURL = 'https://dev-api.shae.ai',
    String? appToken =
        'egw9bnSf8TYwruUU0wlf0OAn689fgbEk5OKVFvhRnTu3vwSnheHuXD3N1iMi6RGzIcSAktKQGV1ndXJ4Nsp7FcUD2GndJ68dKoybchEF8HQ3rKoYmunZJIUe44hwryuP4Sr5Iecv3Hgi2zGmWryZCbHWpHg',
    String? version = 'v1',
  }) async {
    final baseUrl = FoodGuideGroup.getBaseUrl(
      authToken: authToken,
      baseURL: baseURL,
      appToken: appToken,
      version: version,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'getListOfFoodPreparationsForUser',
      apiUrl: '${baseUrl}/foods/prep',
      callType: ApiCallType.GET,
      headers: {
        'Accept': 'application/json',
        'App': 'shae',
        'AppToken': '${appToken}',
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'result_format': resultFormat,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List? foodPrepList(dynamic response) => getJsonField(
        response,
        r'''$''',
        true,
      ) as List?;
}

class GetAllFoodCall {
  Future<ApiCallResponse> call({
    String? page = '',
    String? search = '',
    String? authToken =
        'eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiIsImp0aSI6ImRhYzcxODFjZWVkYmFjNzc2M2E2ZjEzZTI2ZjQxZjQyNWZiZThhOTAzZWVmY2ZhMDQ5ZDExM2MzNjg1NTlmZDE2Y2U2OTcxMWE5MzVkOGMxIn0.eyJhdWQiOiIxIiwianRpIjoiZGFjNzE4MWNlZWRiYWM3NzYzYTZmMTNlMjZmNDFmNDI1ZmJlOGE5MDNlZWZjZmEwNDlkMTEzYzM2ODU1OWZkMTZjZTY5NzExYTkzNWQ4YzEiLCJpYXQiOjE3NTE5Njc1MjIsIm5iZiI6MTc1MTk2NzUyMiwiZXhwIjo0OTA3NjQxMTIxLCJzdWIiOiIzOTE2NSIsInNjb3BlcyI6WyIqIl19.WIspC7L75EVqfrc1-OVW2hE1lTXU2SOBTaZWfHjPcSp3KqN6pTshrek2u72BXyY-L1bMbWUuHFFnsw5xcz5z0iD_PLSa5lS-yAF0q5kgN64Lv_mHHYMPXkGkGOzc9McGNo5hYW-HoNVohNGXocrTqEJfT7M1y_NGHWWz71XCyvQnFo9BZJip7VeXiSCvtvYFRoFiOlMIkRaY8qqTssB3eHu6dOIF3GgvPeBd-Z8ev2SqiOSy0jwPEciMlWi0hHsy8HP0vCkJMJYgjlJjwpgAXjR8zxHYZt14E1q_kvh09jSuZ-W7l83SG3KzgYRppsCU41K3IAOjc40p-4o8UHIgIk2fVL2E_Sy4_pXwzdNp_AySEzPQxxTJmKllJ66WbJaz5M2RMkQIjgpVhFkYiV5q8TOwQ8_8Xy6QUcUDiq1dtZf1x2zUFwJvC0ICE9f2UdvBmWfMlbyk-MvSruDoCrux42_WSF9Ye-MlHvG5dZktBjqP30-fI1HedsCwNzgZxhx32PQXETn5aUAhqlNl91VPqnqfUGMRQ2-ik13vgF5H9KJaGjTJ_-rmhFPv17NFDKUx7PJv41_UVm5cgZjBTFln-mi9eIXRHl0WmRQQNCFYPnT58LcKVbijao2qVvh22TB-KKxsQSQO-mlw8ipUk44_U013wXk69g_Etsf4x4xuk8E',
    String? baseURL = 'https://dev-api.shae.ai',
    String? appToken =
        'egw9bnSf8TYwruUU0wlf0OAn689fgbEk5OKVFvhRnTu3vwSnheHuXD3N1iMi6RGzIcSAktKQGV1ndXJ4Nsp7FcUD2GndJ68dKoybchEF8HQ3rKoYmunZJIUe44hwryuP4Sr5Iecv3Hgi2zGmWryZCbHWpHg',
    String? version = 'v1',
  }) async {
    final baseUrl = FoodGuideGroup.getBaseUrl(
      authToken: authToken,
      baseURL: baseURL,
      appToken: appToken,
      version: version,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'getAllFood',
      apiUrl: '${baseUrl}/foods?page=1&with=weights,properties',
      callType: ApiCallType.GET,
      headers: {
        'Accept': 'application/json',
        'App': 'shae',
        'AppToken': '${appToken}',
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'page': page,
        'with': "weights,properties",
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List? foodList(dynamic response) => getJsonField(
        response,
        r'''$.data''',
        true,
      ) as List?;
  int? lastPageIndex(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.current_page''',
      ));
  int? totalPages(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.last_page''',
      ));
  List? propsCarbs(dynamic response) => getJsonField(
        response,
        r'''$.data[:].props.carbs''',
        true,
      ) as List?;
  List? propsFatTotal(dynamic response) => getJsonField(
        response,
        r'''$.data[:].props.fat_total''',
        true,
      ) as List?;
  List? propsProtein(dynamic response) => getJsonField(
        response,
        r'''$.data[:].props.protein''',
        true,
      ) as List?;
}

class SaveFavFoodToUserCall {
  Future<ApiCallResponse> call({
    int? id,
    String? authToken =
        'eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiIsImp0aSI6ImRhYzcxODFjZWVkYmFjNzc2M2E2ZjEzZTI2ZjQxZjQyNWZiZThhOTAzZWVmY2ZhMDQ5ZDExM2MzNjg1NTlmZDE2Y2U2OTcxMWE5MzVkOGMxIn0.eyJhdWQiOiIxIiwianRpIjoiZGFjNzE4MWNlZWRiYWM3NzYzYTZmMTNlMjZmNDFmNDI1ZmJlOGE5MDNlZWZjZmEwNDlkMTEzYzM2ODU1OWZkMTZjZTY5NzExYTkzNWQ4YzEiLCJpYXQiOjE3NTE5Njc1MjIsIm5iZiI6MTc1MTk2NzUyMiwiZXhwIjo0OTA3NjQxMTIxLCJzdWIiOiIzOTE2NSIsInNjb3BlcyI6WyIqIl19.WIspC7L75EVqfrc1-OVW2hE1lTXU2SOBTaZWfHjPcSp3KqN6pTshrek2u72BXyY-L1bMbWUuHFFnsw5xcz5z0iD_PLSa5lS-yAF0q5kgN64Lv_mHHYMPXkGkGOzc9McGNo5hYW-HoNVohNGXocrTqEJfT7M1y_NGHWWz71XCyvQnFo9BZJip7VeXiSCvtvYFRoFiOlMIkRaY8qqTssB3eHu6dOIF3GgvPeBd-Z8ev2SqiOSy0jwPEciMlWi0hHsy8HP0vCkJMJYgjlJjwpgAXjR8zxHYZt14E1q_kvh09jSuZ-W7l83SG3KzgYRppsCU41K3IAOjc40p-4o8UHIgIk2fVL2E_Sy4_pXwzdNp_AySEzPQxxTJmKllJ66WbJaz5M2RMkQIjgpVhFkYiV5q8TOwQ8_8Xy6QUcUDiq1dtZf1x2zUFwJvC0ICE9f2UdvBmWfMlbyk-MvSruDoCrux42_WSF9Ye-MlHvG5dZktBjqP30-fI1HedsCwNzgZxhx32PQXETn5aUAhqlNl91VPqnqfUGMRQ2-ik13vgF5H9KJaGjTJ_-rmhFPv17NFDKUx7PJv41_UVm5cgZjBTFln-mi9eIXRHl0WmRQQNCFYPnT58LcKVbijao2qVvh22TB-KKxsQSQO-mlw8ipUk44_U013wXk69g_Etsf4x4xuk8E',
    String? baseURL = 'https://dev-api.shae.ai',
    String? appToken =
        'egw9bnSf8TYwruUU0wlf0OAn689fgbEk5OKVFvhRnTu3vwSnheHuXD3N1iMi6RGzIcSAktKQGV1ndXJ4Nsp7FcUD2GndJ68dKoybchEF8HQ3rKoYmunZJIUe44hwryuP4Sr5Iecv3Hgi2zGmWryZCbHWpHg',
    String? version = 'v1',
  }) async {
    final baseUrl = FoodGuideGroup.getBaseUrl(
      authToken: authToken,
      baseURL: baseURL,
      appToken: appToken,
      version: version,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'Save Fav food to user',
      apiUrl: '${baseUrl}/foods/${id}/fav',
      callType: ApiCallType.PUT,
      headers: {
        'Accept': 'application/json',
        'App': 'shae',
        'AppToken': '${appToken}',
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      bodyType: BodyType.NONE,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class RemoveFavouriteRecipeForUserCall {
  Future<ApiCallResponse> call({
    int? id,
    String? authToken =
        'eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiIsImp0aSI6ImRhYzcxODFjZWVkYmFjNzc2M2E2ZjEzZTI2ZjQxZjQyNWZiZThhOTAzZWVmY2ZhMDQ5ZDExM2MzNjg1NTlmZDE2Y2U2OTcxMWE5MzVkOGMxIn0.eyJhdWQiOiIxIiwianRpIjoiZGFjNzE4MWNlZWRiYWM3NzYzYTZmMTNlMjZmNDFmNDI1ZmJlOGE5MDNlZWZjZmEwNDlkMTEzYzM2ODU1OWZkMTZjZTY5NzExYTkzNWQ4YzEiLCJpYXQiOjE3NTE5Njc1MjIsIm5iZiI6MTc1MTk2NzUyMiwiZXhwIjo0OTA3NjQxMTIxLCJzdWIiOiIzOTE2NSIsInNjb3BlcyI6WyIqIl19.WIspC7L75EVqfrc1-OVW2hE1lTXU2SOBTaZWfHjPcSp3KqN6pTshrek2u72BXyY-L1bMbWUuHFFnsw5xcz5z0iD_PLSa5lS-yAF0q5kgN64Lv_mHHYMPXkGkGOzc9McGNo5hYW-HoNVohNGXocrTqEJfT7M1y_NGHWWz71XCyvQnFo9BZJip7VeXiSCvtvYFRoFiOlMIkRaY8qqTssB3eHu6dOIF3GgvPeBd-Z8ev2SqiOSy0jwPEciMlWi0hHsy8HP0vCkJMJYgjlJjwpgAXjR8zxHYZt14E1q_kvh09jSuZ-W7l83SG3KzgYRppsCU41K3IAOjc40p-4o8UHIgIk2fVL2E_Sy4_pXwzdNp_AySEzPQxxTJmKllJ66WbJaz5M2RMkQIjgpVhFkYiV5q8TOwQ8_8Xy6QUcUDiq1dtZf1x2zUFwJvC0ICE9f2UdvBmWfMlbyk-MvSruDoCrux42_WSF9Ye-MlHvG5dZktBjqP30-fI1HedsCwNzgZxhx32PQXETn5aUAhqlNl91VPqnqfUGMRQ2-ik13vgF5H9KJaGjTJ_-rmhFPv17NFDKUx7PJv41_UVm5cgZjBTFln-mi9eIXRHl0WmRQQNCFYPnT58LcKVbijao2qVvh22TB-KKxsQSQO-mlw8ipUk44_U013wXk69g_Etsf4x4xuk8E',
    String? baseURL = 'https://dev-api.shae.ai',
    String? appToken =
        'egw9bnSf8TYwruUU0wlf0OAn689fgbEk5OKVFvhRnTu3vwSnheHuXD3N1iMi6RGzIcSAktKQGV1ndXJ4Nsp7FcUD2GndJ68dKoybchEF8HQ3rKoYmunZJIUe44hwryuP4Sr5Iecv3Hgi2zGmWryZCbHWpHg',
    String? version = 'v1',
  }) async {
    final baseUrl = FoodGuideGroup.getBaseUrl(
      authToken: authToken,
      baseURL: baseURL,
      appToken: appToken,
      version: version,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'Remove Favourite recipe for user',
      apiUrl: '${baseUrl}/foods/${id}/fav',
      callType: ApiCallType.DELETE,
      headers: {
        'Accept': 'application/json',
        'App': 'shae',
        'AppToken': '${appToken}',
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'id': id,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class GetAllRecipeUnitsCall {
  Future<ApiCallResponse> call({
    String? authToken =
        'eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiIsImp0aSI6ImRhYzcxODFjZWVkYmFjNzc2M2E2ZjEzZTI2ZjQxZjQyNWZiZThhOTAzZWVmY2ZhMDQ5ZDExM2MzNjg1NTlmZDE2Y2U2OTcxMWE5MzVkOGMxIn0.eyJhdWQiOiIxIiwianRpIjoiZGFjNzE4MWNlZWRiYWM3NzYzYTZmMTNlMjZmNDFmNDI1ZmJlOGE5MDNlZWZjZmEwNDlkMTEzYzM2ODU1OWZkMTZjZTY5NzExYTkzNWQ4YzEiLCJpYXQiOjE3NTE5Njc1MjIsIm5iZiI6MTc1MTk2NzUyMiwiZXhwIjo0OTA3NjQxMTIxLCJzdWIiOiIzOTE2NSIsInNjb3BlcyI6WyIqIl19.WIspC7L75EVqfrc1-OVW2hE1lTXU2SOBTaZWfHjPcSp3KqN6pTshrek2u72BXyY-L1bMbWUuHFFnsw5xcz5z0iD_PLSa5lS-yAF0q5kgN64Lv_mHHYMPXkGkGOzc9McGNo5hYW-HoNVohNGXocrTqEJfT7M1y_NGHWWz71XCyvQnFo9BZJip7VeXiSCvtvYFRoFiOlMIkRaY8qqTssB3eHu6dOIF3GgvPeBd-Z8ev2SqiOSy0jwPEciMlWi0hHsy8HP0vCkJMJYgjlJjwpgAXjR8zxHYZt14E1q_kvh09jSuZ-W7l83SG3KzgYRppsCU41K3IAOjc40p-4o8UHIgIk2fVL2E_Sy4_pXwzdNp_AySEzPQxxTJmKllJ66WbJaz5M2RMkQIjgpVhFkYiV5q8TOwQ8_8Xy6QUcUDiq1dtZf1x2zUFwJvC0ICE9f2UdvBmWfMlbyk-MvSruDoCrux42_WSF9Ye-MlHvG5dZktBjqP30-fI1HedsCwNzgZxhx32PQXETn5aUAhqlNl91VPqnqfUGMRQ2-ik13vgF5H9KJaGjTJ_-rmhFPv17NFDKUx7PJv41_UVm5cgZjBTFln-mi9eIXRHl0WmRQQNCFYPnT58LcKVbijao2qVvh22TB-KKxsQSQO-mlw8ipUk44_U013wXk69g_Etsf4x4xuk8E',
    String? baseURL = 'https://dev-api.shae.ai',
    String? appToken =
        'egw9bnSf8TYwruUU0wlf0OAn689fgbEk5OKVFvhRnTu3vwSnheHuXD3N1iMi6RGzIcSAktKQGV1ndXJ4Nsp7FcUD2GndJ68dKoybchEF8HQ3rKoYmunZJIUe44hwryuP4Sr5Iecv3Hgi2zGmWryZCbHWpHg',
    String? version = 'v1',
  }) async {
    final baseUrl = FoodGuideGroup.getBaseUrl(
      authToken: authToken,
      baseURL: baseURL,
      appToken: appToken,
      version: version,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'getAllRecipeUnits',
      apiUrl: '${baseUrl}/foods/units',
      callType: ApiCallType.GET,
      headers: {
        'Accept': 'application/json',
        'App': 'shae',
        'AppToken': '${appToken}',
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class FavoriteFoodCall {
  Future<ApiCallResponse> call({
    String? id = '',
    String? authToken =
        'eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiIsImp0aSI6ImRhYzcxODFjZWVkYmFjNzc2M2E2ZjEzZTI2ZjQxZjQyNWZiZThhOTAzZWVmY2ZhMDQ5ZDExM2MzNjg1NTlmZDE2Y2U2OTcxMWE5MzVkOGMxIn0.eyJhdWQiOiIxIiwianRpIjoiZGFjNzE4MWNlZWRiYWM3NzYzYTZmMTNlMjZmNDFmNDI1ZmJlOGE5MDNlZWZjZmEwNDlkMTEzYzM2ODU1OWZkMTZjZTY5NzExYTkzNWQ4YzEiLCJpYXQiOjE3NTE5Njc1MjIsIm5iZiI6MTc1MTk2NzUyMiwiZXhwIjo0OTA3NjQxMTIxLCJzdWIiOiIzOTE2NSIsInNjb3BlcyI6WyIqIl19.WIspC7L75EVqfrc1-OVW2hE1lTXU2SOBTaZWfHjPcSp3KqN6pTshrek2u72BXyY-L1bMbWUuHFFnsw5xcz5z0iD_PLSa5lS-yAF0q5kgN64Lv_mHHYMPXkGkGOzc9McGNo5hYW-HoNVohNGXocrTqEJfT7M1y_NGHWWz71XCyvQnFo9BZJip7VeXiSCvtvYFRoFiOlMIkRaY8qqTssB3eHu6dOIF3GgvPeBd-Z8ev2SqiOSy0jwPEciMlWi0hHsy8HP0vCkJMJYgjlJjwpgAXjR8zxHYZt14E1q_kvh09jSuZ-W7l83SG3KzgYRppsCU41K3IAOjc40p-4o8UHIgIk2fVL2E_Sy4_pXwzdNp_AySEzPQxxTJmKllJ66WbJaz5M2RMkQIjgpVhFkYiV5q8TOwQ8_8Xy6QUcUDiq1dtZf1x2zUFwJvC0ICE9f2UdvBmWfMlbyk-MvSruDoCrux42_WSF9Ye-MlHvG5dZktBjqP30-fI1HedsCwNzgZxhx32PQXETn5aUAhqlNl91VPqnqfUGMRQ2-ik13vgF5H9KJaGjTJ_-rmhFPv17NFDKUx7PJv41_UVm5cgZjBTFln-mi9eIXRHl0WmRQQNCFYPnT58LcKVbijao2qVvh22TB-KKxsQSQO-mlw8ipUk44_U013wXk69g_Etsf4x4xuk8E',
    String? baseURL = 'https://dev-api.shae.ai',
    String? appToken =
        'egw9bnSf8TYwruUU0wlf0OAn689fgbEk5OKVFvhRnTu3vwSnheHuXD3N1iMi6RGzIcSAktKQGV1ndXJ4Nsp7FcUD2GndJ68dKoybchEF8HQ3rKoYmunZJIUe44hwryuP4Sr5Iecv3Hgi2zGmWryZCbHWpHg',
    String? version = 'v1',
  }) async {
    final baseUrl = FoodGuideGroup.getBaseUrl(
      authToken: authToken,
      baseURL: baseURL,
      appToken: appToken,
      version: version,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'Favorite Food',
      apiUrl: '${baseUrl}/foods/${id}/fav',
      callType: ApiCallType.GET,
      headers: {
        'Accept': 'application/json',
        'App': 'shae',
        'AppToken': '${appToken}',
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

/// End Food Guide Group Code

/// Start Recipes Group Code

class RecipesGroup {
  static String getBaseUrl({
    String? authToken =
        'eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiIsImp0aSI6ImRhYzcxODFjZWVkYmFjNzc2M2E2ZjEzZTI2ZjQxZjQyNWZiZThhOTAzZWVmY2ZhMDQ5ZDExM2MzNjg1NTlmZDE2Y2U2OTcxMWE5MzVkOGMxIn0.eyJhdWQiOiIxIiwianRpIjoiZGFjNzE4MWNlZWRiYWM3NzYzYTZmMTNlMjZmNDFmNDI1ZmJlOGE5MDNlZWZjZmEwNDlkMTEzYzM2ODU1OWZkMTZjZTY5NzExYTkzNWQ4YzEiLCJpYXQiOjE3NTE5Njc1MjIsIm5iZiI6MTc1MTk2NzUyMiwiZXhwIjo0OTA3NjQxMTIxLCJzdWIiOiIzOTE2NSIsInNjb3BlcyI6WyIqIl19.WIspC7L75EVqfrc1-OVW2hE1lTXU2SOBTaZWfHjPcSp3KqN6pTshrek2u72BXyY-L1bMbWUuHFFnsw5xcz5z0iD_PLSa5lS-yAF0q5kgN64Lv_mHHYMPXkGkGOzc9McGNo5hYW-HoNVohNGXocrTqEJfT7M1y_NGHWWz71XCyvQnFo9BZJip7VeXiSCvtvYFRoFiOlMIkRaY8qqTssB3eHu6dOIF3GgvPeBd-Z8ev2SqiOSy0jwPEciMlWi0hHsy8HP0vCkJMJYgjlJjwpgAXjR8zxHYZt14E1q_kvh09jSuZ-W7l83SG3KzgYRppsCU41K3IAOjc40p-4o8UHIgIk2fVL2E_Sy4_pXwzdNp_AySEzPQxxTJmKllJ66WbJaz5M2RMkQIjgpVhFkYiV5q8TOwQ8_8Xy6QUcUDiq1dtZf1x2zUFwJvC0ICE9f2UdvBmWfMlbyk-MvSruDoCrux42_WSF9Ye-MlHvG5dZktBjqP30-fI1HedsCwNzgZxhx32PQXETn5aUAhqlNl91VPqnqfUGMRQ2-ik13vgF5H9KJaGjTJ_-rmhFPv17NFDKUx7PJv41_UVm5cgZjBTFln-mi9eIXRHl0WmRQQNCFYPnT58LcKVbijao2qVvh22TB-KKxsQSQO-mlw8ipUk44_U013wXk69g_Etsf4x4xuk8E',
    String? baseURL = 'https://dev-api.shae.ai',
    String? appToken =
        'egw9bnSf8TYwruUU0wlf0OAn689fgbEk5OKVFvhRnTu3vwSnheHuXD3N1iMi6RGzIcSAktKQGV1ndXJ4Nsp7FcUD2GndJ68dKoybchEF8HQ3rKoYmunZJIUe44hwryuP4Sr5Iecv3Hgi2zGmWryZCbHWpHg',
    String? version = 'v1',
  }) =>
      '${baseURL}/${version}';
  static Map<String, String> headers = {
    'App': 'shae',
    'AppToken': '[appToken]',
    'Authorization': 'Bearer [authToken]',
    'Accept': 'application/json',
  };
  static RemoveFavouriteRecipeForAUserCall removeFavouriteRecipeForAUserCall =
      RemoveFavouriteRecipeForAUserCall();
  static SetFavoriteRecipeForUserCall setFavoriteRecipeForUserCall =
      SetFavoriteRecipeForUserCall();
  static RandomListOfRecipeIdeasCall randomListOfRecipeIdeasCall =
      RandomListOfRecipeIdeasCall();
  static GetIngredientsForASingleRecipeCall getIngredientsForASingleRecipeCall =
      GetIngredientsForASingleRecipeCall();
  static GetSingleRecipeCall getSingleRecipeCall = GetSingleRecipeCall();
  static GetRecipeCall getRecipeCall = GetRecipeCall();
  static GetSavedRecipeCall getSavedRecipeCall = GetSavedRecipeCall();
  static GetFavoritesRecipeCall getFavoritesRecipeCall =
      GetFavoritesRecipeCall();
}

class RemoveFavouriteRecipeForAUserCall {
  Future<ApiCallResponse> call({
    int? id,
    String? authToken =
        'eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiIsImp0aSI6ImRhYzcxODFjZWVkYmFjNzc2M2E2ZjEzZTI2ZjQxZjQyNWZiZThhOTAzZWVmY2ZhMDQ5ZDExM2MzNjg1NTlmZDE2Y2U2OTcxMWE5MzVkOGMxIn0.eyJhdWQiOiIxIiwianRpIjoiZGFjNzE4MWNlZWRiYWM3NzYzYTZmMTNlMjZmNDFmNDI1ZmJlOGE5MDNlZWZjZmEwNDlkMTEzYzM2ODU1OWZkMTZjZTY5NzExYTkzNWQ4YzEiLCJpYXQiOjE3NTE5Njc1MjIsIm5iZiI6MTc1MTk2NzUyMiwiZXhwIjo0OTA3NjQxMTIxLCJzdWIiOiIzOTE2NSIsInNjb3BlcyI6WyIqIl19.WIspC7L75EVqfrc1-OVW2hE1lTXU2SOBTaZWfHjPcSp3KqN6pTshrek2u72BXyY-L1bMbWUuHFFnsw5xcz5z0iD_PLSa5lS-yAF0q5kgN64Lv_mHHYMPXkGkGOzc9McGNo5hYW-HoNVohNGXocrTqEJfT7M1y_NGHWWz71XCyvQnFo9BZJip7VeXiSCvtvYFRoFiOlMIkRaY8qqTssB3eHu6dOIF3GgvPeBd-Z8ev2SqiOSy0jwPEciMlWi0hHsy8HP0vCkJMJYgjlJjwpgAXjR8zxHYZt14E1q_kvh09jSuZ-W7l83SG3KzgYRppsCU41K3IAOjc40p-4o8UHIgIk2fVL2E_Sy4_pXwzdNp_AySEzPQxxTJmKllJ66WbJaz5M2RMkQIjgpVhFkYiV5q8TOwQ8_8Xy6QUcUDiq1dtZf1x2zUFwJvC0ICE9f2UdvBmWfMlbyk-MvSruDoCrux42_WSF9Ye-MlHvG5dZktBjqP30-fI1HedsCwNzgZxhx32PQXETn5aUAhqlNl91VPqnqfUGMRQ2-ik13vgF5H9KJaGjTJ_-rmhFPv17NFDKUx7PJv41_UVm5cgZjBTFln-mi9eIXRHl0WmRQQNCFYPnT58LcKVbijao2qVvh22TB-KKxsQSQO-mlw8ipUk44_U013wXk69g_Etsf4x4xuk8E',
    String? baseURL = 'https://dev-api.shae.ai',
    String? appToken =
        'egw9bnSf8TYwruUU0wlf0OAn689fgbEk5OKVFvhRnTu3vwSnheHuXD3N1iMi6RGzIcSAktKQGV1ndXJ4Nsp7FcUD2GndJ68dKoybchEF8HQ3rKoYmunZJIUe44hwryuP4Sr5Iecv3Hgi2zGmWryZCbHWpHg',
    String? version = 'v1',
  }) async {
    final baseUrl = RecipesGroup.getBaseUrl(
      authToken: authToken,
      baseURL: baseURL,
      appToken: appToken,
      version: version,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'Remove  Favourite Recipe For a User',
      apiUrl: '${baseUrl}/recipes/${id}/fav',
      callType: ApiCallType.DELETE,
      headers: {
        'App': 'shae',
        'AppToken': '${appToken}',
        'Authorization': 'Bearer ${authToken}',
        'Accept': 'application/json',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class SetFavoriteRecipeForUserCall {
  Future<ApiCallResponse> call({
    int? id,
    String? authToken =
        'eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiIsImp0aSI6ImRhYzcxODFjZWVkYmFjNzc2M2E2ZjEzZTI2ZjQxZjQyNWZiZThhOTAzZWVmY2ZhMDQ5ZDExM2MzNjg1NTlmZDE2Y2U2OTcxMWE5MzVkOGMxIn0.eyJhdWQiOiIxIiwianRpIjoiZGFjNzE4MWNlZWRiYWM3NzYzYTZmMTNlMjZmNDFmNDI1ZmJlOGE5MDNlZWZjZmEwNDlkMTEzYzM2ODU1OWZkMTZjZTY5NzExYTkzNWQ4YzEiLCJpYXQiOjE3NTE5Njc1MjIsIm5iZiI6MTc1MTk2NzUyMiwiZXhwIjo0OTA3NjQxMTIxLCJzdWIiOiIzOTE2NSIsInNjb3BlcyI6WyIqIl19.WIspC7L75EVqfrc1-OVW2hE1lTXU2SOBTaZWfHjPcSp3KqN6pTshrek2u72BXyY-L1bMbWUuHFFnsw5xcz5z0iD_PLSa5lS-yAF0q5kgN64Lv_mHHYMPXkGkGOzc9McGNo5hYW-HoNVohNGXocrTqEJfT7M1y_NGHWWz71XCyvQnFo9BZJip7VeXiSCvtvYFRoFiOlMIkRaY8qqTssB3eHu6dOIF3GgvPeBd-Z8ev2SqiOSy0jwPEciMlWi0hHsy8HP0vCkJMJYgjlJjwpgAXjR8zxHYZt14E1q_kvh09jSuZ-W7l83SG3KzgYRppsCU41K3IAOjc40p-4o8UHIgIk2fVL2E_Sy4_pXwzdNp_AySEzPQxxTJmKllJ66WbJaz5M2RMkQIjgpVhFkYiV5q8TOwQ8_8Xy6QUcUDiq1dtZf1x2zUFwJvC0ICE9f2UdvBmWfMlbyk-MvSruDoCrux42_WSF9Ye-MlHvG5dZktBjqP30-fI1HedsCwNzgZxhx32PQXETn5aUAhqlNl91VPqnqfUGMRQ2-ik13vgF5H9KJaGjTJ_-rmhFPv17NFDKUx7PJv41_UVm5cgZjBTFln-mi9eIXRHl0WmRQQNCFYPnT58LcKVbijao2qVvh22TB-KKxsQSQO-mlw8ipUk44_U013wXk69g_Etsf4x4xuk8E',
    String? baseURL = 'https://dev-api.shae.ai',
    String? appToken =
        'egw9bnSf8TYwruUU0wlf0OAn689fgbEk5OKVFvhRnTu3vwSnheHuXD3N1iMi6RGzIcSAktKQGV1ndXJ4Nsp7FcUD2GndJ68dKoybchEF8HQ3rKoYmunZJIUe44hwryuP4Sr5Iecv3Hgi2zGmWryZCbHWpHg',
    String? version = 'v1',
  }) async {
    final baseUrl = RecipesGroup.getBaseUrl(
      authToken: authToken,
      baseURL: baseURL,
      appToken: appToken,
      version: version,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'Set Favorite Recipe For User',
      apiUrl: '${baseUrl}/recipes/${id}/fav',
      callType: ApiCallType.PUT,
      headers: {
        'App': 'shae',
        'AppToken': '${appToken}',
        'Authorization': 'Bearer ${authToken}',
        'Accept': 'application/json',
      },
      params: {},
      bodyType: BodyType.NONE,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class RandomListOfRecipeIdeasCall {
  Future<ApiCallResponse> call({
    String? withh = '',
    String? page = '1',
    String? authToken =
        'eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiIsImp0aSI6ImRhYzcxODFjZWVkYmFjNzc2M2E2ZjEzZTI2ZjQxZjQyNWZiZThhOTAzZWVmY2ZhMDQ5ZDExM2MzNjg1NTlmZDE2Y2U2OTcxMWE5MzVkOGMxIn0.eyJhdWQiOiIxIiwianRpIjoiZGFjNzE4MWNlZWRiYWM3NzYzYTZmMTNlMjZmNDFmNDI1ZmJlOGE5MDNlZWZjZmEwNDlkMTEzYzM2ODU1OWZkMTZjZTY5NzExYTkzNWQ4YzEiLCJpYXQiOjE3NTE5Njc1MjIsIm5iZiI6MTc1MTk2NzUyMiwiZXhwIjo0OTA3NjQxMTIxLCJzdWIiOiIzOTE2NSIsInNjb3BlcyI6WyIqIl19.WIspC7L75EVqfrc1-OVW2hE1lTXU2SOBTaZWfHjPcSp3KqN6pTshrek2u72BXyY-L1bMbWUuHFFnsw5xcz5z0iD_PLSa5lS-yAF0q5kgN64Lv_mHHYMPXkGkGOzc9McGNo5hYW-HoNVohNGXocrTqEJfT7M1y_NGHWWz71XCyvQnFo9BZJip7VeXiSCvtvYFRoFiOlMIkRaY8qqTssB3eHu6dOIF3GgvPeBd-Z8ev2SqiOSy0jwPEciMlWi0hHsy8HP0vCkJMJYgjlJjwpgAXjR8zxHYZt14E1q_kvh09jSuZ-W7l83SG3KzgYRppsCU41K3IAOjc40p-4o8UHIgIk2fVL2E_Sy4_pXwzdNp_AySEzPQxxTJmKllJ66WbJaz5M2RMkQIjgpVhFkYiV5q8TOwQ8_8Xy6QUcUDiq1dtZf1x2zUFwJvC0ICE9f2UdvBmWfMlbyk-MvSruDoCrux42_WSF9Ye-MlHvG5dZktBjqP30-fI1HedsCwNzgZxhx32PQXETn5aUAhqlNl91VPqnqfUGMRQ2-ik13vgF5H9KJaGjTJ_-rmhFPv17NFDKUx7PJv41_UVm5cgZjBTFln-mi9eIXRHl0WmRQQNCFYPnT58LcKVbijao2qVvh22TB-KKxsQSQO-mlw8ipUk44_U013wXk69g_Etsf4x4xuk8E',
    String? baseURL = 'https://dev-api.shae.ai',
    String? appToken =
        'egw9bnSf8TYwruUU0wlf0OAn689fgbEk5OKVFvhRnTu3vwSnheHuXD3N1iMi6RGzIcSAktKQGV1ndXJ4Nsp7FcUD2GndJ68dKoybchEF8HQ3rKoYmunZJIUe44hwryuP4Sr5Iecv3Hgi2zGmWryZCbHWpHg',
    String? version = 'v1',
  }) async {
    final baseUrl = RecipesGroup.getBaseUrl(
      authToken: authToken,
      baseURL: baseURL,
      appToken: appToken,
      version: version,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'Random List of Recipe ideas',
      apiUrl: '${baseUrl}/recipes',
      callType: ApiCallType.GET,
      headers: {
        'App': 'shae',
        'AppToken': '${appToken}',
        'Authorization': 'Bearer ${authToken}',
        'Accept': 'application/json',
      },
      params: {
        'with': withh,
        'response_mode': "flutterflow",
        'page': page,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  int? currentPage(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.current_page''',
      ));
  List? recipiesList(dynamic response) => getJsonField(
        response,
        r'''$.data''',
        true,
      ) as List?;
  List<int>? recipiesuserfav(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].user_fav''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
}

class GetIngredientsForASingleRecipeCall {
  Future<ApiCallResponse> call({
    int? id,
    String? authToken =
        'eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiIsImp0aSI6ImRhYzcxODFjZWVkYmFjNzc2M2E2ZjEzZTI2ZjQxZjQyNWZiZThhOTAzZWVmY2ZhMDQ5ZDExM2MzNjg1NTlmZDE2Y2U2OTcxMWE5MzVkOGMxIn0.eyJhdWQiOiIxIiwianRpIjoiZGFjNzE4MWNlZWRiYWM3NzYzYTZmMTNlMjZmNDFmNDI1ZmJlOGE5MDNlZWZjZmEwNDlkMTEzYzM2ODU1OWZkMTZjZTY5NzExYTkzNWQ4YzEiLCJpYXQiOjE3NTE5Njc1MjIsIm5iZiI6MTc1MTk2NzUyMiwiZXhwIjo0OTA3NjQxMTIxLCJzdWIiOiIzOTE2NSIsInNjb3BlcyI6WyIqIl19.WIspC7L75EVqfrc1-OVW2hE1lTXU2SOBTaZWfHjPcSp3KqN6pTshrek2u72BXyY-L1bMbWUuHFFnsw5xcz5z0iD_PLSa5lS-yAF0q5kgN64Lv_mHHYMPXkGkGOzc9McGNo5hYW-HoNVohNGXocrTqEJfT7M1y_NGHWWz71XCyvQnFo9BZJip7VeXiSCvtvYFRoFiOlMIkRaY8qqTssB3eHu6dOIF3GgvPeBd-Z8ev2SqiOSy0jwPEciMlWi0hHsy8HP0vCkJMJYgjlJjwpgAXjR8zxHYZt14E1q_kvh09jSuZ-W7l83SG3KzgYRppsCU41K3IAOjc40p-4o8UHIgIk2fVL2E_Sy4_pXwzdNp_AySEzPQxxTJmKllJ66WbJaz5M2RMkQIjgpVhFkYiV5q8TOwQ8_8Xy6QUcUDiq1dtZf1x2zUFwJvC0ICE9f2UdvBmWfMlbyk-MvSruDoCrux42_WSF9Ye-MlHvG5dZktBjqP30-fI1HedsCwNzgZxhx32PQXETn5aUAhqlNl91VPqnqfUGMRQ2-ik13vgF5H9KJaGjTJ_-rmhFPv17NFDKUx7PJv41_UVm5cgZjBTFln-mi9eIXRHl0WmRQQNCFYPnT58LcKVbijao2qVvh22TB-KKxsQSQO-mlw8ipUk44_U013wXk69g_Etsf4x4xuk8E',
    String? baseURL = 'https://dev-api.shae.ai',
    String? appToken =
        'egw9bnSf8TYwruUU0wlf0OAn689fgbEk5OKVFvhRnTu3vwSnheHuXD3N1iMi6RGzIcSAktKQGV1ndXJ4Nsp7FcUD2GndJ68dKoybchEF8HQ3rKoYmunZJIUe44hwryuP4Sr5Iecv3Hgi2zGmWryZCbHWpHg',
    String? version = 'v1',
  }) async {
    final baseUrl = RecipesGroup.getBaseUrl(
      authToken: authToken,
      baseURL: baseURL,
      appToken: appToken,
      version: version,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'Get Ingredients For A Single Recipe',
      apiUrl: '${baseUrl}/recipes/${id}/ingredients',
      callType: ApiCallType.GET,
      headers: {
        'App': 'shae',
        'AppToken': '${appToken}',
        'Authorization': 'Bearer ${authToken}',
        'Accept': 'application/json',
      },
      params: {
        'id': id,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  dynamic ingredientData(dynamic response) => getJsonField(
        response,
        r'''$''',
      );
}

class GetSingleRecipeCall {
  Future<ApiCallResponse> call({
    int? id,
    String? authToken =
        'eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiIsImp0aSI6ImRhYzcxODFjZWVkYmFjNzc2M2E2ZjEzZTI2ZjQxZjQyNWZiZThhOTAzZWVmY2ZhMDQ5ZDExM2MzNjg1NTlmZDE2Y2U2OTcxMWE5MzVkOGMxIn0.eyJhdWQiOiIxIiwianRpIjoiZGFjNzE4MWNlZWRiYWM3NzYzYTZmMTNlMjZmNDFmNDI1ZmJlOGE5MDNlZWZjZmEwNDlkMTEzYzM2ODU1OWZkMTZjZTY5NzExYTkzNWQ4YzEiLCJpYXQiOjE3NTE5Njc1MjIsIm5iZiI6MTc1MTk2NzUyMiwiZXhwIjo0OTA3NjQxMTIxLCJzdWIiOiIzOTE2NSIsInNjb3BlcyI6WyIqIl19.WIspC7L75EVqfrc1-OVW2hE1lTXU2SOBTaZWfHjPcSp3KqN6pTshrek2u72BXyY-L1bMbWUuHFFnsw5xcz5z0iD_PLSa5lS-yAF0q5kgN64Lv_mHHYMPXkGkGOzc9McGNo5hYW-HoNVohNGXocrTqEJfT7M1y_NGHWWz71XCyvQnFo9BZJip7VeXiSCvtvYFRoFiOlMIkRaY8qqTssB3eHu6dOIF3GgvPeBd-Z8ev2SqiOSy0jwPEciMlWi0hHsy8HP0vCkJMJYgjlJjwpgAXjR8zxHYZt14E1q_kvh09jSuZ-W7l83SG3KzgYRppsCU41K3IAOjc40p-4o8UHIgIk2fVL2E_Sy4_pXwzdNp_AySEzPQxxTJmKllJ66WbJaz5M2RMkQIjgpVhFkYiV5q8TOwQ8_8Xy6QUcUDiq1dtZf1x2zUFwJvC0ICE9f2UdvBmWfMlbyk-MvSruDoCrux42_WSF9Ye-MlHvG5dZktBjqP30-fI1HedsCwNzgZxhx32PQXETn5aUAhqlNl91VPqnqfUGMRQ2-ik13vgF5H9KJaGjTJ_-rmhFPv17NFDKUx7PJv41_UVm5cgZjBTFln-mi9eIXRHl0WmRQQNCFYPnT58LcKVbijao2qVvh22TB-KKxsQSQO-mlw8ipUk44_U013wXk69g_Etsf4x4xuk8E',
    String? baseURL = 'https://dev-api.shae.ai',
    String? appToken =
        'egw9bnSf8TYwruUU0wlf0OAn689fgbEk5OKVFvhRnTu3vwSnheHuXD3N1iMi6RGzIcSAktKQGV1ndXJ4Nsp7FcUD2GndJ68dKoybchEF8HQ3rKoYmunZJIUe44hwryuP4Sr5Iecv3Hgi2zGmWryZCbHWpHg',
    String? version = 'v1',
  }) async {
    final baseUrl = RecipesGroup.getBaseUrl(
      authToken: authToken,
      baseURL: baseURL,
      appToken: appToken,
      version: version,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'Get Single Recipe',
      apiUrl: '${baseUrl}/recipes/${id}',
      callType: ApiCallType.GET,
      headers: {
        'App': 'shae',
        'AppToken': '${appToken}',
        'Authorization': 'Bearer ${authToken}',
        'Accept': 'application/json',
      },
      params: {
        'id': id,
        'response_mode': "flutterflow",
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  int? recipeId(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.id''',
      ));
  String? recipeName(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.title''',
      ));
  List<String>? recipeImages(dynamic response) => (getJsonField(
        response,
        r'''$.images''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  int? recipePrepTime(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.prep_time''',
      ));
  int? recipeCookTime(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.cook_time''',
      ));
  dynamic recipesList(dynamic response) => getJsonField(
        response,
        r'''$''',
      );
  List<String>? instructionsM(dynamic response) => (getJsonField(
        response,
        r'''$.instructions.metric''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  int? salty(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.salty''',
      ));
  int? bitter(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.bitter''',
      ));
  int? sour(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.sour''',
      ));
  int? spicy(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.spicy''',
      ));
  int? sweet(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.sweet''',
      ));
  int? savoury(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.savory''',
      ));
}

class GetRecipeCall {
  Future<ApiCallResponse> call({
    int? page = 1,
    String? search = '',
    String? authToken =
        'eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiIsImp0aSI6ImRhYzcxODFjZWVkYmFjNzc2M2E2ZjEzZTI2ZjQxZjQyNWZiZThhOTAzZWVmY2ZhMDQ5ZDExM2MzNjg1NTlmZDE2Y2U2OTcxMWE5MzVkOGMxIn0.eyJhdWQiOiIxIiwianRpIjoiZGFjNzE4MWNlZWRiYWM3NzYzYTZmMTNlMjZmNDFmNDI1ZmJlOGE5MDNlZWZjZmEwNDlkMTEzYzM2ODU1OWZkMTZjZTY5NzExYTkzNWQ4YzEiLCJpYXQiOjE3NTE5Njc1MjIsIm5iZiI6MTc1MTk2NzUyMiwiZXhwIjo0OTA3NjQxMTIxLCJzdWIiOiIzOTE2NSIsInNjb3BlcyI6WyIqIl19.WIspC7L75EVqfrc1-OVW2hE1lTXU2SOBTaZWfHjPcSp3KqN6pTshrek2u72BXyY-L1bMbWUuHFFnsw5xcz5z0iD_PLSa5lS-yAF0q5kgN64Lv_mHHYMPXkGkGOzc9McGNo5hYW-HoNVohNGXocrTqEJfT7M1y_NGHWWz71XCyvQnFo9BZJip7VeXiSCvtvYFRoFiOlMIkRaY8qqTssB3eHu6dOIF3GgvPeBd-Z8ev2SqiOSy0jwPEciMlWi0hHsy8HP0vCkJMJYgjlJjwpgAXjR8zxHYZt14E1q_kvh09jSuZ-W7l83SG3KzgYRppsCU41K3IAOjc40p-4o8UHIgIk2fVL2E_Sy4_pXwzdNp_AySEzPQxxTJmKllJ66WbJaz5M2RMkQIjgpVhFkYiV5q8TOwQ8_8Xy6QUcUDiq1dtZf1x2zUFwJvC0ICE9f2UdvBmWfMlbyk-MvSruDoCrux42_WSF9Ye-MlHvG5dZktBjqP30-fI1HedsCwNzgZxhx32PQXETn5aUAhqlNl91VPqnqfUGMRQ2-ik13vgF5H9KJaGjTJ_-rmhFPv17NFDKUx7PJv41_UVm5cgZjBTFln-mi9eIXRHl0WmRQQNCFYPnT58LcKVbijao2qVvh22TB-KKxsQSQO-mlw8ipUk44_U013wXk69g_Etsf4x4xuk8E',
    String? baseURL = 'https://dev-api.shae.ai',
    String? appToken =
        'egw9bnSf8TYwruUU0wlf0OAn689fgbEk5OKVFvhRnTu3vwSnheHuXD3N1iMi6RGzIcSAktKQGV1ndXJ4Nsp7FcUD2GndJ68dKoybchEF8HQ3rKoYmunZJIUe44hwryuP4Sr5Iecv3Hgi2zGmWryZCbHWpHg',
    String? version = 'v1',
  }) async {
    final baseUrl = RecipesGroup.getBaseUrl(
      authToken: authToken,
      baseURL: baseURL,
      appToken: appToken,
      version: version,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'Get Recipe',
      apiUrl:
          '${baseUrl}/recipes?page=1&importance=10&response_mode=flutterflow',
      callType: ApiCallType.GET,
      headers: {
        'App': 'shae',
        'AppToken': '${appToken}',
        'Authorization': 'Bearer ${authToken}',
        'Accept': 'application/json',
      },
      params: {
        'page': page,
        'search': search,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List? foodRecipeList(dynamic response) => getJsonField(
        response,
        r'''$.data''',
        true,
      ) as List?;
  List? foodRecipeImageList(dynamic response) => getJsonField(
        response,
        r'''$.data[:].images''',
        true,
      ) as List?;
  List<int>? foodRecipeId(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].id''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<String>? foodRecipeTitle(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].title''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<int>? foodRecipePrepTime(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].prep_time''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<int>? foodRecipeCookTime(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].cook_time''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<int>? foodRecipeIngredientCount(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].ingredient_count''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<String>? foodRecipeImportanceText(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].importance_text''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<int>? foodRecipeImportanceVal(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].importance_val''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  List<String>? foodRecipeDescription(dynamic response) => (getJsonField(
        response,
        r'''$.data[:].description''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List? foodRecipeFavorites(dynamic response) => getJsonField(
        response,
        r'''$.data[:].user_fav''',
        true,
      ) as List?;
}

class GetSavedRecipeCall {
  Future<ApiCallResponse> call({
    String? authToken =
        'eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiIsImp0aSI6ImRhYzcxODFjZWVkYmFjNzc2M2E2ZjEzZTI2ZjQxZjQyNWZiZThhOTAzZWVmY2ZhMDQ5ZDExM2MzNjg1NTlmZDE2Y2U2OTcxMWE5MzVkOGMxIn0.eyJhdWQiOiIxIiwianRpIjoiZGFjNzE4MWNlZWRiYWM3NzYzYTZmMTNlMjZmNDFmNDI1ZmJlOGE5MDNlZWZjZmEwNDlkMTEzYzM2ODU1OWZkMTZjZTY5NzExYTkzNWQ4YzEiLCJpYXQiOjE3NTE5Njc1MjIsIm5iZiI6MTc1MTk2NzUyMiwiZXhwIjo0OTA3NjQxMTIxLCJzdWIiOiIzOTE2NSIsInNjb3BlcyI6WyIqIl19.WIspC7L75EVqfrc1-OVW2hE1lTXU2SOBTaZWfHjPcSp3KqN6pTshrek2u72BXyY-L1bMbWUuHFFnsw5xcz5z0iD_PLSa5lS-yAF0q5kgN64Lv_mHHYMPXkGkGOzc9McGNo5hYW-HoNVohNGXocrTqEJfT7M1y_NGHWWz71XCyvQnFo9BZJip7VeXiSCvtvYFRoFiOlMIkRaY8qqTssB3eHu6dOIF3GgvPeBd-Z8ev2SqiOSy0jwPEciMlWi0hHsy8HP0vCkJMJYgjlJjwpgAXjR8zxHYZt14E1q_kvh09jSuZ-W7l83SG3KzgYRppsCU41K3IAOjc40p-4o8UHIgIk2fVL2E_Sy4_pXwzdNp_AySEzPQxxTJmKllJ66WbJaz5M2RMkQIjgpVhFkYiV5q8TOwQ8_8Xy6QUcUDiq1dtZf1x2zUFwJvC0ICE9f2UdvBmWfMlbyk-MvSruDoCrux42_WSF9Ye-MlHvG5dZktBjqP30-fI1HedsCwNzgZxhx32PQXETn5aUAhqlNl91VPqnqfUGMRQ2-ik13vgF5H9KJaGjTJ_-rmhFPv17NFDKUx7PJv41_UVm5cgZjBTFln-mi9eIXRHl0WmRQQNCFYPnT58LcKVbijao2qVvh22TB-KKxsQSQO-mlw8ipUk44_U013wXk69g_Etsf4x4xuk8E',
    String? baseURL = 'https://dev-api.shae.ai',
    String? appToken =
        'egw9bnSf8TYwruUU0wlf0OAn689fgbEk5OKVFvhRnTu3vwSnheHuXD3N1iMi6RGzIcSAktKQGV1ndXJ4Nsp7FcUD2GndJ68dKoybchEF8HQ3rKoYmunZJIUe44hwryuP4Sr5Iecv3Hgi2zGmWryZCbHWpHg',
    String? version = 'v1',
  }) async {
    final baseUrl = RecipesGroup.getBaseUrl(
      authToken: authToken,
      baseURL: baseURL,
      appToken: appToken,
      version: version,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'Get Saved Recipe',
      apiUrl: '${baseUrl}/recipes?page=1&saved=1&response_mode=flutterflow',
      callType: ApiCallType.GET,
      headers: {
        'App': 'shae',
        'AppToken': '${appToken}',
        'Authorization': 'Bearer ${authToken}',
        'Accept': 'application/json',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List? favouritesRecipeList(dynamic response) => getJsonField(
        response,
        r'''$.data''',
        true,
      ) as List?;
}

class GetFavoritesRecipeCall {
  Future<ApiCallResponse> call({
    String? authToken =
        'eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiIsImp0aSI6ImRhYzcxODFjZWVkYmFjNzc2M2E2ZjEzZTI2ZjQxZjQyNWZiZThhOTAzZWVmY2ZhMDQ5ZDExM2MzNjg1NTlmZDE2Y2U2OTcxMWE5MzVkOGMxIn0.eyJhdWQiOiIxIiwianRpIjoiZGFjNzE4MWNlZWRiYWM3NzYzYTZmMTNlMjZmNDFmNDI1ZmJlOGE5MDNlZWZjZmEwNDlkMTEzYzM2ODU1OWZkMTZjZTY5NzExYTkzNWQ4YzEiLCJpYXQiOjE3NTE5Njc1MjIsIm5iZiI6MTc1MTk2NzUyMiwiZXhwIjo0OTA3NjQxMTIxLCJzdWIiOiIzOTE2NSIsInNjb3BlcyI6WyIqIl19.WIspC7L75EVqfrc1-OVW2hE1lTXU2SOBTaZWfHjPcSp3KqN6pTshrek2u72BXyY-L1bMbWUuHFFnsw5xcz5z0iD_PLSa5lS-yAF0q5kgN64Lv_mHHYMPXkGkGOzc9McGNo5hYW-HoNVohNGXocrTqEJfT7M1y_NGHWWz71XCyvQnFo9BZJip7VeXiSCvtvYFRoFiOlMIkRaY8qqTssB3eHu6dOIF3GgvPeBd-Z8ev2SqiOSy0jwPEciMlWi0hHsy8HP0vCkJMJYgjlJjwpgAXjR8zxHYZt14E1q_kvh09jSuZ-W7l83SG3KzgYRppsCU41K3IAOjc40p-4o8UHIgIk2fVL2E_Sy4_pXwzdNp_AySEzPQxxTJmKllJ66WbJaz5M2RMkQIjgpVhFkYiV5q8TOwQ8_8Xy6QUcUDiq1dtZf1x2zUFwJvC0ICE9f2UdvBmWfMlbyk-MvSruDoCrux42_WSF9Ye-MlHvG5dZktBjqP30-fI1HedsCwNzgZxhx32PQXETn5aUAhqlNl91VPqnqfUGMRQ2-ik13vgF5H9KJaGjTJ_-rmhFPv17NFDKUx7PJv41_UVm5cgZjBTFln-mi9eIXRHl0WmRQQNCFYPnT58LcKVbijao2qVvh22TB-KKxsQSQO-mlw8ipUk44_U013wXk69g_Etsf4x4xuk8E',
    String? baseURL = 'https://dev-api.shae.ai',
    String? appToken =
        'egw9bnSf8TYwruUU0wlf0OAn689fgbEk5OKVFvhRnTu3vwSnheHuXD3N1iMi6RGzIcSAktKQGV1ndXJ4Nsp7FcUD2GndJ68dKoybchEF8HQ3rKoYmunZJIUe44hwryuP4Sr5Iecv3Hgi2zGmWryZCbHWpHg',
    String? version = 'v1',
  }) async {
    final baseUrl = RecipesGroup.getBaseUrl(
      authToken: authToken,
      baseURL: baseURL,
      appToken: appToken,
      version: version,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'Get Favorites Recipe ',
      apiUrl: '${baseUrl}/recipes?page=1&favorite=1&response_mode=flutterflow',
      callType: ApiCallType.GET,
      headers: {
        'App': 'shae',
        'AppToken': '${appToken}',
        'Authorization': 'Bearer ${authToken}',
        'Accept': 'application/json',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List? favouritesRecipeList(dynamic response) => getJsonField(
        response,
        r'''$.data''',
        true,
      ) as List?;
}

/// End Recipes Group Code

/// Start Food Diary Group Code

class FoodDiaryGroup {
  static String getBaseUrl({
    String? authToken =
        'eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiIsImp0aSI6ImRhYzcxODFjZWVkYmFjNzc2M2E2ZjEzZTI2ZjQxZjQyNWZiZThhOTAzZWVmY2ZhMDQ5ZDExM2MzNjg1NTlmZDE2Y2U2OTcxMWE5MzVkOGMxIn0.eyJhdWQiOiIxIiwianRpIjoiZGFjNzE4MWNlZWRiYWM3NzYzYTZmMTNlMjZmNDFmNDI1ZmJlOGE5MDNlZWZjZmEwNDlkMTEzYzM2ODU1OWZkMTZjZTY5NzExYTkzNWQ4YzEiLCJpYXQiOjE3NTE5Njc1MjIsIm5iZiI6MTc1MTk2NzUyMiwiZXhwIjo0OTA3NjQxMTIxLCJzdWIiOiIzOTE2NSIsInNjb3BlcyI6WyIqIl19.WIspC7L75EVqfrc1-OVW2hE1lTXU2SOBTaZWfHjPcSp3KqN6pTshrek2u72BXyY-L1bMbWUuHFFnsw5xcz5z0iD_PLSa5lS-yAF0q5kgN64Lv_mHHYMPXkGkGOzc9McGNo5hYW-HoNVohNGXocrTqEJfT7M1y_NGHWWz71XCyvQnFo9BZJip7VeXiSCvtvYFRoFiOlMIkRaY8qqTssB3eHu6dOIF3GgvPeBd-Z8ev2SqiOSy0jwPEciMlWi0hHsy8HP0vCkJMJYgjlJjwpgAXjR8zxHYZt14E1q_kvh09jSuZ-W7l83SG3KzgYRppsCU41K3IAOjc40p-4o8UHIgIk2fVL2E_Sy4_pXwzdNp_AySEzPQxxTJmKllJ66WbJaz5M2RMkQIjgpVhFkYiV5q8TOwQ8_8Xy6QUcUDiq1dtZf1x2zUFwJvC0ICE9f2UdvBmWfMlbyk-MvSruDoCrux42_WSF9Ye-MlHvG5dZktBjqP30-fI1HedsCwNzgZxhx32PQXETn5aUAhqlNl91VPqnqfUGMRQ2-ik13vgF5H9KJaGjTJ_-rmhFPv17NFDKUx7PJv41_UVm5cgZjBTFln-mi9eIXRHl0WmRQQNCFYPnT58LcKVbijao2qVvh22TB-KKxsQSQO-mlw8ipUk44_U013wXk69g_Etsf4x4xuk8E',
    String? baseURL = 'https://dev-api.shae.ai',
    String? appToken =
        'egw9bnSf8TYwruUU0wlf0OAn689fgbEk5OKVFvhRnTu3vwSnheHuXD3N1iMi6RGzIcSAktKQGV1ndXJ4Nsp7FcUD2GndJ68dKoybchEF8HQ3rKoYmunZJIUe44hwryuP4Sr5Iecv3Hgi2zGmWryZCbHWpHg',
    String? version = 'v1',
  }) =>
      '${baseURL}/${version}';
  static Map<String, String> headers = {
    'Accept': 'application/json',
    'AppToken': '[appToken]',
    'App': 'shae',
    'Authorization': 'Bearer [authToken]',
  };
  static GetFoodDiaryHistoryCall getFoodDiaryHistoryCall =
      GetFoodDiaryHistoryCall();
  static GetFoodDiaryEntryCall getFoodDiaryEntryCall = GetFoodDiaryEntryCall();
  static GetFoodDairyStatsMacroCall getFoodDairyStatsMacroCall =
      GetFoodDairyStatsMacroCall();
  static CreateFoodDiaryForADayCall createFoodDiaryForADayCall =
      CreateFoodDiaryForADayCall();
  static GetFoodDiaryPreferencesCall getFoodDiaryPreferencesCall =
      GetFoodDiaryPreferencesCall();
  static DeleteFoodDiaryPreferenceCall deleteFoodDiaryPreferenceCall =
      DeleteFoodDiaryPreferenceCall();
  static DeleteFoodDiaryPerDayCall deleteFoodDiaryPerDayCall =
      DeleteFoodDiaryPerDayCall();
  static GETFoodDiariesForADayCall gETFoodDiariesForADayCall =
      GETFoodDiariesForADayCall();
  static CreateFoodDiaryPreferenceCall createFoodDiaryPreferenceCall =
      CreateFoodDiaryPreferenceCall();
  static GetFoodDiaryCaloriesCall getFoodDiaryCaloriesCall =
      GetFoodDiaryCaloriesCall();
  static GetFoodDiaryChronoCall getFoodDiaryChronoCall =
      GetFoodDiaryChronoCall();
  static GetFoodDiaryRatingsCall getFoodDiaryRatingsCall =
      GetFoodDiaryRatingsCall();
  static UpdateFoodDiaryCall updateFoodDiaryCall = UpdateFoodDiaryCall();
  static GetFoodDiaryFoodRatingsCall getFoodDiaryFoodRatingsCall =
      GetFoodDiaryFoodRatingsCall();
  static CreateFoodDiaryEntryCall createFoodDiaryEntryCall =
      CreateFoodDiaryEntryCall();
  static UpdateFoodDiaryEntryCall updateFoodDiaryEntryCall =
      UpdateFoodDiaryEntryCall();
  static DeleteFoodDiaryEntryCall deleteFoodDiaryEntryCall =
      DeleteFoodDiaryEntryCall();
  static GetFoodDiaryStatsMicroCall getFoodDiaryStatsMicroCall =
      GetFoodDiaryStatsMicroCall();
  static GetWaterIntakePerDateCall getWaterIntakePerDateCall =
      GetWaterIntakePerDateCall();
  static UpdateWaterIntakePerDateCall updateWaterIntakePerDateCall =
      UpdateWaterIntakePerDateCall();
  static ListFoodDiaryPerDateCall listFoodDiaryPerDateCall =
      ListFoodDiaryPerDateCall();
  static GetUserDiaryGoalsCall getUserDiaryGoalsCall = GetUserDiaryGoalsCall();
}

class GetFoodDiaryHistoryCall {
  Future<ApiCallResponse> call({
    int? page,
    String? authToken =
        'eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiIsImp0aSI6ImRhYzcxODFjZWVkYmFjNzc2M2E2ZjEzZTI2ZjQxZjQyNWZiZThhOTAzZWVmY2ZhMDQ5ZDExM2MzNjg1NTlmZDE2Y2U2OTcxMWE5MzVkOGMxIn0.eyJhdWQiOiIxIiwianRpIjoiZGFjNzE4MWNlZWRiYWM3NzYzYTZmMTNlMjZmNDFmNDI1ZmJlOGE5MDNlZWZjZmEwNDlkMTEzYzM2ODU1OWZkMTZjZTY5NzExYTkzNWQ4YzEiLCJpYXQiOjE3NTE5Njc1MjIsIm5iZiI6MTc1MTk2NzUyMiwiZXhwIjo0OTA3NjQxMTIxLCJzdWIiOiIzOTE2NSIsInNjb3BlcyI6WyIqIl19.WIspC7L75EVqfrc1-OVW2hE1lTXU2SOBTaZWfHjPcSp3KqN6pTshrek2u72BXyY-L1bMbWUuHFFnsw5xcz5z0iD_PLSa5lS-yAF0q5kgN64Lv_mHHYMPXkGkGOzc9McGNo5hYW-HoNVohNGXocrTqEJfT7M1y_NGHWWz71XCyvQnFo9BZJip7VeXiSCvtvYFRoFiOlMIkRaY8qqTssB3eHu6dOIF3GgvPeBd-Z8ev2SqiOSy0jwPEciMlWi0hHsy8HP0vCkJMJYgjlJjwpgAXjR8zxHYZt14E1q_kvh09jSuZ-W7l83SG3KzgYRppsCU41K3IAOjc40p-4o8UHIgIk2fVL2E_Sy4_pXwzdNp_AySEzPQxxTJmKllJ66WbJaz5M2RMkQIjgpVhFkYiV5q8TOwQ8_8Xy6QUcUDiq1dtZf1x2zUFwJvC0ICE9f2UdvBmWfMlbyk-MvSruDoCrux42_WSF9Ye-MlHvG5dZktBjqP30-fI1HedsCwNzgZxhx32PQXETn5aUAhqlNl91VPqnqfUGMRQ2-ik13vgF5H9KJaGjTJ_-rmhFPv17NFDKUx7PJv41_UVm5cgZjBTFln-mi9eIXRHl0WmRQQNCFYPnT58LcKVbijao2qVvh22TB-KKxsQSQO-mlw8ipUk44_U013wXk69g_Etsf4x4xuk8E',
    String? baseURL = 'https://dev-api.shae.ai',
    String? appToken =
        'egw9bnSf8TYwruUU0wlf0OAn689fgbEk5OKVFvhRnTu3vwSnheHuXD3N1iMi6RGzIcSAktKQGV1ndXJ4Nsp7FcUD2GndJ68dKoybchEF8HQ3rKoYmunZJIUe44hwryuP4Sr5Iecv3Hgi2zGmWryZCbHWpHg',
    String? version = 'v1',
  }) async {
    final baseUrl = FoodDiaryGroup.getBaseUrl(
      authToken: authToken,
      baseURL: baseURL,
      appToken: appToken,
      version: version,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'Get Food Diary History',
      apiUrl: '${baseUrl}/food/diary/history',
      callType: ApiCallType.GET,
      headers: {
        'Accept': 'application/json',
        'AppToken': '${appToken}',
        'App': 'shae',
        'Authorization': 'Bearer ${authToken}',
        'Accept': 'application/json',
      },
      params: {
        'page': page,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List? foodDiaryList(dynamic response) => getJsonField(
        response,
        r'''$.data''',
        true,
      ) as List?;
  LinksStruct? links(dynamic response) => LinksStruct.maybeFromMap(getJsonField(
        response,
        r'''$.links''',
      ));
  MetaStruct? meta(dynamic response) => MetaStruct.maybeFromMap(getJsonField(
        response,
        r'''$.meta''',
      ));
}

class GetFoodDiaryEntryCall {
  Future<ApiCallResponse> call({
    int? userFoodDiary,
    int? userFoodDiaryEntry,
    String? authToken =
        'eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiIsImp0aSI6ImRhYzcxODFjZWVkYmFjNzc2M2E2ZjEzZTI2ZjQxZjQyNWZiZThhOTAzZWVmY2ZhMDQ5ZDExM2MzNjg1NTlmZDE2Y2U2OTcxMWE5MzVkOGMxIn0.eyJhdWQiOiIxIiwianRpIjoiZGFjNzE4MWNlZWRiYWM3NzYzYTZmMTNlMjZmNDFmNDI1ZmJlOGE5MDNlZWZjZmEwNDlkMTEzYzM2ODU1OWZkMTZjZTY5NzExYTkzNWQ4YzEiLCJpYXQiOjE3NTE5Njc1MjIsIm5iZiI6MTc1MTk2NzUyMiwiZXhwIjo0OTA3NjQxMTIxLCJzdWIiOiIzOTE2NSIsInNjb3BlcyI6WyIqIl19.WIspC7L75EVqfrc1-OVW2hE1lTXU2SOBTaZWfHjPcSp3KqN6pTshrek2u72BXyY-L1bMbWUuHFFnsw5xcz5z0iD_PLSa5lS-yAF0q5kgN64Lv_mHHYMPXkGkGOzc9McGNo5hYW-HoNVohNGXocrTqEJfT7M1y_NGHWWz71XCyvQnFo9BZJip7VeXiSCvtvYFRoFiOlMIkRaY8qqTssB3eHu6dOIF3GgvPeBd-Z8ev2SqiOSy0jwPEciMlWi0hHsy8HP0vCkJMJYgjlJjwpgAXjR8zxHYZt14E1q_kvh09jSuZ-W7l83SG3KzgYRppsCU41K3IAOjc40p-4o8UHIgIk2fVL2E_Sy4_pXwzdNp_AySEzPQxxTJmKllJ66WbJaz5M2RMkQIjgpVhFkYiV5q8TOwQ8_8Xy6QUcUDiq1dtZf1x2zUFwJvC0ICE9f2UdvBmWfMlbyk-MvSruDoCrux42_WSF9Ye-MlHvG5dZktBjqP30-fI1HedsCwNzgZxhx32PQXETn5aUAhqlNl91VPqnqfUGMRQ2-ik13vgF5H9KJaGjTJ_-rmhFPv17NFDKUx7PJv41_UVm5cgZjBTFln-mi9eIXRHl0WmRQQNCFYPnT58LcKVbijao2qVvh22TB-KKxsQSQO-mlw8ipUk44_U013wXk69g_Etsf4x4xuk8E',
    String? baseURL = 'https://dev-api.shae.ai',
    String? appToken =
        'egw9bnSf8TYwruUU0wlf0OAn689fgbEk5OKVFvhRnTu3vwSnheHuXD3N1iMi6RGzIcSAktKQGV1ndXJ4Nsp7FcUD2GndJ68dKoybchEF8HQ3rKoYmunZJIUe44hwryuP4Sr5Iecv3Hgi2zGmWryZCbHWpHg',
    String? version = 'v1',
  }) async {
    final baseUrl = FoodDiaryGroup.getBaseUrl(
      authToken: authToken,
      baseURL: baseURL,
      appToken: appToken,
      version: version,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'Get Food Diary Entry',
      apiUrl:
          '${baseUrl}/food/diary/${userFoodDiary}/entry/${userFoodDiaryEntry}',
      callType: ApiCallType.GET,
      headers: {
        'Accept': 'application/json',
        'AppToken': '${appToken}',
        'App': 'shae',
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class GetFoodDairyStatsMacroCall {
  Future<ApiCallResponse> call({
    String? fromDate = '',
    String? toDate = '',
    String? authToken =
        'eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiIsImp0aSI6ImRhYzcxODFjZWVkYmFjNzc2M2E2ZjEzZTI2ZjQxZjQyNWZiZThhOTAzZWVmY2ZhMDQ5ZDExM2MzNjg1NTlmZDE2Y2U2OTcxMWE5MzVkOGMxIn0.eyJhdWQiOiIxIiwianRpIjoiZGFjNzE4MWNlZWRiYWM3NzYzYTZmMTNlMjZmNDFmNDI1ZmJlOGE5MDNlZWZjZmEwNDlkMTEzYzM2ODU1OWZkMTZjZTY5NzExYTkzNWQ4YzEiLCJpYXQiOjE3NTE5Njc1MjIsIm5iZiI6MTc1MTk2NzUyMiwiZXhwIjo0OTA3NjQxMTIxLCJzdWIiOiIzOTE2NSIsInNjb3BlcyI6WyIqIl19.WIspC7L75EVqfrc1-OVW2hE1lTXU2SOBTaZWfHjPcSp3KqN6pTshrek2u72BXyY-L1bMbWUuHFFnsw5xcz5z0iD_PLSa5lS-yAF0q5kgN64Lv_mHHYMPXkGkGOzc9McGNo5hYW-HoNVohNGXocrTqEJfT7M1y_NGHWWz71XCyvQnFo9BZJip7VeXiSCvtvYFRoFiOlMIkRaY8qqTssB3eHu6dOIF3GgvPeBd-Z8ev2SqiOSy0jwPEciMlWi0hHsy8HP0vCkJMJYgjlJjwpgAXjR8zxHYZt14E1q_kvh09jSuZ-W7l83SG3KzgYRppsCU41K3IAOjc40p-4o8UHIgIk2fVL2E_Sy4_pXwzdNp_AySEzPQxxTJmKllJ66WbJaz5M2RMkQIjgpVhFkYiV5q8TOwQ8_8Xy6QUcUDiq1dtZf1x2zUFwJvC0ICE9f2UdvBmWfMlbyk-MvSruDoCrux42_WSF9Ye-MlHvG5dZktBjqP30-fI1HedsCwNzgZxhx32PQXETn5aUAhqlNl91VPqnqfUGMRQ2-ik13vgF5H9KJaGjTJ_-rmhFPv17NFDKUx7PJv41_UVm5cgZjBTFln-mi9eIXRHl0WmRQQNCFYPnT58LcKVbijao2qVvh22TB-KKxsQSQO-mlw8ipUk44_U013wXk69g_Etsf4x4xuk8E',
    String? baseURL = 'https://dev-api.shae.ai',
    String? appToken =
        'egw9bnSf8TYwruUU0wlf0OAn689fgbEk5OKVFvhRnTu3vwSnheHuXD3N1iMi6RGzIcSAktKQGV1ndXJ4Nsp7FcUD2GndJ68dKoybchEF8HQ3rKoYmunZJIUe44hwryuP4Sr5Iecv3Hgi2zGmWryZCbHWpHg',
    String? version = 'v1',
  }) async {
    final baseUrl = FoodDiaryGroup.getBaseUrl(
      authToken: authToken,
      baseURL: baseURL,
      appToken: appToken,
      version: version,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'Get Food Dairy Stats Macro',
      apiUrl: '${baseUrl}/food/diary/stats/nutrients/macro',
      callType: ApiCallType.GET,
      headers: {
        'Accept': 'application/json',
        'AppToken': '${appToken}',
        'App': 'shae',
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'from_date': fromDate,
        'to_date': toDate,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  dynamic allObjects(dynamic response) => getJsonField(
        response,
        r'''$[*]''',
      );
}

class CreateFoodDiaryForADayCall {
  Future<ApiCallResponse> call({
    int? mealtypeId,
    String? entryDate = '',
    dynamic foodsJson,
    String? authToken =
        'eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiIsImp0aSI6ImRhYzcxODFjZWVkYmFjNzc2M2E2ZjEzZTI2ZjQxZjQyNWZiZThhOTAzZWVmY2ZhMDQ5ZDExM2MzNjg1NTlmZDE2Y2U2OTcxMWE5MzVkOGMxIn0.eyJhdWQiOiIxIiwianRpIjoiZGFjNzE4MWNlZWRiYWM3NzYzYTZmMTNlMjZmNDFmNDI1ZmJlOGE5MDNlZWZjZmEwNDlkMTEzYzM2ODU1OWZkMTZjZTY5NzExYTkzNWQ4YzEiLCJpYXQiOjE3NTE5Njc1MjIsIm5iZiI6MTc1MTk2NzUyMiwiZXhwIjo0OTA3NjQxMTIxLCJzdWIiOiIzOTE2NSIsInNjb3BlcyI6WyIqIl19.WIspC7L75EVqfrc1-OVW2hE1lTXU2SOBTaZWfHjPcSp3KqN6pTshrek2u72BXyY-L1bMbWUuHFFnsw5xcz5z0iD_PLSa5lS-yAF0q5kgN64Lv_mHHYMPXkGkGOzc9McGNo5hYW-HoNVohNGXocrTqEJfT7M1y_NGHWWz71XCyvQnFo9BZJip7VeXiSCvtvYFRoFiOlMIkRaY8qqTssB3eHu6dOIF3GgvPeBd-Z8ev2SqiOSy0jwPEciMlWi0hHsy8HP0vCkJMJYgjlJjwpgAXjR8zxHYZt14E1q_kvh09jSuZ-W7l83SG3KzgYRppsCU41K3IAOjc40p-4o8UHIgIk2fVL2E_Sy4_pXwzdNp_AySEzPQxxTJmKllJ66WbJaz5M2RMkQIjgpVhFkYiV5q8TOwQ8_8Xy6QUcUDiq1dtZf1x2zUFwJvC0ICE9f2UdvBmWfMlbyk-MvSruDoCrux42_WSF9Ye-MlHvG5dZktBjqP30-fI1HedsCwNzgZxhx32PQXETn5aUAhqlNl91VPqnqfUGMRQ2-ik13vgF5H9KJaGjTJ_-rmhFPv17NFDKUx7PJv41_UVm5cgZjBTFln-mi9eIXRHl0WmRQQNCFYPnT58LcKVbijao2qVvh22TB-KKxsQSQO-mlw8ipUk44_U013wXk69g_Etsf4x4xuk8E',
    String? baseURL = 'https://dev-api.shae.ai',
    String? appToken =
        'egw9bnSf8TYwruUU0wlf0OAn689fgbEk5OKVFvhRnTu3vwSnheHuXD3N1iMi6RGzIcSAktKQGV1ndXJ4Nsp7FcUD2GndJ68dKoybchEF8HQ3rKoYmunZJIUe44hwryuP4Sr5Iecv3Hgi2zGmWryZCbHWpHg',
    String? version = 'v1',
  }) async {
    final baseUrl = FoodDiaryGroup.getBaseUrl(
      authToken: authToken,
      baseURL: baseURL,
      appToken: appToken,
      version: version,
    );

    final foods = _serializeJson(foodsJson);
    final ffApiRequestBody = '''
{
  "mealtype_id": ${mealtypeId},
  "entry_date": "${escapeStringForJson(entryDate)}",
  "foods": ${foods}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Create Food Diary For a Day',
      apiUrl: '${baseUrl}/food/diary',
      callType: ApiCallType.POST,
      headers: {
        'Accept': 'application/json',
        'AppToken': '${appToken}',
        'App': 'shae',
        'Authorization': 'Bearer ${authToken}',
        'Content-Type': 'application/x-www-form-urlencoded',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class GetFoodDiaryPreferencesCall {
  Future<ApiCallResponse> call({
    String? authToken =
        'eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiIsImp0aSI6ImRhYzcxODFjZWVkYmFjNzc2M2E2ZjEzZTI2ZjQxZjQyNWZiZThhOTAzZWVmY2ZhMDQ5ZDExM2MzNjg1NTlmZDE2Y2U2OTcxMWE5MzVkOGMxIn0.eyJhdWQiOiIxIiwianRpIjoiZGFjNzE4MWNlZWRiYWM3NzYzYTZmMTNlMjZmNDFmNDI1ZmJlOGE5MDNlZWZjZmEwNDlkMTEzYzM2ODU1OWZkMTZjZTY5NzExYTkzNWQ4YzEiLCJpYXQiOjE3NTE5Njc1MjIsIm5iZiI6MTc1MTk2NzUyMiwiZXhwIjo0OTA3NjQxMTIxLCJzdWIiOiIzOTE2NSIsInNjb3BlcyI6WyIqIl19.WIspC7L75EVqfrc1-OVW2hE1lTXU2SOBTaZWfHjPcSp3KqN6pTshrek2u72BXyY-L1bMbWUuHFFnsw5xcz5z0iD_PLSa5lS-yAF0q5kgN64Lv_mHHYMPXkGkGOzc9McGNo5hYW-HoNVohNGXocrTqEJfT7M1y_NGHWWz71XCyvQnFo9BZJip7VeXiSCvtvYFRoFiOlMIkRaY8qqTssB3eHu6dOIF3GgvPeBd-Z8ev2SqiOSy0jwPEciMlWi0hHsy8HP0vCkJMJYgjlJjwpgAXjR8zxHYZt14E1q_kvh09jSuZ-W7l83SG3KzgYRppsCU41K3IAOjc40p-4o8UHIgIk2fVL2E_Sy4_pXwzdNp_AySEzPQxxTJmKllJ66WbJaz5M2RMkQIjgpVhFkYiV5q8TOwQ8_8Xy6QUcUDiq1dtZf1x2zUFwJvC0ICE9f2UdvBmWfMlbyk-MvSruDoCrux42_WSF9Ye-MlHvG5dZktBjqP30-fI1HedsCwNzgZxhx32PQXETn5aUAhqlNl91VPqnqfUGMRQ2-ik13vgF5H9KJaGjTJ_-rmhFPv17NFDKUx7PJv41_UVm5cgZjBTFln-mi9eIXRHl0WmRQQNCFYPnT58LcKVbijao2qVvh22TB-KKxsQSQO-mlw8ipUk44_U013wXk69g_Etsf4x4xuk8E',
    String? baseURL = 'https://dev-api.shae.ai',
    String? appToken =
        'egw9bnSf8TYwruUU0wlf0OAn689fgbEk5OKVFvhRnTu3vwSnheHuXD3N1iMi6RGzIcSAktKQGV1ndXJ4Nsp7FcUD2GndJ68dKoybchEF8HQ3rKoYmunZJIUe44hwryuP4Sr5Iecv3Hgi2zGmWryZCbHWpHg',
    String? version = 'v1',
  }) async {
    final baseUrl = FoodDiaryGroup.getBaseUrl(
      authToken: authToken,
      baseURL: baseURL,
      appToken: appToken,
      version: version,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'Get Food Diary Preferences',
      apiUrl: '${baseUrl}/food/diary/meal/pref',
      callType: ApiCallType.GET,
      headers: {
        'Accept': 'application/json',
        'AppToken': '${appToken}',
        'App': 'shae',
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class DeleteFoodDiaryPreferenceCall {
  Future<ApiCallResponse> call({
    int? id,
    String? authToken =
        'eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiIsImp0aSI6ImRhYzcxODFjZWVkYmFjNzc2M2E2ZjEzZTI2ZjQxZjQyNWZiZThhOTAzZWVmY2ZhMDQ5ZDExM2MzNjg1NTlmZDE2Y2U2OTcxMWE5MzVkOGMxIn0.eyJhdWQiOiIxIiwianRpIjoiZGFjNzE4MWNlZWRiYWM3NzYzYTZmMTNlMjZmNDFmNDI1ZmJlOGE5MDNlZWZjZmEwNDlkMTEzYzM2ODU1OWZkMTZjZTY5NzExYTkzNWQ4YzEiLCJpYXQiOjE3NTE5Njc1MjIsIm5iZiI6MTc1MTk2NzUyMiwiZXhwIjo0OTA3NjQxMTIxLCJzdWIiOiIzOTE2NSIsInNjb3BlcyI6WyIqIl19.WIspC7L75EVqfrc1-OVW2hE1lTXU2SOBTaZWfHjPcSp3KqN6pTshrek2u72BXyY-L1bMbWUuHFFnsw5xcz5z0iD_PLSa5lS-yAF0q5kgN64Lv_mHHYMPXkGkGOzc9McGNo5hYW-HoNVohNGXocrTqEJfT7M1y_NGHWWz71XCyvQnFo9BZJip7VeXiSCvtvYFRoFiOlMIkRaY8qqTssB3eHu6dOIF3GgvPeBd-Z8ev2SqiOSy0jwPEciMlWi0hHsy8HP0vCkJMJYgjlJjwpgAXjR8zxHYZt14E1q_kvh09jSuZ-W7l83SG3KzgYRppsCU41K3IAOjc40p-4o8UHIgIk2fVL2E_Sy4_pXwzdNp_AySEzPQxxTJmKllJ66WbJaz5M2RMkQIjgpVhFkYiV5q8TOwQ8_8Xy6QUcUDiq1dtZf1x2zUFwJvC0ICE9f2UdvBmWfMlbyk-MvSruDoCrux42_WSF9Ye-MlHvG5dZktBjqP30-fI1HedsCwNzgZxhx32PQXETn5aUAhqlNl91VPqnqfUGMRQ2-ik13vgF5H9KJaGjTJ_-rmhFPv17NFDKUx7PJv41_UVm5cgZjBTFln-mi9eIXRHl0WmRQQNCFYPnT58LcKVbijao2qVvh22TB-KKxsQSQO-mlw8ipUk44_U013wXk69g_Etsf4x4xuk8E',
    String? baseURL = 'https://dev-api.shae.ai',
    String? appToken =
        'egw9bnSf8TYwruUU0wlf0OAn689fgbEk5OKVFvhRnTu3vwSnheHuXD3N1iMi6RGzIcSAktKQGV1ndXJ4Nsp7FcUD2GndJ68dKoybchEF8HQ3rKoYmunZJIUe44hwryuP4Sr5Iecv3Hgi2zGmWryZCbHWpHg',
    String? version = 'v1',
  }) async {
    final baseUrl = FoodDiaryGroup.getBaseUrl(
      authToken: authToken,
      baseURL: baseURL,
      appToken: appToken,
      version: version,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'Delete Food Diary Preference',
      apiUrl: '${baseUrl}/food/diary/meal/pref',
      callType: ApiCallType.DELETE,
      headers: {
        'Accept': 'application/json',
        'AppToken': '${appToken}',
        'App': 'shae',
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'id': id,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class DeleteFoodDiaryPerDayCall {
  Future<ApiCallResponse> call({
    int? userFoodDiary,
    String? authToken =
        'eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiIsImp0aSI6ImRhYzcxODFjZWVkYmFjNzc2M2E2ZjEzZTI2ZjQxZjQyNWZiZThhOTAzZWVmY2ZhMDQ5ZDExM2MzNjg1NTlmZDE2Y2U2OTcxMWE5MzVkOGMxIn0.eyJhdWQiOiIxIiwianRpIjoiZGFjNzE4MWNlZWRiYWM3NzYzYTZmMTNlMjZmNDFmNDI1ZmJlOGE5MDNlZWZjZmEwNDlkMTEzYzM2ODU1OWZkMTZjZTY5NzExYTkzNWQ4YzEiLCJpYXQiOjE3NTE5Njc1MjIsIm5iZiI6MTc1MTk2NzUyMiwiZXhwIjo0OTA3NjQxMTIxLCJzdWIiOiIzOTE2NSIsInNjb3BlcyI6WyIqIl19.WIspC7L75EVqfrc1-OVW2hE1lTXU2SOBTaZWfHjPcSp3KqN6pTshrek2u72BXyY-L1bMbWUuHFFnsw5xcz5z0iD_PLSa5lS-yAF0q5kgN64Lv_mHHYMPXkGkGOzc9McGNo5hYW-HoNVohNGXocrTqEJfT7M1y_NGHWWz71XCyvQnFo9BZJip7VeXiSCvtvYFRoFiOlMIkRaY8qqTssB3eHu6dOIF3GgvPeBd-Z8ev2SqiOSy0jwPEciMlWi0hHsy8HP0vCkJMJYgjlJjwpgAXjR8zxHYZt14E1q_kvh09jSuZ-W7l83SG3KzgYRppsCU41K3IAOjc40p-4o8UHIgIk2fVL2E_Sy4_pXwzdNp_AySEzPQxxTJmKllJ66WbJaz5M2RMkQIjgpVhFkYiV5q8TOwQ8_8Xy6QUcUDiq1dtZf1x2zUFwJvC0ICE9f2UdvBmWfMlbyk-MvSruDoCrux42_WSF9Ye-MlHvG5dZktBjqP30-fI1HedsCwNzgZxhx32PQXETn5aUAhqlNl91VPqnqfUGMRQ2-ik13vgF5H9KJaGjTJ_-rmhFPv17NFDKUx7PJv41_UVm5cgZjBTFln-mi9eIXRHl0WmRQQNCFYPnT58LcKVbijao2qVvh22TB-KKxsQSQO-mlw8ipUk44_U013wXk69g_Etsf4x4xuk8E',
    String? baseURL = 'https://dev-api.shae.ai',
    String? appToken =
        'egw9bnSf8TYwruUU0wlf0OAn689fgbEk5OKVFvhRnTu3vwSnheHuXD3N1iMi6RGzIcSAktKQGV1ndXJ4Nsp7FcUD2GndJ68dKoybchEF8HQ3rKoYmunZJIUe44hwryuP4Sr5Iecv3Hgi2zGmWryZCbHWpHg',
    String? version = 'v1',
  }) async {
    final baseUrl = FoodDiaryGroup.getBaseUrl(
      authToken: authToken,
      baseURL: baseURL,
      appToken: appToken,
      version: version,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'Delete Food Diary Per Day',
      apiUrl: '${baseUrl}/food/diary/${userFoodDiary}',
      callType: ApiCallType.DELETE,
      headers: {
        'Accept': 'application/json',
        'AppToken': '${appToken}',
        'App': 'shae',
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class GETFoodDiariesForADayCall {
  Future<ApiCallResponse> call({
    String? date = '',
    int? mealtypeId,
    String? authToken =
        'eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiIsImp0aSI6ImRhYzcxODFjZWVkYmFjNzc2M2E2ZjEzZTI2ZjQxZjQyNWZiZThhOTAzZWVmY2ZhMDQ5ZDExM2MzNjg1NTlmZDE2Y2U2OTcxMWE5MzVkOGMxIn0.eyJhdWQiOiIxIiwianRpIjoiZGFjNzE4MWNlZWRiYWM3NzYzYTZmMTNlMjZmNDFmNDI1ZmJlOGE5MDNlZWZjZmEwNDlkMTEzYzM2ODU1OWZkMTZjZTY5NzExYTkzNWQ4YzEiLCJpYXQiOjE3NTE5Njc1MjIsIm5iZiI6MTc1MTk2NzUyMiwiZXhwIjo0OTA3NjQxMTIxLCJzdWIiOiIzOTE2NSIsInNjb3BlcyI6WyIqIl19.WIspC7L75EVqfrc1-OVW2hE1lTXU2SOBTaZWfHjPcSp3KqN6pTshrek2u72BXyY-L1bMbWUuHFFnsw5xcz5z0iD_PLSa5lS-yAF0q5kgN64Lv_mHHYMPXkGkGOzc9McGNo5hYW-HoNVohNGXocrTqEJfT7M1y_NGHWWz71XCyvQnFo9BZJip7VeXiSCvtvYFRoFiOlMIkRaY8qqTssB3eHu6dOIF3GgvPeBd-Z8ev2SqiOSy0jwPEciMlWi0hHsy8HP0vCkJMJYgjlJjwpgAXjR8zxHYZt14E1q_kvh09jSuZ-W7l83SG3KzgYRppsCU41K3IAOjc40p-4o8UHIgIk2fVL2E_Sy4_pXwzdNp_AySEzPQxxTJmKllJ66WbJaz5M2RMkQIjgpVhFkYiV5q8TOwQ8_8Xy6QUcUDiq1dtZf1x2zUFwJvC0ICE9f2UdvBmWfMlbyk-MvSruDoCrux42_WSF9Ye-MlHvG5dZktBjqP30-fI1HedsCwNzgZxhx32PQXETn5aUAhqlNl91VPqnqfUGMRQ2-ik13vgF5H9KJaGjTJ_-rmhFPv17NFDKUx7PJv41_UVm5cgZjBTFln-mi9eIXRHl0WmRQQNCFYPnT58LcKVbijao2qVvh22TB-KKxsQSQO-mlw8ipUk44_U013wXk69g_Etsf4x4xuk8E',
    String? baseURL = 'https://dev-api.shae.ai',
    String? appToken =
        'egw9bnSf8TYwruUU0wlf0OAn689fgbEk5OKVFvhRnTu3vwSnheHuXD3N1iMi6RGzIcSAktKQGV1ndXJ4Nsp7FcUD2GndJ68dKoybchEF8HQ3rKoYmunZJIUe44hwryuP4Sr5Iecv3Hgi2zGmWryZCbHWpHg',
    String? version = 'v1',
  }) async {
    final baseUrl = FoodDiaryGroup.getBaseUrl(
      authToken: authToken,
      baseURL: baseURL,
      appToken: appToken,
      version: version,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'GET Food Diaries For a Day',
      apiUrl: '${baseUrl}/food/diary',
      callType: ApiCallType.GET,
      headers: {
        'Accept': 'application/json',
        'AppToken': '${appToken}',
        'App': 'shae',
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'date': date,
        'mealtype_id': mealtypeId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class CreateFoodDiaryPreferenceCall {
  Future<ApiCallResponse> call({
    List<String>? mealplanIdList,
    String? date = '',
    String? authToken =
        'eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiIsImp0aSI6ImRhYzcxODFjZWVkYmFjNzc2M2E2ZjEzZTI2ZjQxZjQyNWZiZThhOTAzZWVmY2ZhMDQ5ZDExM2MzNjg1NTlmZDE2Y2U2OTcxMWE5MzVkOGMxIn0.eyJhdWQiOiIxIiwianRpIjoiZGFjNzE4MWNlZWRiYWM3NzYzYTZmMTNlMjZmNDFmNDI1ZmJlOGE5MDNlZWZjZmEwNDlkMTEzYzM2ODU1OWZkMTZjZTY5NzExYTkzNWQ4YzEiLCJpYXQiOjE3NTE5Njc1MjIsIm5iZiI6MTc1MTk2NzUyMiwiZXhwIjo0OTA3NjQxMTIxLCJzdWIiOiIzOTE2NSIsInNjb3BlcyI6WyIqIl19.WIspC7L75EVqfrc1-OVW2hE1lTXU2SOBTaZWfHjPcSp3KqN6pTshrek2u72BXyY-L1bMbWUuHFFnsw5xcz5z0iD_PLSa5lS-yAF0q5kgN64Lv_mHHYMPXkGkGOzc9McGNo5hYW-HoNVohNGXocrTqEJfT7M1y_NGHWWz71XCyvQnFo9BZJip7VeXiSCvtvYFRoFiOlMIkRaY8qqTssB3eHu6dOIF3GgvPeBd-Z8ev2SqiOSy0jwPEciMlWi0hHsy8HP0vCkJMJYgjlJjwpgAXjR8zxHYZt14E1q_kvh09jSuZ-W7l83SG3KzgYRppsCU41K3IAOjc40p-4o8UHIgIk2fVL2E_Sy4_pXwzdNp_AySEzPQxxTJmKllJ66WbJaz5M2RMkQIjgpVhFkYiV5q8TOwQ8_8Xy6QUcUDiq1dtZf1x2zUFwJvC0ICE9f2UdvBmWfMlbyk-MvSruDoCrux42_WSF9Ye-MlHvG5dZktBjqP30-fI1HedsCwNzgZxhx32PQXETn5aUAhqlNl91VPqnqfUGMRQ2-ik13vgF5H9KJaGjTJ_-rmhFPv17NFDKUx7PJv41_UVm5cgZjBTFln-mi9eIXRHl0WmRQQNCFYPnT58LcKVbijao2qVvh22TB-KKxsQSQO-mlw8ipUk44_U013wXk69g_Etsf4x4xuk8E',
    String? baseURL = 'https://dev-api.shae.ai',
    String? appToken =
        'egw9bnSf8TYwruUU0wlf0OAn689fgbEk5OKVFvhRnTu3vwSnheHuXD3N1iMi6RGzIcSAktKQGV1ndXJ4Nsp7FcUD2GndJ68dKoybchEF8HQ3rKoYmunZJIUe44hwryuP4Sr5Iecv3Hgi2zGmWryZCbHWpHg',
    String? version = 'v1',
  }) async {
    final baseUrl = FoodDiaryGroup.getBaseUrl(
      authToken: authToken,
      baseURL: baseURL,
      appToken: appToken,
      version: version,
    );
    final mealplanId = _serializeList(mealplanIdList);

    final ffApiRequestBody = '''
{
  "mealplan_id": ${mealplanId},
"date":"${escapeStringForJson(date)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Create Food Diary Preference',
      apiUrl: '${baseUrl}/food/diary/meal/pref',
      callType: ApiCallType.POST,
      headers: {
        'Accept': 'application/json',
        'AppToken': '${appToken}',
        'App': 'shae',
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class GetFoodDiaryCaloriesCall {
  Future<ApiCallResponse> call({
    String? fromDate = '',
    String? toDate = '',
    String? authToken =
        'eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiIsImp0aSI6ImRhYzcxODFjZWVkYmFjNzc2M2E2ZjEzZTI2ZjQxZjQyNWZiZThhOTAzZWVmY2ZhMDQ5ZDExM2MzNjg1NTlmZDE2Y2U2OTcxMWE5MzVkOGMxIn0.eyJhdWQiOiIxIiwianRpIjoiZGFjNzE4MWNlZWRiYWM3NzYzYTZmMTNlMjZmNDFmNDI1ZmJlOGE5MDNlZWZjZmEwNDlkMTEzYzM2ODU1OWZkMTZjZTY5NzExYTkzNWQ4YzEiLCJpYXQiOjE3NTE5Njc1MjIsIm5iZiI6MTc1MTk2NzUyMiwiZXhwIjo0OTA3NjQxMTIxLCJzdWIiOiIzOTE2NSIsInNjb3BlcyI6WyIqIl19.WIspC7L75EVqfrc1-OVW2hE1lTXU2SOBTaZWfHjPcSp3KqN6pTshrek2u72BXyY-L1bMbWUuHFFnsw5xcz5z0iD_PLSa5lS-yAF0q5kgN64Lv_mHHYMPXkGkGOzc9McGNo5hYW-HoNVohNGXocrTqEJfT7M1y_NGHWWz71XCyvQnFo9BZJip7VeXiSCvtvYFRoFiOlMIkRaY8qqTssB3eHu6dOIF3GgvPeBd-Z8ev2SqiOSy0jwPEciMlWi0hHsy8HP0vCkJMJYgjlJjwpgAXjR8zxHYZt14E1q_kvh09jSuZ-W7l83SG3KzgYRppsCU41K3IAOjc40p-4o8UHIgIk2fVL2E_Sy4_pXwzdNp_AySEzPQxxTJmKllJ66WbJaz5M2RMkQIjgpVhFkYiV5q8TOwQ8_8Xy6QUcUDiq1dtZf1x2zUFwJvC0ICE9f2UdvBmWfMlbyk-MvSruDoCrux42_WSF9Ye-MlHvG5dZktBjqP30-fI1HedsCwNzgZxhx32PQXETn5aUAhqlNl91VPqnqfUGMRQ2-ik13vgF5H9KJaGjTJ_-rmhFPv17NFDKUx7PJv41_UVm5cgZjBTFln-mi9eIXRHl0WmRQQNCFYPnT58LcKVbijao2qVvh22TB-KKxsQSQO-mlw8ipUk44_U013wXk69g_Etsf4x4xuk8E',
    String? baseURL = 'https://dev-api.shae.ai',
    String? appToken =
        'egw9bnSf8TYwruUU0wlf0OAn689fgbEk5OKVFvhRnTu3vwSnheHuXD3N1iMi6RGzIcSAktKQGV1ndXJ4Nsp7FcUD2GndJ68dKoybchEF8HQ3rKoYmunZJIUe44hwryuP4Sr5Iecv3Hgi2zGmWryZCbHWpHg',
    String? version = 'v1',
  }) async {
    final baseUrl = FoodDiaryGroup.getBaseUrl(
      authToken: authToken,
      baseURL: baseURL,
      appToken: appToken,
      version: version,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'Get Food Diary Calories',
      apiUrl: '${baseUrl}/food/diary/stats/cals',
      callType: ApiCallType.GET,
      headers: {
        'Accept': 'application/json',
        'AppToken': '${appToken}',
        'App': 'shae',
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'from_date': fromDate,
        'to_date': toDate,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List? data(dynamic response) => getJsonField(
        response,
        r'''$.data''',
        true,
      ) as List?;
  int? avgCals(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.daily_avg_cals''',
      ));
}

class GetFoodDiaryChronoCall {
  Future<ApiCallResponse> call({
    String? authToken =
        'eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiIsImp0aSI6ImRhYzcxODFjZWVkYmFjNzc2M2E2ZjEzZTI2ZjQxZjQyNWZiZThhOTAzZWVmY2ZhMDQ5ZDExM2MzNjg1NTlmZDE2Y2U2OTcxMWE5MzVkOGMxIn0.eyJhdWQiOiIxIiwianRpIjoiZGFjNzE4MWNlZWRiYWM3NzYzYTZmMTNlMjZmNDFmNDI1ZmJlOGE5MDNlZWZjZmEwNDlkMTEzYzM2ODU1OWZkMTZjZTY5NzExYTkzNWQ4YzEiLCJpYXQiOjE3NTE5Njc1MjIsIm5iZiI6MTc1MTk2NzUyMiwiZXhwIjo0OTA3NjQxMTIxLCJzdWIiOiIzOTE2NSIsInNjb3BlcyI6WyIqIl19.WIspC7L75EVqfrc1-OVW2hE1lTXU2SOBTaZWfHjPcSp3KqN6pTshrek2u72BXyY-L1bMbWUuHFFnsw5xcz5z0iD_PLSa5lS-yAF0q5kgN64Lv_mHHYMPXkGkGOzc9McGNo5hYW-HoNVohNGXocrTqEJfT7M1y_NGHWWz71XCyvQnFo9BZJip7VeXiSCvtvYFRoFiOlMIkRaY8qqTssB3eHu6dOIF3GgvPeBd-Z8ev2SqiOSy0jwPEciMlWi0hHsy8HP0vCkJMJYgjlJjwpgAXjR8zxHYZt14E1q_kvh09jSuZ-W7l83SG3KzgYRppsCU41K3IAOjc40p-4o8UHIgIk2fVL2E_Sy4_pXwzdNp_AySEzPQxxTJmKllJ66WbJaz5M2RMkQIjgpVhFkYiV5q8TOwQ8_8Xy6QUcUDiq1dtZf1x2zUFwJvC0ICE9f2UdvBmWfMlbyk-MvSruDoCrux42_WSF9Ye-MlHvG5dZktBjqP30-fI1HedsCwNzgZxhx32PQXETn5aUAhqlNl91VPqnqfUGMRQ2-ik13vgF5H9KJaGjTJ_-rmhFPv17NFDKUx7PJv41_UVm5cgZjBTFln-mi9eIXRHl0WmRQQNCFYPnT58LcKVbijao2qVvh22TB-KKxsQSQO-mlw8ipUk44_U013wXk69g_Etsf4x4xuk8E',
    String? baseURL = 'https://dev-api.shae.ai',
    String? appToken =
        'egw9bnSf8TYwruUU0wlf0OAn689fgbEk5OKVFvhRnTu3vwSnheHuXD3N1iMi6RGzIcSAktKQGV1ndXJ4Nsp7FcUD2GndJ68dKoybchEF8HQ3rKoYmunZJIUe44hwryuP4Sr5Iecv3Hgi2zGmWryZCbHWpHg',
    String? version = 'v1',
  }) async {
    final baseUrl = FoodDiaryGroup.getBaseUrl(
      authToken: authToken,
      baseURL: baseURL,
      appToken: appToken,
      version: version,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'Get Food Diary Chrono',
      apiUrl: '${baseUrl}/food/diary/meal/chrono',
      callType: ApiCallType.GET,
      headers: {
        'Accept': 'application/json',
        'AppToken': '${appToken}',
        'App': 'shae',
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  dynamic data(dynamic response) => getJsonField(
        response,
        r'''$''',
      );
}

class GetFoodDiaryRatingsCall {
  Future<ApiCallResponse> call({
    String? fromDate = '',
    String? toDate = '',
    String? authToken =
        'eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiIsImp0aSI6ImRhYzcxODFjZWVkYmFjNzc2M2E2ZjEzZTI2ZjQxZjQyNWZiZThhOTAzZWVmY2ZhMDQ5ZDExM2MzNjg1NTlmZDE2Y2U2OTcxMWE5MzVkOGMxIn0.eyJhdWQiOiIxIiwianRpIjoiZGFjNzE4MWNlZWRiYWM3NzYzYTZmMTNlMjZmNDFmNDI1ZmJlOGE5MDNlZWZjZmEwNDlkMTEzYzM2ODU1OWZkMTZjZTY5NzExYTkzNWQ4YzEiLCJpYXQiOjE3NTE5Njc1MjIsIm5iZiI6MTc1MTk2NzUyMiwiZXhwIjo0OTA3NjQxMTIxLCJzdWIiOiIzOTE2NSIsInNjb3BlcyI6WyIqIl19.WIspC7L75EVqfrc1-OVW2hE1lTXU2SOBTaZWfHjPcSp3KqN6pTshrek2u72BXyY-L1bMbWUuHFFnsw5xcz5z0iD_PLSa5lS-yAF0q5kgN64Lv_mHHYMPXkGkGOzc9McGNo5hYW-HoNVohNGXocrTqEJfT7M1y_NGHWWz71XCyvQnFo9BZJip7VeXiSCvtvYFRoFiOlMIkRaY8qqTssB3eHu6dOIF3GgvPeBd-Z8ev2SqiOSy0jwPEciMlWi0hHsy8HP0vCkJMJYgjlJjwpgAXjR8zxHYZt14E1q_kvh09jSuZ-W7l83SG3KzgYRppsCU41K3IAOjc40p-4o8UHIgIk2fVL2E_Sy4_pXwzdNp_AySEzPQxxTJmKllJ66WbJaz5M2RMkQIjgpVhFkYiV5q8TOwQ8_8Xy6QUcUDiq1dtZf1x2zUFwJvC0ICE9f2UdvBmWfMlbyk-MvSruDoCrux42_WSF9Ye-MlHvG5dZktBjqP30-fI1HedsCwNzgZxhx32PQXETn5aUAhqlNl91VPqnqfUGMRQ2-ik13vgF5H9KJaGjTJ_-rmhFPv17NFDKUx7PJv41_UVm5cgZjBTFln-mi9eIXRHl0WmRQQNCFYPnT58LcKVbijao2qVvh22TB-KKxsQSQO-mlw8ipUk44_U013wXk69g_Etsf4x4xuk8E',
    String? baseURL = 'https://dev-api.shae.ai',
    String? appToken =
        'egw9bnSf8TYwruUU0wlf0OAn689fgbEk5OKVFvhRnTu3vwSnheHuXD3N1iMi6RGzIcSAktKQGV1ndXJ4Nsp7FcUD2GndJ68dKoybchEF8HQ3rKoYmunZJIUe44hwryuP4Sr5Iecv3Hgi2zGmWryZCbHWpHg',
    String? version = 'v1',
  }) async {
    final baseUrl = FoodDiaryGroup.getBaseUrl(
      authToken: authToken,
      baseURL: baseURL,
      appToken: appToken,
      version: version,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'Get Food Diary Ratings',
      apiUrl: '${baseUrl}/food/diary/stats/ratings',
      callType: ApiCallType.GET,
      headers: {
        'Accept': 'application/json',
        'AppToken': '${appToken}',
        'App': 'shae',
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'from_date': fromDate,
        'to_date': toDate,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class UpdateFoodDiaryCall {
  Future<ApiCallResponse> call({
    String? userFoodDiary = '',
    String? timeConsumed = '',
    String? authToken =
        'eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiIsImp0aSI6ImRhYzcxODFjZWVkYmFjNzc2M2E2ZjEzZTI2ZjQxZjQyNWZiZThhOTAzZWVmY2ZhMDQ5ZDExM2MzNjg1NTlmZDE2Y2U2OTcxMWE5MzVkOGMxIn0.eyJhdWQiOiIxIiwianRpIjoiZGFjNzE4MWNlZWRiYWM3NzYzYTZmMTNlMjZmNDFmNDI1ZmJlOGE5MDNlZWZjZmEwNDlkMTEzYzM2ODU1OWZkMTZjZTY5NzExYTkzNWQ4YzEiLCJpYXQiOjE3NTE5Njc1MjIsIm5iZiI6MTc1MTk2NzUyMiwiZXhwIjo0OTA3NjQxMTIxLCJzdWIiOiIzOTE2NSIsInNjb3BlcyI6WyIqIl19.WIspC7L75EVqfrc1-OVW2hE1lTXU2SOBTaZWfHjPcSp3KqN6pTshrek2u72BXyY-L1bMbWUuHFFnsw5xcz5z0iD_PLSa5lS-yAF0q5kgN64Lv_mHHYMPXkGkGOzc9McGNo5hYW-HoNVohNGXocrTqEJfT7M1y_NGHWWz71XCyvQnFo9BZJip7VeXiSCvtvYFRoFiOlMIkRaY8qqTssB3eHu6dOIF3GgvPeBd-Z8ev2SqiOSy0jwPEciMlWi0hHsy8HP0vCkJMJYgjlJjwpgAXjR8zxHYZt14E1q_kvh09jSuZ-W7l83SG3KzgYRppsCU41K3IAOjc40p-4o8UHIgIk2fVL2E_Sy4_pXwzdNp_AySEzPQxxTJmKllJ66WbJaz5M2RMkQIjgpVhFkYiV5q8TOwQ8_8Xy6QUcUDiq1dtZf1x2zUFwJvC0ICE9f2UdvBmWfMlbyk-MvSruDoCrux42_WSF9Ye-MlHvG5dZktBjqP30-fI1HedsCwNzgZxhx32PQXETn5aUAhqlNl91VPqnqfUGMRQ2-ik13vgF5H9KJaGjTJ_-rmhFPv17NFDKUx7PJv41_UVm5cgZjBTFln-mi9eIXRHl0WmRQQNCFYPnT58LcKVbijao2qVvh22TB-KKxsQSQO-mlw8ipUk44_U013wXk69g_Etsf4x4xuk8E',
    String? baseURL = 'https://dev-api.shae.ai',
    String? appToken =
        'egw9bnSf8TYwruUU0wlf0OAn689fgbEk5OKVFvhRnTu3vwSnheHuXD3N1iMi6RGzIcSAktKQGV1ndXJ4Nsp7FcUD2GndJ68dKoybchEF8HQ3rKoYmunZJIUe44hwryuP4Sr5Iecv3Hgi2zGmWryZCbHWpHg',
    String? version = 'v1',
  }) async {
    final baseUrl = FoodDiaryGroup.getBaseUrl(
      authToken: authToken,
      baseURL: baseURL,
      appToken: appToken,
      version: version,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'Update Food Diary',
      apiUrl: '${baseUrl}/food/diary/${userFoodDiary}',
      callType: ApiCallType.PUT,
      headers: {
        'Accept': 'application/json',
        'AppToken': '${appToken}',
        'App': 'shae',
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'time_consumed': timeConsumed,
      },
      bodyType: BodyType.X_WWW_FORM_URL_ENCODED,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class GetFoodDiaryFoodRatingsCall {
  Future<ApiCallResponse> call({
    String? fromDate = '',
    String? toDate = '',
    String? authToken =
        'eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiIsImp0aSI6ImRhYzcxODFjZWVkYmFjNzc2M2E2ZjEzZTI2ZjQxZjQyNWZiZThhOTAzZWVmY2ZhMDQ5ZDExM2MzNjg1NTlmZDE2Y2U2OTcxMWE5MzVkOGMxIn0.eyJhdWQiOiIxIiwianRpIjoiZGFjNzE4MWNlZWRiYWM3NzYzYTZmMTNlMjZmNDFmNDI1ZmJlOGE5MDNlZWZjZmEwNDlkMTEzYzM2ODU1OWZkMTZjZTY5NzExYTkzNWQ4YzEiLCJpYXQiOjE3NTE5Njc1MjIsIm5iZiI6MTc1MTk2NzUyMiwiZXhwIjo0OTA3NjQxMTIxLCJzdWIiOiIzOTE2NSIsInNjb3BlcyI6WyIqIl19.WIspC7L75EVqfrc1-OVW2hE1lTXU2SOBTaZWfHjPcSp3KqN6pTshrek2u72BXyY-L1bMbWUuHFFnsw5xcz5z0iD_PLSa5lS-yAF0q5kgN64Lv_mHHYMPXkGkGOzc9McGNo5hYW-HoNVohNGXocrTqEJfT7M1y_NGHWWz71XCyvQnFo9BZJip7VeXiSCvtvYFRoFiOlMIkRaY8qqTssB3eHu6dOIF3GgvPeBd-Z8ev2SqiOSy0jwPEciMlWi0hHsy8HP0vCkJMJYgjlJjwpgAXjR8zxHYZt14E1q_kvh09jSuZ-W7l83SG3KzgYRppsCU41K3IAOjc40p-4o8UHIgIk2fVL2E_Sy4_pXwzdNp_AySEzPQxxTJmKllJ66WbJaz5M2RMkQIjgpVhFkYiV5q8TOwQ8_8Xy6QUcUDiq1dtZf1x2zUFwJvC0ICE9f2UdvBmWfMlbyk-MvSruDoCrux42_WSF9Ye-MlHvG5dZktBjqP30-fI1HedsCwNzgZxhx32PQXETn5aUAhqlNl91VPqnqfUGMRQ2-ik13vgF5H9KJaGjTJ_-rmhFPv17NFDKUx7PJv41_UVm5cgZjBTFln-mi9eIXRHl0WmRQQNCFYPnT58LcKVbijao2qVvh22TB-KKxsQSQO-mlw8ipUk44_U013wXk69g_Etsf4x4xuk8E',
    String? baseURL = 'https://dev-api.shae.ai',
    String? appToken =
        'egw9bnSf8TYwruUU0wlf0OAn689fgbEk5OKVFvhRnTu3vwSnheHuXD3N1iMi6RGzIcSAktKQGV1ndXJ4Nsp7FcUD2GndJ68dKoybchEF8HQ3rKoYmunZJIUe44hwryuP4Sr5Iecv3Hgi2zGmWryZCbHWpHg',
    String? version = 'v1',
  }) async {
    final baseUrl = FoodDiaryGroup.getBaseUrl(
      authToken: authToken,
      baseURL: baseURL,
      appToken: appToken,
      version: version,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'Get Food Diary Food Ratings',
      apiUrl: '${baseUrl}/food/diary/stats/ratings/foods',
      callType: ApiCallType.GET,
      headers: {
        'Accept': 'application/json',
        'AppToken': '${appToken}',
        'App': 'shae',
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'from_date': fromDate,
        'to_date': toDate,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class CreateFoodDiaryEntryCall {
  Future<ApiCallResponse> call({
    int? userFoodDiary,
    dynamic foodsJson,
    String? authToken =
        'eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiIsImp0aSI6ImRhYzcxODFjZWVkYmFjNzc2M2E2ZjEzZTI2ZjQxZjQyNWZiZThhOTAzZWVmY2ZhMDQ5ZDExM2MzNjg1NTlmZDE2Y2U2OTcxMWE5MzVkOGMxIn0.eyJhdWQiOiIxIiwianRpIjoiZGFjNzE4MWNlZWRiYWM3NzYzYTZmMTNlMjZmNDFmNDI1ZmJlOGE5MDNlZWZjZmEwNDlkMTEzYzM2ODU1OWZkMTZjZTY5NzExYTkzNWQ4YzEiLCJpYXQiOjE3NTE5Njc1MjIsIm5iZiI6MTc1MTk2NzUyMiwiZXhwIjo0OTA3NjQxMTIxLCJzdWIiOiIzOTE2NSIsInNjb3BlcyI6WyIqIl19.WIspC7L75EVqfrc1-OVW2hE1lTXU2SOBTaZWfHjPcSp3KqN6pTshrek2u72BXyY-L1bMbWUuHFFnsw5xcz5z0iD_PLSa5lS-yAF0q5kgN64Lv_mHHYMPXkGkGOzc9McGNo5hYW-HoNVohNGXocrTqEJfT7M1y_NGHWWz71XCyvQnFo9BZJip7VeXiSCvtvYFRoFiOlMIkRaY8qqTssB3eHu6dOIF3GgvPeBd-Z8ev2SqiOSy0jwPEciMlWi0hHsy8HP0vCkJMJYgjlJjwpgAXjR8zxHYZt14E1q_kvh09jSuZ-W7l83SG3KzgYRppsCU41K3IAOjc40p-4o8UHIgIk2fVL2E_Sy4_pXwzdNp_AySEzPQxxTJmKllJ66WbJaz5M2RMkQIjgpVhFkYiV5q8TOwQ8_8Xy6QUcUDiq1dtZf1x2zUFwJvC0ICE9f2UdvBmWfMlbyk-MvSruDoCrux42_WSF9Ye-MlHvG5dZktBjqP30-fI1HedsCwNzgZxhx32PQXETn5aUAhqlNl91VPqnqfUGMRQ2-ik13vgF5H9KJaGjTJ_-rmhFPv17NFDKUx7PJv41_UVm5cgZjBTFln-mi9eIXRHl0WmRQQNCFYPnT58LcKVbijao2qVvh22TB-KKxsQSQO-mlw8ipUk44_U013wXk69g_Etsf4x4xuk8E',
    String? baseURL = 'https://dev-api.shae.ai',
    String? appToken =
        'egw9bnSf8TYwruUU0wlf0OAn689fgbEk5OKVFvhRnTu3vwSnheHuXD3N1iMi6RGzIcSAktKQGV1ndXJ4Nsp7FcUD2GndJ68dKoybchEF8HQ3rKoYmunZJIUe44hwryuP4Sr5Iecv3Hgi2zGmWryZCbHWpHg',
    String? version = 'v1',
  }) async {
    final baseUrl = FoodDiaryGroup.getBaseUrl(
      authToken: authToken,
      baseURL: baseURL,
      appToken: appToken,
      version: version,
    );

    final foods = _serializeJson(foodsJson);
    final ffApiRequestBody = '''
{
  "foods": ${foods}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Create Food Diary Entry',
      apiUrl: '${baseUrl}/food/diary/${userFoodDiary}/entry',
      callType: ApiCallType.POST,
      headers: {
        'Accept': 'application/json',
        'AppToken': '${appToken}',
        'App': 'shae',
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class UpdateFoodDiaryEntryCall {
  Future<ApiCallResponse> call({
    int? userFoodDiary,
    int? userFoodDiaryEntry,
    dynamic foodJson,
    String? authToken =
        'eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiIsImp0aSI6ImRhYzcxODFjZWVkYmFjNzc2M2E2ZjEzZTI2ZjQxZjQyNWZiZThhOTAzZWVmY2ZhMDQ5ZDExM2MzNjg1NTlmZDE2Y2U2OTcxMWE5MzVkOGMxIn0.eyJhdWQiOiIxIiwianRpIjoiZGFjNzE4MWNlZWRiYWM3NzYzYTZmMTNlMjZmNDFmNDI1ZmJlOGE5MDNlZWZjZmEwNDlkMTEzYzM2ODU1OWZkMTZjZTY5NzExYTkzNWQ4YzEiLCJpYXQiOjE3NTE5Njc1MjIsIm5iZiI6MTc1MTk2NzUyMiwiZXhwIjo0OTA3NjQxMTIxLCJzdWIiOiIzOTE2NSIsInNjb3BlcyI6WyIqIl19.WIspC7L75EVqfrc1-OVW2hE1lTXU2SOBTaZWfHjPcSp3KqN6pTshrek2u72BXyY-L1bMbWUuHFFnsw5xcz5z0iD_PLSa5lS-yAF0q5kgN64Lv_mHHYMPXkGkGOzc9McGNo5hYW-HoNVohNGXocrTqEJfT7M1y_NGHWWz71XCyvQnFo9BZJip7VeXiSCvtvYFRoFiOlMIkRaY8qqTssB3eHu6dOIF3GgvPeBd-Z8ev2SqiOSy0jwPEciMlWi0hHsy8HP0vCkJMJYgjlJjwpgAXjR8zxHYZt14E1q_kvh09jSuZ-W7l83SG3KzgYRppsCU41K3IAOjc40p-4o8UHIgIk2fVL2E_Sy4_pXwzdNp_AySEzPQxxTJmKllJ66WbJaz5M2RMkQIjgpVhFkYiV5q8TOwQ8_8Xy6QUcUDiq1dtZf1x2zUFwJvC0ICE9f2UdvBmWfMlbyk-MvSruDoCrux42_WSF9Ye-MlHvG5dZktBjqP30-fI1HedsCwNzgZxhx32PQXETn5aUAhqlNl91VPqnqfUGMRQ2-ik13vgF5H9KJaGjTJ_-rmhFPv17NFDKUx7PJv41_UVm5cgZjBTFln-mi9eIXRHl0WmRQQNCFYPnT58LcKVbijao2qVvh22TB-KKxsQSQO-mlw8ipUk44_U013wXk69g_Etsf4x4xuk8E',
    String? baseURL = 'https://dev-api.shae.ai',
    String? appToken =
        'egw9bnSf8TYwruUU0wlf0OAn689fgbEk5OKVFvhRnTu3vwSnheHuXD3N1iMi6RGzIcSAktKQGV1ndXJ4Nsp7FcUD2GndJ68dKoybchEF8HQ3rKoYmunZJIUe44hwryuP4Sr5Iecv3Hgi2zGmWryZCbHWpHg',
    String? version = 'v1',
  }) async {
    final baseUrl = FoodDiaryGroup.getBaseUrl(
      authToken: authToken,
      baseURL: baseURL,
      appToken: appToken,
      version: version,
    );

    final food = _serializeJson(foodJson);
    final ffApiRequestBody = '''
{
  "food": ${food}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Update Food Diary Entry',
      apiUrl:
          '${baseUrl}/food/diary/${userFoodDiary}/entry/${userFoodDiaryEntry}',
      callType: ApiCallType.PUT,
      headers: {
        'Accept': 'application/json',
        'AppToken': '${appToken}',
        'App': 'shae',
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class DeleteFoodDiaryEntryCall {
  Future<ApiCallResponse> call({
    int? userFoodDiary,
    int? userFoodDiaryEntry,
    String? authToken =
        'eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiIsImp0aSI6ImRhYzcxODFjZWVkYmFjNzc2M2E2ZjEzZTI2ZjQxZjQyNWZiZThhOTAzZWVmY2ZhMDQ5ZDExM2MzNjg1NTlmZDE2Y2U2OTcxMWE5MzVkOGMxIn0.eyJhdWQiOiIxIiwianRpIjoiZGFjNzE4MWNlZWRiYWM3NzYzYTZmMTNlMjZmNDFmNDI1ZmJlOGE5MDNlZWZjZmEwNDlkMTEzYzM2ODU1OWZkMTZjZTY5NzExYTkzNWQ4YzEiLCJpYXQiOjE3NTE5Njc1MjIsIm5iZiI6MTc1MTk2NzUyMiwiZXhwIjo0OTA3NjQxMTIxLCJzdWIiOiIzOTE2NSIsInNjb3BlcyI6WyIqIl19.WIspC7L75EVqfrc1-OVW2hE1lTXU2SOBTaZWfHjPcSp3KqN6pTshrek2u72BXyY-L1bMbWUuHFFnsw5xcz5z0iD_PLSa5lS-yAF0q5kgN64Lv_mHHYMPXkGkGOzc9McGNo5hYW-HoNVohNGXocrTqEJfT7M1y_NGHWWz71XCyvQnFo9BZJip7VeXiSCvtvYFRoFiOlMIkRaY8qqTssB3eHu6dOIF3GgvPeBd-Z8ev2SqiOSy0jwPEciMlWi0hHsy8HP0vCkJMJYgjlJjwpgAXjR8zxHYZt14E1q_kvh09jSuZ-W7l83SG3KzgYRppsCU41K3IAOjc40p-4o8UHIgIk2fVL2E_Sy4_pXwzdNp_AySEzPQxxTJmKllJ66WbJaz5M2RMkQIjgpVhFkYiV5q8TOwQ8_8Xy6QUcUDiq1dtZf1x2zUFwJvC0ICE9f2UdvBmWfMlbyk-MvSruDoCrux42_WSF9Ye-MlHvG5dZktBjqP30-fI1HedsCwNzgZxhx32PQXETn5aUAhqlNl91VPqnqfUGMRQ2-ik13vgF5H9KJaGjTJ_-rmhFPv17NFDKUx7PJv41_UVm5cgZjBTFln-mi9eIXRHl0WmRQQNCFYPnT58LcKVbijao2qVvh22TB-KKxsQSQO-mlw8ipUk44_U013wXk69g_Etsf4x4xuk8E',
    String? baseURL = 'https://dev-api.shae.ai',
    String? appToken =
        'egw9bnSf8TYwruUU0wlf0OAn689fgbEk5OKVFvhRnTu3vwSnheHuXD3N1iMi6RGzIcSAktKQGV1ndXJ4Nsp7FcUD2GndJ68dKoybchEF8HQ3rKoYmunZJIUe44hwryuP4Sr5Iecv3Hgi2zGmWryZCbHWpHg',
    String? version = 'v1',
  }) async {
    final baseUrl = FoodDiaryGroup.getBaseUrl(
      authToken: authToken,
      baseURL: baseURL,
      appToken: appToken,
      version: version,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'Delete Food Diary Entry',
      apiUrl:
          '${baseUrl}/food/diary/${userFoodDiary}/entry/${userFoodDiaryEntry}',
      callType: ApiCallType.DELETE,
      headers: {
        'Accept': 'application/json',
        'AppToken': '${appToken}',
        'App': 'shae',
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class GetFoodDiaryStatsMicroCall {
  Future<ApiCallResponse> call({
    String? fromDate = '',
    String? toDate = '',
    String? authToken =
        'eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiIsImp0aSI6ImRhYzcxODFjZWVkYmFjNzc2M2E2ZjEzZTI2ZjQxZjQyNWZiZThhOTAzZWVmY2ZhMDQ5ZDExM2MzNjg1NTlmZDE2Y2U2OTcxMWE5MzVkOGMxIn0.eyJhdWQiOiIxIiwianRpIjoiZGFjNzE4MWNlZWRiYWM3NzYzYTZmMTNlMjZmNDFmNDI1ZmJlOGE5MDNlZWZjZmEwNDlkMTEzYzM2ODU1OWZkMTZjZTY5NzExYTkzNWQ4YzEiLCJpYXQiOjE3NTE5Njc1MjIsIm5iZiI6MTc1MTk2NzUyMiwiZXhwIjo0OTA3NjQxMTIxLCJzdWIiOiIzOTE2NSIsInNjb3BlcyI6WyIqIl19.WIspC7L75EVqfrc1-OVW2hE1lTXU2SOBTaZWfHjPcSp3KqN6pTshrek2u72BXyY-L1bMbWUuHFFnsw5xcz5z0iD_PLSa5lS-yAF0q5kgN64Lv_mHHYMPXkGkGOzc9McGNo5hYW-HoNVohNGXocrTqEJfT7M1y_NGHWWz71XCyvQnFo9BZJip7VeXiSCvtvYFRoFiOlMIkRaY8qqTssB3eHu6dOIF3GgvPeBd-Z8ev2SqiOSy0jwPEciMlWi0hHsy8HP0vCkJMJYgjlJjwpgAXjR8zxHYZt14E1q_kvh09jSuZ-W7l83SG3KzgYRppsCU41K3IAOjc40p-4o8UHIgIk2fVL2E_Sy4_pXwzdNp_AySEzPQxxTJmKllJ66WbJaz5M2RMkQIjgpVhFkYiV5q8TOwQ8_8Xy6QUcUDiq1dtZf1x2zUFwJvC0ICE9f2UdvBmWfMlbyk-MvSruDoCrux42_WSF9Ye-MlHvG5dZktBjqP30-fI1HedsCwNzgZxhx32PQXETn5aUAhqlNl91VPqnqfUGMRQ2-ik13vgF5H9KJaGjTJ_-rmhFPv17NFDKUx7PJv41_UVm5cgZjBTFln-mi9eIXRHl0WmRQQNCFYPnT58LcKVbijao2qVvh22TB-KKxsQSQO-mlw8ipUk44_U013wXk69g_Etsf4x4xuk8E',
    String? baseURL = 'https://dev-api.shae.ai',
    String? appToken =
        'egw9bnSf8TYwruUU0wlf0OAn689fgbEk5OKVFvhRnTu3vwSnheHuXD3N1iMi6RGzIcSAktKQGV1ndXJ4Nsp7FcUD2GndJ68dKoybchEF8HQ3rKoYmunZJIUe44hwryuP4Sr5Iecv3Hgi2zGmWryZCbHWpHg',
    String? version = 'v1',
  }) async {
    final baseUrl = FoodDiaryGroup.getBaseUrl(
      authToken: authToken,
      baseURL: baseURL,
      appToken: appToken,
      version: version,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'Get Food Diary Stats Micro',
      apiUrl: '${baseUrl}/food/diary/stats/nutrients/micro',
      callType: ApiCallType.GET,
      headers: {
        'Accept': 'application/json',
        'AppToken': '${appToken}',
        'App': 'shae',
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'from_date': fromDate,
        'to_date': toDate,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class GetWaterIntakePerDateCall {
  Future<ApiCallResponse> call({
    String? date = '',
    String? authToken =
        'eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiIsImp0aSI6ImRhYzcxODFjZWVkYmFjNzc2M2E2ZjEzZTI2ZjQxZjQyNWZiZThhOTAzZWVmY2ZhMDQ5ZDExM2MzNjg1NTlmZDE2Y2U2OTcxMWE5MzVkOGMxIn0.eyJhdWQiOiIxIiwianRpIjoiZGFjNzE4MWNlZWRiYWM3NzYzYTZmMTNlMjZmNDFmNDI1ZmJlOGE5MDNlZWZjZmEwNDlkMTEzYzM2ODU1OWZkMTZjZTY5NzExYTkzNWQ4YzEiLCJpYXQiOjE3NTE5Njc1MjIsIm5iZiI6MTc1MTk2NzUyMiwiZXhwIjo0OTA3NjQxMTIxLCJzdWIiOiIzOTE2NSIsInNjb3BlcyI6WyIqIl19.WIspC7L75EVqfrc1-OVW2hE1lTXU2SOBTaZWfHjPcSp3KqN6pTshrek2u72BXyY-L1bMbWUuHFFnsw5xcz5z0iD_PLSa5lS-yAF0q5kgN64Lv_mHHYMPXkGkGOzc9McGNo5hYW-HoNVohNGXocrTqEJfT7M1y_NGHWWz71XCyvQnFo9BZJip7VeXiSCvtvYFRoFiOlMIkRaY8qqTssB3eHu6dOIF3GgvPeBd-Z8ev2SqiOSy0jwPEciMlWi0hHsy8HP0vCkJMJYgjlJjwpgAXjR8zxHYZt14E1q_kvh09jSuZ-W7l83SG3KzgYRppsCU41K3IAOjc40p-4o8UHIgIk2fVL2E_Sy4_pXwzdNp_AySEzPQxxTJmKllJ66WbJaz5M2RMkQIjgpVhFkYiV5q8TOwQ8_8Xy6QUcUDiq1dtZf1x2zUFwJvC0ICE9f2UdvBmWfMlbyk-MvSruDoCrux42_WSF9Ye-MlHvG5dZktBjqP30-fI1HedsCwNzgZxhx32PQXETn5aUAhqlNl91VPqnqfUGMRQ2-ik13vgF5H9KJaGjTJ_-rmhFPv17NFDKUx7PJv41_UVm5cgZjBTFln-mi9eIXRHl0WmRQQNCFYPnT58LcKVbijao2qVvh22TB-KKxsQSQO-mlw8ipUk44_U013wXk69g_Etsf4x4xuk8E',
    String? baseURL = 'https://dev-api.shae.ai',
    String? appToken =
        'egw9bnSf8TYwruUU0wlf0OAn689fgbEk5OKVFvhRnTu3vwSnheHuXD3N1iMi6RGzIcSAktKQGV1ndXJ4Nsp7FcUD2GndJ68dKoybchEF8HQ3rKoYmunZJIUe44hwryuP4Sr5Iecv3Hgi2zGmWryZCbHWpHg',
    String? version = 'v1',
  }) async {
    final baseUrl = FoodDiaryGroup.getBaseUrl(
      authToken: authToken,
      baseURL: baseURL,
      appToken: appToken,
      version: version,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'Get Water Intake Per Date',
      apiUrl: '${baseUrl}/water/intake',
      callType: ApiCallType.GET,
      headers: {
        'Accept': 'application/json',
        'AppToken': '${appToken}',
        'App': 'shae',
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'date': date,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class UpdateWaterIntakePerDateCall {
  Future<ApiCallResponse> call({
    String? date = '',
    String? mls = '',
    String? authToken =
        'eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiIsImp0aSI6ImRhYzcxODFjZWVkYmFjNzc2M2E2ZjEzZTI2ZjQxZjQyNWZiZThhOTAzZWVmY2ZhMDQ5ZDExM2MzNjg1NTlmZDE2Y2U2OTcxMWE5MzVkOGMxIn0.eyJhdWQiOiIxIiwianRpIjoiZGFjNzE4MWNlZWRiYWM3NzYzYTZmMTNlMjZmNDFmNDI1ZmJlOGE5MDNlZWZjZmEwNDlkMTEzYzM2ODU1OWZkMTZjZTY5NzExYTkzNWQ4YzEiLCJpYXQiOjE3NTE5Njc1MjIsIm5iZiI6MTc1MTk2NzUyMiwiZXhwIjo0OTA3NjQxMTIxLCJzdWIiOiIzOTE2NSIsInNjb3BlcyI6WyIqIl19.WIspC7L75EVqfrc1-OVW2hE1lTXU2SOBTaZWfHjPcSp3KqN6pTshrek2u72BXyY-L1bMbWUuHFFnsw5xcz5z0iD_PLSa5lS-yAF0q5kgN64Lv_mHHYMPXkGkGOzc9McGNo5hYW-HoNVohNGXocrTqEJfT7M1y_NGHWWz71XCyvQnFo9BZJip7VeXiSCvtvYFRoFiOlMIkRaY8qqTssB3eHu6dOIF3GgvPeBd-Z8ev2SqiOSy0jwPEciMlWi0hHsy8HP0vCkJMJYgjlJjwpgAXjR8zxHYZt14E1q_kvh09jSuZ-W7l83SG3KzgYRppsCU41K3IAOjc40p-4o8UHIgIk2fVL2E_Sy4_pXwzdNp_AySEzPQxxTJmKllJ66WbJaz5M2RMkQIjgpVhFkYiV5q8TOwQ8_8Xy6QUcUDiq1dtZf1x2zUFwJvC0ICE9f2UdvBmWfMlbyk-MvSruDoCrux42_WSF9Ye-MlHvG5dZktBjqP30-fI1HedsCwNzgZxhx32PQXETn5aUAhqlNl91VPqnqfUGMRQ2-ik13vgF5H9KJaGjTJ_-rmhFPv17NFDKUx7PJv41_UVm5cgZjBTFln-mi9eIXRHl0WmRQQNCFYPnT58LcKVbijao2qVvh22TB-KKxsQSQO-mlw8ipUk44_U013wXk69g_Etsf4x4xuk8E',
    String? baseURL = 'https://dev-api.shae.ai',
    String? appToken =
        'egw9bnSf8TYwruUU0wlf0OAn689fgbEk5OKVFvhRnTu3vwSnheHuXD3N1iMi6RGzIcSAktKQGV1ndXJ4Nsp7FcUD2GndJ68dKoybchEF8HQ3rKoYmunZJIUe44hwryuP4Sr5Iecv3Hgi2zGmWryZCbHWpHg',
    String? version = 'v1',
  }) async {
    final baseUrl = FoodDiaryGroup.getBaseUrl(
      authToken: authToken,
      baseURL: baseURL,
      appToken: appToken,
      version: version,
    );

    final ffApiRequestBody = '''
{
  "date": "${escapeStringForJson(date)}",
  "mls": "${escapeStringForJson(mls)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Update Water Intake Per Date',
      apiUrl: '${baseUrl}/water/intake',
      callType: ApiCallType.POST,
      headers: {
        'Accept': 'application/json',
        'AppToken': '${appToken}',
        'App': 'shae',
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class ListFoodDiaryPerDateCall {
  Future<ApiCallResponse> call({
    String? date = '',
    String? authToken =
        'eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiIsImp0aSI6ImRhYzcxODFjZWVkYmFjNzc2M2E2ZjEzZTI2ZjQxZjQyNWZiZThhOTAzZWVmY2ZhMDQ5ZDExM2MzNjg1NTlmZDE2Y2U2OTcxMWE5MzVkOGMxIn0.eyJhdWQiOiIxIiwianRpIjoiZGFjNzE4MWNlZWRiYWM3NzYzYTZmMTNlMjZmNDFmNDI1ZmJlOGE5MDNlZWZjZmEwNDlkMTEzYzM2ODU1OWZkMTZjZTY5NzExYTkzNWQ4YzEiLCJpYXQiOjE3NTE5Njc1MjIsIm5iZiI6MTc1MTk2NzUyMiwiZXhwIjo0OTA3NjQxMTIxLCJzdWIiOiIzOTE2NSIsInNjb3BlcyI6WyIqIl19.WIspC7L75EVqfrc1-OVW2hE1lTXU2SOBTaZWfHjPcSp3KqN6pTshrek2u72BXyY-L1bMbWUuHFFnsw5xcz5z0iD_PLSa5lS-yAF0q5kgN64Lv_mHHYMPXkGkGOzc9McGNo5hYW-HoNVohNGXocrTqEJfT7M1y_NGHWWz71XCyvQnFo9BZJip7VeXiSCvtvYFRoFiOlMIkRaY8qqTssB3eHu6dOIF3GgvPeBd-Z8ev2SqiOSy0jwPEciMlWi0hHsy8HP0vCkJMJYgjlJjwpgAXjR8zxHYZt14E1q_kvh09jSuZ-W7l83SG3KzgYRppsCU41K3IAOjc40p-4o8UHIgIk2fVL2E_Sy4_pXwzdNp_AySEzPQxxTJmKllJ66WbJaz5M2RMkQIjgpVhFkYiV5q8TOwQ8_8Xy6QUcUDiq1dtZf1x2zUFwJvC0ICE9f2UdvBmWfMlbyk-MvSruDoCrux42_WSF9Ye-MlHvG5dZktBjqP30-fI1HedsCwNzgZxhx32PQXETn5aUAhqlNl91VPqnqfUGMRQ2-ik13vgF5H9KJaGjTJ_-rmhFPv17NFDKUx7PJv41_UVm5cgZjBTFln-mi9eIXRHl0WmRQQNCFYPnT58LcKVbijao2qVvh22TB-KKxsQSQO-mlw8ipUk44_U013wXk69g_Etsf4x4xuk8E',
    String? baseURL = 'https://dev-api.shae.ai',
    String? appToken =
        'egw9bnSf8TYwruUU0wlf0OAn689fgbEk5OKVFvhRnTu3vwSnheHuXD3N1iMi6RGzIcSAktKQGV1ndXJ4Nsp7FcUD2GndJ68dKoybchEF8HQ3rKoYmunZJIUe44hwryuP4Sr5Iecv3Hgi2zGmWryZCbHWpHg',
    String? version = 'v1',
  }) async {
    final baseUrl = FoodDiaryGroup.getBaseUrl(
      authToken: authToken,
      baseURL: baseURL,
      appToken: appToken,
      version: version,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'List food diary per date',
      apiUrl: '${baseUrl}/food/diary',
      callType: ApiCallType.GET,
      headers: {
        'Accept': 'application/json',
        'AppToken': '${appToken}',
        'App': 'shae',
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'date': date,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List? foodDiaryList(dynamic response) => getJsonField(
        response,
        r'''$''',
        true,
      ) as List?;
  List? foodDiaryMealList(dynamic response) => getJsonField(
        response,
        r'''$[:].mealtype''',
        true,
      ) as List?;
}

class GetUserDiaryGoalsCall {
  Future<ApiCallResponse> call({
    String? authToken =
        'eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiIsImp0aSI6ImRhYzcxODFjZWVkYmFjNzc2M2E2ZjEzZTI2ZjQxZjQyNWZiZThhOTAzZWVmY2ZhMDQ5ZDExM2MzNjg1NTlmZDE2Y2U2OTcxMWE5MzVkOGMxIn0.eyJhdWQiOiIxIiwianRpIjoiZGFjNzE4MWNlZWRiYWM3NzYzYTZmMTNlMjZmNDFmNDI1ZmJlOGE5MDNlZWZjZmEwNDlkMTEzYzM2ODU1OWZkMTZjZTY5NzExYTkzNWQ4YzEiLCJpYXQiOjE3NTE5Njc1MjIsIm5iZiI6MTc1MTk2NzUyMiwiZXhwIjo0OTA3NjQxMTIxLCJzdWIiOiIzOTE2NSIsInNjb3BlcyI6WyIqIl19.WIspC7L75EVqfrc1-OVW2hE1lTXU2SOBTaZWfHjPcSp3KqN6pTshrek2u72BXyY-L1bMbWUuHFFnsw5xcz5z0iD_PLSa5lS-yAF0q5kgN64Lv_mHHYMPXkGkGOzc9McGNo5hYW-HoNVohNGXocrTqEJfT7M1y_NGHWWz71XCyvQnFo9BZJip7VeXiSCvtvYFRoFiOlMIkRaY8qqTssB3eHu6dOIF3GgvPeBd-Z8ev2SqiOSy0jwPEciMlWi0hHsy8HP0vCkJMJYgjlJjwpgAXjR8zxHYZt14E1q_kvh09jSuZ-W7l83SG3KzgYRppsCU41K3IAOjc40p-4o8UHIgIk2fVL2E_Sy4_pXwzdNp_AySEzPQxxTJmKllJ66WbJaz5M2RMkQIjgpVhFkYiV5q8TOwQ8_8Xy6QUcUDiq1dtZf1x2zUFwJvC0ICE9f2UdvBmWfMlbyk-MvSruDoCrux42_WSF9Ye-MlHvG5dZktBjqP30-fI1HedsCwNzgZxhx32PQXETn5aUAhqlNl91VPqnqfUGMRQ2-ik13vgF5H9KJaGjTJ_-rmhFPv17NFDKUx7PJv41_UVm5cgZjBTFln-mi9eIXRHl0WmRQQNCFYPnT58LcKVbijao2qVvh22TB-KKxsQSQO-mlw8ipUk44_U013wXk69g_Etsf4x4xuk8E',
    String? baseURL = 'https://dev-api.shae.ai',
    String? appToken =
        'egw9bnSf8TYwruUU0wlf0OAn689fgbEk5OKVFvhRnTu3vwSnheHuXD3N1iMi6RGzIcSAktKQGV1ndXJ4Nsp7FcUD2GndJ68dKoybchEF8HQ3rKoYmunZJIUe44hwryuP4Sr5Iecv3Hgi2zGmWryZCbHWpHg',
    String? version = 'v1',
  }) async {
    final baseUrl = FoodDiaryGroup.getBaseUrl(
      authToken: authToken,
      baseURL: baseURL,
      appToken: appToken,
      version: version,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'Get User Diary Goals',
      apiUrl: '${baseUrl}/food/diary/goal',
      callType: ApiCallType.GET,
      headers: {
        'Accept': 'application/json',
        'AppToken': '${appToken}',
        'App': 'shae',
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

/// End Food Diary Group Code

/// Start Auth Group Code

class AuthGroup {
  static String getBaseUrl({
    String? baseURL = 'https://dev-api.shae.ai',
    String? appToken =
        'egw9bnSf8TYwruUU0wlf0OAn689fgbEk5OKVFvhRnTu3vwSnheHuXD3N1iMi6RGzIcSAktKQGV1ndXJ4Nsp7FcUD2GndJ68dKoybchEF8HQ3rKoYmunZJIUe44hwryuP4Sr5Iecv3Hgi2zGmWryZCbHWpHg',
    String? authToken =
        'eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiIsImp0aSI6ImRhYzcxODFjZWVkYmFjNzc2M2E2ZjEzZTI2ZjQxZjQyNWZiZThhOTAzZWVmY2ZhMDQ5ZDExM2MzNjg1NTlmZDE2Y2U2OTcxMWE5MzVkOGMxIn0.eyJhdWQiOiIxIiwianRpIjoiZGFjNzE4MWNlZWRiYWM3NzYzYTZmMTNlMjZmNDFmNDI1ZmJlOGE5MDNlZWZjZmEwNDlkMTEzYzM2ODU1OWZkMTZjZTY5NzExYTkzNWQ4YzEiLCJpYXQiOjE3NTE5Njc1MjIsIm5iZiI6MTc1MTk2NzUyMiwiZXhwIjo0OTA3NjQxMTIxLCJzdWIiOiIzOTE2NSIsInNjb3BlcyI6WyIqIl19.WIspC7L75EVqfrc1-OVW2hE1lTXU2SOBTaZWfHjPcSp3KqN6pTshrek2u72BXyY-L1bMbWUuHFFnsw5xcz5z0iD_PLSa5lS-yAF0q5kgN64Lv_mHHYMPXkGkGOzc9McGNo5hYW-HoNVohNGXocrTqEJfT7M1y_NGHWWz71XCyvQnFo9BZJip7VeXiSCvtvYFRoFiOlMIkRaY8qqTssB3eHu6dOIF3GgvPeBd-Z8ev2SqiOSy0jwPEciMlWi0hHsy8HP0vCkJMJYgjlJjwpgAXjR8zxHYZt14E1q_kvh09jSuZ-W7l83SG3KzgYRppsCU41K3IAOjc40p-4o8UHIgIk2fVL2E_Sy4_pXwzdNp_AySEzPQxxTJmKllJ66WbJaz5M2RMkQIjgpVhFkYiV5q8TOwQ8_8Xy6QUcUDiq1dtZf1x2zUFwJvC0ICE9f2UdvBmWfMlbyk-MvSruDoCrux42_WSF9Ye-MlHvG5dZktBjqP30-fI1HedsCwNzgZxhx32PQXETn5aUAhqlNl91VPqnqfUGMRQ2-ik13vgF5H9KJaGjTJ_-rmhFPv17NFDKUx7PJv41_UVm5cgZjBTFln-mi9eIXRHl0WmRQQNCFYPnT58LcKVbijao2qVvh22TB-KKxsQSQO-mlw8ipUk44_U013wXk69g_Etsf4x4xuk8E',
  }) =>
      '${baseURL}';
  static Map<String, String> headers = {
    'App': 'shae',
    'AppToken': '[appToken]',
    'Authorization': 'Bearer [authToken]',
  };
  static PostAuthTokenCall postAuthTokenCall = PostAuthTokenCall();
}

class PostAuthTokenCall {
  Future<ApiCallResponse> call({
    String? grantType = '',
    String? clientId = '',
    String? clientSecret = '',
    String? username = '',
    String? password = '',
    String? baseURL = 'https://dev-api.shae.ai',
    String? appToken =
        'egw9bnSf8TYwruUU0wlf0OAn689fgbEk5OKVFvhRnTu3vwSnheHuXD3N1iMi6RGzIcSAktKQGV1ndXJ4Nsp7FcUD2GndJ68dKoybchEF8HQ3rKoYmunZJIUe44hwryuP4Sr5Iecv3Hgi2zGmWryZCbHWpHg',
    String? authToken =
        'eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiIsImp0aSI6ImRhYzcxODFjZWVkYmFjNzc2M2E2ZjEzZTI2ZjQxZjQyNWZiZThhOTAzZWVmY2ZhMDQ5ZDExM2MzNjg1NTlmZDE2Y2U2OTcxMWE5MzVkOGMxIn0.eyJhdWQiOiIxIiwianRpIjoiZGFjNzE4MWNlZWRiYWM3NzYzYTZmMTNlMjZmNDFmNDI1ZmJlOGE5MDNlZWZjZmEwNDlkMTEzYzM2ODU1OWZkMTZjZTY5NzExYTkzNWQ4YzEiLCJpYXQiOjE3NTE5Njc1MjIsIm5iZiI6MTc1MTk2NzUyMiwiZXhwIjo0OTA3NjQxMTIxLCJzdWIiOiIzOTE2NSIsInNjb3BlcyI6WyIqIl19.WIspC7L75EVqfrc1-OVW2hE1lTXU2SOBTaZWfHjPcSp3KqN6pTshrek2u72BXyY-L1bMbWUuHFFnsw5xcz5z0iD_PLSa5lS-yAF0q5kgN64Lv_mHHYMPXkGkGOzc9McGNo5hYW-HoNVohNGXocrTqEJfT7M1y_NGHWWz71XCyvQnFo9BZJip7VeXiSCvtvYFRoFiOlMIkRaY8qqTssB3eHu6dOIF3GgvPeBd-Z8ev2SqiOSy0jwPEciMlWi0hHsy8HP0vCkJMJYgjlJjwpgAXjR8zxHYZt14E1q_kvh09jSuZ-W7l83SG3KzgYRppsCU41K3IAOjc40p-4o8UHIgIk2fVL2E_Sy4_pXwzdNp_AySEzPQxxTJmKllJ66WbJaz5M2RMkQIjgpVhFkYiV5q8TOwQ8_8Xy6QUcUDiq1dtZf1x2zUFwJvC0ICE9f2UdvBmWfMlbyk-MvSruDoCrux42_WSF9Ye-MlHvG5dZktBjqP30-fI1HedsCwNzgZxhx32PQXETn5aUAhqlNl91VPqnqfUGMRQ2-ik13vgF5H9KJaGjTJ_-rmhFPv17NFDKUx7PJv41_UVm5cgZjBTFln-mi9eIXRHl0WmRQQNCFYPnT58LcKVbijao2qVvh22TB-KKxsQSQO-mlw8ipUk44_U013wXk69g_Etsf4x4xuk8E',
  }) async {
    final baseUrl = AuthGroup.getBaseUrl(
      baseURL: baseURL,
      appToken: appToken,
      authToken: authToken,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'Post Auth Token',
      apiUrl: '${baseUrl}/oauth/token',
      callType: ApiCallType.POST,
      headers: {
        'App': 'shae',
        'AppToken': '${appToken}',
        'Authorization': 'Bearer ${authToken}',
        'Content-Type': 'application/x-www-form-urlencoded',
      },
      params: {
        'grant_type': grantType,
        'client_id': clientId,
        'client_secret': clientSecret,
        'username': username,
        'password': password,
      },
      bodyType: BodyType.X_WWW_FORM_URL_ENCODED,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  String? authToken(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.access_token''',
      ));
  String? refreshToken(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.refresh_token''',
      ));
  int? expiresOn(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.expires_in''',
      ));
}

/// End Auth Group Code

/// Start Chronobiology New Group Code

class ChronobiologyNewGroup {
  static String getBaseUrl({
    String? baseURL = 'https://api2.shae.ai/api:food',
    String? appTokenNew =
        'egw9bnSf8TYwruUU0wlf0OAn689fgbEk5OKVFvhRnTu3vwSnheHuXD3N1iMi6RGzIcSAktKQGV1ndXJ4Nsp7FcUD2GndJ68dKoybchEF8HQ3rKoYmunZJIUe44hwryuP4Sr5Iecv3Hgi2zGmWryZCbHWpHg',
    String? authTokenNew =
        'eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiIsImp0aSI6ImRhYzcxODFjZWVkYmFjNzc2M2E2ZjEzZTI2ZjQxZjQyNWZiZThhOTAzZWVmY2ZhMDQ5ZDExM2MzNjg1NTlmZDE2Y2U2OTcxMWE5MzVkOGMxIn0.eyJhdWQiOiIxIiwianRpIjoiZGFjNzE4MWNlZWRiYWM3NzYzYTZmMTNlMjZmNDFmNDI1ZmJlOGE5MDNlZWZjZmEwNDlkMTEzYzM2ODU1OWZkMTZjZTY5NzExYTkzNWQ4YzEiLCJpYXQiOjE3NTE5Njc1MjIsIm5iZiI6MTc1MTk2NzUyMiwiZXhwIjo0OTA3NjQxMTIxLCJzdWIiOiIzOTE2NSIsInNjb3BlcyI6WyIqIl19.WIspC7L75EVqfrc1-OVW2hE1lTXU2SOBTaZWfHjPcSp3KqN6pTshrek2u72BXyY-L1bMbWUuHFFnsw5xcz5z0iD_PLSa5lS-yAF0q5kgN64Lv_mHHYMPXkGkGOzc9McGNo5hYW-HoNVohNGXocrTqEJfT7M1y_NGHWWz71XCyvQnFo9BZJip7VeXiSCvtvYFRoFiOlMIkRaY8qqTssB3eHu6dOIF3GgvPeBd-Z8ev2SqiOSy0jwPEciMlWi0hHsy8HP0vCkJMJYgjlJjwpgAXjR8zxHYZt14E1q_kvh09jSuZ-W7l83SG3KzgYRppsCU41K3IAOjc40p-4o8UHIgIk2fVL2E_Sy4_pXwzdNp_AySEzPQxxTJmKllJ66WbJaz5M2RMkQIjgpVhFkYiV5q8TOwQ8_8Xy6QUcUDiq1dtZf1x2zUFwJvC0ICE9f2UdvBmWfMlbyk-MvSruDoCrux42_WSF9Ye-MlHvG5dZktBjqP30-fI1HedsCwNzgZxhx32PQXETn5aUAhqlNl91VPqnqfUGMRQ2-ik13vgF5H9KJaGjTJ_-rmhFPv17NFDKUx7PJv41_UVm5cgZjBTFln-mi9eIXRHl0WmRQQNCFYPnT58LcKVbijao2qVvh22TB-KKxsQSQO-mlw8ipUk44_U013wXk69g_Etsf4x4xuk8E',
  }) =>
      '${baseURL}';
  static Map<String, String> headers = {
    'AppToken': '[appTokenNew]',
    'Authorization': 'Bearer [authTokenNew]',
    'Content-Type': 'application/json',
    'App': 'shae',
  };
  static GetChronoCall getChronoCall = GetChronoCall();
}

class GetChronoCall {
  Future<ApiCallResponse> call({
    String? appToken =
        'egw9bnSf8TYwruUU0wlf0OAn689fgbEk5OKVFvhRnTu3vwSnheHuXD3N1iMi6RGzIcSAktKQGV1ndXJ4Nsp7FcUD2GndJ68dKoybchEF8HQ3rKoYmunZJIUe44hwryuP4Sr5Iecv3Hgi2zGmWryZCbHWpHg',
    String? baseURL = 'https://api2.shae.ai/api:food',
    String? appTokenNew =
        'egw9bnSf8TYwruUU0wlf0OAn689fgbEk5OKVFvhRnTu3vwSnheHuXD3N1iMi6RGzIcSAktKQGV1ndXJ4Nsp7FcUD2GndJ68dKoybchEF8HQ3rKoYmunZJIUe44hwryuP4Sr5Iecv3Hgi2zGmWryZCbHWpHg',
    String? authTokenNew =
        'eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiIsImp0aSI6ImRhYzcxODFjZWVkYmFjNzc2M2E2ZjEzZTI2ZjQxZjQyNWZiZThhOTAzZWVmY2ZhMDQ5ZDExM2MzNjg1NTlmZDE2Y2U2OTcxMWE5MzVkOGMxIn0.eyJhdWQiOiIxIiwianRpIjoiZGFjNzE4MWNlZWRiYWM3NzYzYTZmMTNlMjZmNDFmNDI1ZmJlOGE5MDNlZWZjZmEwNDlkMTEzYzM2ODU1OWZkMTZjZTY5NzExYTkzNWQ4YzEiLCJpYXQiOjE3NTE5Njc1MjIsIm5iZiI6MTc1MTk2NzUyMiwiZXhwIjo0OTA3NjQxMTIxLCJzdWIiOiIzOTE2NSIsInNjb3BlcyI6WyIqIl19.WIspC7L75EVqfrc1-OVW2hE1lTXU2SOBTaZWfHjPcSp3KqN6pTshrek2u72BXyY-L1bMbWUuHFFnsw5xcz5z0iD_PLSa5lS-yAF0q5kgN64Lv_mHHYMPXkGkGOzc9McGNo5hYW-HoNVohNGXocrTqEJfT7M1y_NGHWWz71XCyvQnFo9BZJip7VeXiSCvtvYFRoFiOlMIkRaY8qqTssB3eHu6dOIF3GgvPeBd-Z8ev2SqiOSy0jwPEciMlWi0hHsy8HP0vCkJMJYgjlJjwpgAXjR8zxHYZt14E1q_kvh09jSuZ-W7l83SG3KzgYRppsCU41K3IAOjc40p-4o8UHIgIk2fVL2E_Sy4_pXwzdNp_AySEzPQxxTJmKllJ66WbJaz5M2RMkQIjgpVhFkYiV5q8TOwQ8_8Xy6QUcUDiq1dtZf1x2zUFwJvC0ICE9f2UdvBmWfMlbyk-MvSruDoCrux42_WSF9Ye-MlHvG5dZktBjqP30-fI1HedsCwNzgZxhx32PQXETn5aUAhqlNl91VPqnqfUGMRQ2-ik13vgF5H9KJaGjTJ_-rmhFPv17NFDKUx7PJv41_UVm5cgZjBTFln-mi9eIXRHl0WmRQQNCFYPnT58LcKVbijao2qVvh22TB-KKxsQSQO-mlw8ipUk44_U013wXk69g_Etsf4x4xuk8E',
  }) async {
    final baseUrl = ChronobiologyNewGroup.getBaseUrl(
      baseURL: baseURL,
      appTokenNew: appTokenNew,
      authTokenNew: authTokenNew,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'Get Chrono',
      apiUrl: '${baseUrl}/chrono',
      callType: ApiCallType.GET,
      headers: {
        'AppToken': '${appTokenNew}',
        'Authorization': 'Bearer ${authTokenNew}',
        'Content-Type': 'application/json',
        'App': 'shae',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

/// End Chronobiology New Group Code

/// Start Food List New Group Code

class FoodListNewGroup {
  static String getBaseUrl({
    String? baseURL = 'https://api2.shae.ai/api:food',
    String? appTokenNew =
        'egw9bnSf8TYwruUU0wlf0OAn689fgbEk5OKVFvhRnTu3vwSnheHuXD3N1iMi6RGzIcSAktKQGV1ndXJ4Nsp7FcUD2GndJ68dKoybchEF8HQ3rKoYmunZJIUe44hwryuP4Sr5Iecv3Hgi2zGmWryZCbHWpHg',
    String? authTokenNew =
        'eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiIsImp0aSI6ImU4YmZlNGYxOTMwNDYxZjAyOWJjMzlmODVjZGM5YTA1Nzk0Yjg0NTU1NDBkYzIzNTgxY2E5MWRmYzRlY2VlZTkyYTc1MDQzNzNmYTMxNDg2In0.eyJhdWQiOiIxIiwianRpIjoiZThiZmU0ZjE5MzA0NjFmMDI5YmMzOWY4NWNkYzlhMDU3OTRiODQ1NTU0MGRjMjM1ODFjYTkxZGZjNGVjZWVlOTJhNzUwNDM3M2ZhMzE0ODYiLCJpYXQiOjE3NjE1NDgwMDMsIm5iZiI6MTc2MTU0ODAwMywiZXhwIjo0OTE3MjIxNjAyLCJzdWIiOiIzOTE2NSIsInNjb3BlcyI6W119.JMXIJ5DAZAcb7ONZN0jQVu_7xzH24pG4TeD1lP3pwi5g9Esi--2KsY22_p7o4E5EWfqKqWwl8SB6351_Nh-OGweRuDCFDJs89YEFYh9qtb6uPORAlly7KJbhCF-zgvk97a5SFZLrrBj3uftAzIO9-FEPXgtUnT67oUrC1C5ZVKmz3Ie-dItYhGb8OqEL0AoiFAGVOayjQaxYAxuXsqUV1eM21aa2y7nvOHats3fxDmeJGrEQj6s_77kZmWWK_nfdCnrJOevBiOyrbP35Ofh0EFnNIHv0nqyicQyzP0CkIv7fOSiUFmbwB8SjxwXdOhLIX3vu25avt9EnDvzfqw7DISg9IO_PY8xCcyi1Vp4B6CPLXdxkVMdQ90_iwVgghGIWAuLdK_sWDHROAQ6DgdLFupfo8q5c9pUYKc6Hjo1YcJObev0dz9t72aW3M5OnYKfmWSZr7-z5DuBJWryZlKtU9uWZgUl3VArwOH7bf1AMyNEGzngoB1jsl-KKzqkVQkyemlKCkj5spyniDf3M0EYy90QDX3CEtlACgcEM1p7FYssUtJEdo4m7F4pjceE_fi4v9eUBaak2d3_L7nCZmSy-HjfP62dYZ9RSj9WM9TC9K05AjyCEA7zmixaGmiFlAfY5E74pygMX4crixvjDoYPXgQ264C6vuysRYXRW79TOXxA',
  }) =>
      '${baseURL}';
  static Map<String, String> headers = {
    'Content-type': 'application/json',
    'AppToken': '[appTokenNew]',
    'Authorization': 'Bearer [authTokenNew]',
    'App': 'shae',
  };
  static GETFoodListCall gETFoodListCall = GETFoodListCall();
  static GETFoodDiaryCall gETFoodDiaryCall = GETFoodDiaryCall();
  static GETFoodDiaryMealPrefCall gETFoodDiaryMealPrefCall =
      GETFoodDiaryMealPrefCall();
  static GETFoodCategoriesCall gETFoodCategoriesCall = GETFoodCategoriesCall();
  static GETFoodPrepDetailsCall gETFoodPrepDetailsCall =
      GETFoodPrepDetailsCall();
  static POSTFoodComponentMarkAsAllergyCall pOSTFoodComponentMarkAsAllergyCall =
      POSTFoodComponentMarkAsAllergyCall();
  static GETShoppingBasketListCall gETShoppingBasketListCall =
      GETShoppingBasketListCall();
  static POSTAddFoodToShoppingBasketCall pOSTAddFoodToShoppingBasketCall =
      POSTAddFoodToShoppingBasketCall();
}

class GETFoodListCall {
  Future<ApiCallResponse> call({
    int? page = 1,
    String? baseURL = 'https://api2.shae.ai/api:food',
    String? appTokenNew =
        'egw9bnSf8TYwruUU0wlf0OAn689fgbEk5OKVFvhRnTu3vwSnheHuXD3N1iMi6RGzIcSAktKQGV1ndXJ4Nsp7FcUD2GndJ68dKoybchEF8HQ3rKoYmunZJIUe44hwryuP4Sr5Iecv3Hgi2zGmWryZCbHWpHg',
    String? authTokenNew =
        'eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiIsImp0aSI6ImU4YmZlNGYxOTMwNDYxZjAyOWJjMzlmODVjZGM5YTA1Nzk0Yjg0NTU1NDBkYzIzNTgxY2E5MWRmYzRlY2VlZTkyYTc1MDQzNzNmYTMxNDg2In0.eyJhdWQiOiIxIiwianRpIjoiZThiZmU0ZjE5MzA0NjFmMDI5YmMzOWY4NWNkYzlhMDU3OTRiODQ1NTU0MGRjMjM1ODFjYTkxZGZjNGVjZWVlOTJhNzUwNDM3M2ZhMzE0ODYiLCJpYXQiOjE3NjE1NDgwMDMsIm5iZiI6MTc2MTU0ODAwMywiZXhwIjo0OTE3MjIxNjAyLCJzdWIiOiIzOTE2NSIsInNjb3BlcyI6W119.JMXIJ5DAZAcb7ONZN0jQVu_7xzH24pG4TeD1lP3pwi5g9Esi--2KsY22_p7o4E5EWfqKqWwl8SB6351_Nh-OGweRuDCFDJs89YEFYh9qtb6uPORAlly7KJbhCF-zgvk97a5SFZLrrBj3uftAzIO9-FEPXgtUnT67oUrC1C5ZVKmz3Ie-dItYhGb8OqEL0AoiFAGVOayjQaxYAxuXsqUV1eM21aa2y7nvOHats3fxDmeJGrEQj6s_77kZmWWK_nfdCnrJOevBiOyrbP35Ofh0EFnNIHv0nqyicQyzP0CkIv7fOSiUFmbwB8SjxwXdOhLIX3vu25avt9EnDvzfqw7DISg9IO_PY8xCcyi1Vp4B6CPLXdxkVMdQ90_iwVgghGIWAuLdK_sWDHROAQ6DgdLFupfo8q5c9pUYKc6Hjo1YcJObev0dz9t72aW3M5OnYKfmWSZr7-z5DuBJWryZlKtU9uWZgUl3VArwOH7bf1AMyNEGzngoB1jsl-KKzqkVQkyemlKCkj5spyniDf3M0EYy90QDX3CEtlACgcEM1p7FYssUtJEdo4m7F4pjceE_fi4v9eUBaak2d3_L7nCZmSy-HjfP62dYZ9RSj9WM9TC9K05AjyCEA7zmixaGmiFlAfY5E74pygMX4crixvjDoYPXgQ264C6vuysRYXRW79TOXxA',
  }) async {
    final baseUrl = FoodListNewGroup.getBaseUrl(
      baseURL: baseURL,
      appTokenNew: appTokenNew,
      authTokenNew: authTokenNew,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'GET Food List',
      apiUrl: '${baseUrl}/food/list',
      callType: ApiCallType.GET,
      headers: {
        'Content-type': 'application/json',
        'AppToken': '${appTokenNew}',
        'Authorization': 'Bearer ${authTokenNew}',
        'App': 'shae',
      },
      params: {
        'page': page,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class GETFoodDiaryCall {
  Future<ApiCallResponse> call({
    String? baseURL = 'https://api2.shae.ai/api:food',
    String? appTokenNew =
        'egw9bnSf8TYwruUU0wlf0OAn689fgbEk5OKVFvhRnTu3vwSnheHuXD3N1iMi6RGzIcSAktKQGV1ndXJ4Nsp7FcUD2GndJ68dKoybchEF8HQ3rKoYmunZJIUe44hwryuP4Sr5Iecv3Hgi2zGmWryZCbHWpHg',
    String? authTokenNew =
        'eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiIsImp0aSI6ImU4YmZlNGYxOTMwNDYxZjAyOWJjMzlmODVjZGM5YTA1Nzk0Yjg0NTU1NDBkYzIzNTgxY2E5MWRmYzRlY2VlZTkyYTc1MDQzNzNmYTMxNDg2In0.eyJhdWQiOiIxIiwianRpIjoiZThiZmU0ZjE5MzA0NjFmMDI5YmMzOWY4NWNkYzlhMDU3OTRiODQ1NTU0MGRjMjM1ODFjYTkxZGZjNGVjZWVlOTJhNzUwNDM3M2ZhMzE0ODYiLCJpYXQiOjE3NjE1NDgwMDMsIm5iZiI6MTc2MTU0ODAwMywiZXhwIjo0OTE3MjIxNjAyLCJzdWIiOiIzOTE2NSIsInNjb3BlcyI6W119.JMXIJ5DAZAcb7ONZN0jQVu_7xzH24pG4TeD1lP3pwi5g9Esi--2KsY22_p7o4E5EWfqKqWwl8SB6351_Nh-OGweRuDCFDJs89YEFYh9qtb6uPORAlly7KJbhCF-zgvk97a5SFZLrrBj3uftAzIO9-FEPXgtUnT67oUrC1C5ZVKmz3Ie-dItYhGb8OqEL0AoiFAGVOayjQaxYAxuXsqUV1eM21aa2y7nvOHats3fxDmeJGrEQj6s_77kZmWWK_nfdCnrJOevBiOyrbP35Ofh0EFnNIHv0nqyicQyzP0CkIv7fOSiUFmbwB8SjxwXdOhLIX3vu25avt9EnDvzfqw7DISg9IO_PY8xCcyi1Vp4B6CPLXdxkVMdQ90_iwVgghGIWAuLdK_sWDHROAQ6DgdLFupfo8q5c9pUYKc6Hjo1YcJObev0dz9t72aW3M5OnYKfmWSZr7-z5DuBJWryZlKtU9uWZgUl3VArwOH7bf1AMyNEGzngoB1jsl-KKzqkVQkyemlKCkj5spyniDf3M0EYy90QDX3CEtlACgcEM1p7FYssUtJEdo4m7F4pjceE_fi4v9eUBaak2d3_L7nCZmSy-HjfP62dYZ9RSj9WM9TC9K05AjyCEA7zmixaGmiFlAfY5E74pygMX4crixvjDoYPXgQ264C6vuysRYXRW79TOXxA',
  }) async {
    final baseUrl = FoodListNewGroup.getBaseUrl(
      baseURL: baseURL,
      appTokenNew: appTokenNew,
      authTokenNew: authTokenNew,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'GET Food Diary',
      apiUrl: '${baseUrl}/food/diary-test',
      callType: ApiCallType.GET,
      headers: {
        'Content-type': 'application/json',
        'AppToken': '${appTokenNew}',
        'Authorization': 'Bearer ${authTokenNew}',
        'App': 'shae',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class GETFoodDiaryMealPrefCall {
  Future<ApiCallResponse> call({
    String? baseURL = 'https://api2.shae.ai/api:food',
    String? appTokenNew =
        'egw9bnSf8TYwruUU0wlf0OAn689fgbEk5OKVFvhRnTu3vwSnheHuXD3N1iMi6RGzIcSAktKQGV1ndXJ4Nsp7FcUD2GndJ68dKoybchEF8HQ3rKoYmunZJIUe44hwryuP4Sr5Iecv3Hgi2zGmWryZCbHWpHg',
    String? authTokenNew =
        'eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiIsImp0aSI6ImU4YmZlNGYxOTMwNDYxZjAyOWJjMzlmODVjZGM5YTA1Nzk0Yjg0NTU1NDBkYzIzNTgxY2E5MWRmYzRlY2VlZTkyYTc1MDQzNzNmYTMxNDg2In0.eyJhdWQiOiIxIiwianRpIjoiZThiZmU0ZjE5MzA0NjFmMDI5YmMzOWY4NWNkYzlhMDU3OTRiODQ1NTU0MGRjMjM1ODFjYTkxZGZjNGVjZWVlOTJhNzUwNDM3M2ZhMzE0ODYiLCJpYXQiOjE3NjE1NDgwMDMsIm5iZiI6MTc2MTU0ODAwMywiZXhwIjo0OTE3MjIxNjAyLCJzdWIiOiIzOTE2NSIsInNjb3BlcyI6W119.JMXIJ5DAZAcb7ONZN0jQVu_7xzH24pG4TeD1lP3pwi5g9Esi--2KsY22_p7o4E5EWfqKqWwl8SB6351_Nh-OGweRuDCFDJs89YEFYh9qtb6uPORAlly7KJbhCF-zgvk97a5SFZLrrBj3uftAzIO9-FEPXgtUnT67oUrC1C5ZVKmz3Ie-dItYhGb8OqEL0AoiFAGVOayjQaxYAxuXsqUV1eM21aa2y7nvOHats3fxDmeJGrEQj6s_77kZmWWK_nfdCnrJOevBiOyrbP35Ofh0EFnNIHv0nqyicQyzP0CkIv7fOSiUFmbwB8SjxwXdOhLIX3vu25avt9EnDvzfqw7DISg9IO_PY8xCcyi1Vp4B6CPLXdxkVMdQ90_iwVgghGIWAuLdK_sWDHROAQ6DgdLFupfo8q5c9pUYKc6Hjo1YcJObev0dz9t72aW3M5OnYKfmWSZr7-z5DuBJWryZlKtU9uWZgUl3VArwOH7bf1AMyNEGzngoB1jsl-KKzqkVQkyemlKCkj5spyniDf3M0EYy90QDX3CEtlACgcEM1p7FYssUtJEdo4m7F4pjceE_fi4v9eUBaak2d3_L7nCZmSy-HjfP62dYZ9RSj9WM9TC9K05AjyCEA7zmixaGmiFlAfY5E74pygMX4crixvjDoYPXgQ264C6vuysRYXRW79TOXxA',
  }) async {
    final baseUrl = FoodListNewGroup.getBaseUrl(
      baseURL: baseURL,
      appTokenNew: appTokenNew,
      authTokenNew: authTokenNew,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'GET Food Diary Meal Pref',
      apiUrl: '${baseUrl}/food/diary/meal/pref',
      callType: ApiCallType.GET,
      headers: {
        'Content-type': 'application/json',
        'AppToken': '${appTokenNew}',
        'Authorization': 'Bearer ${authTokenNew}',
        'App': 'shae',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class GETFoodCategoriesCall {
  Future<ApiCallResponse> call({
    String? baseURL = 'https://api2.shae.ai/api:food',
    String? appTokenNew =
        'egw9bnSf8TYwruUU0wlf0OAn689fgbEk5OKVFvhRnTu3vwSnheHuXD3N1iMi6RGzIcSAktKQGV1ndXJ4Nsp7FcUD2GndJ68dKoybchEF8HQ3rKoYmunZJIUe44hwryuP4Sr5Iecv3Hgi2zGmWryZCbHWpHg',
    String? authTokenNew =
        'eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiIsImp0aSI6ImU4YmZlNGYxOTMwNDYxZjAyOWJjMzlmODVjZGM5YTA1Nzk0Yjg0NTU1NDBkYzIzNTgxY2E5MWRmYzRlY2VlZTkyYTc1MDQzNzNmYTMxNDg2In0.eyJhdWQiOiIxIiwianRpIjoiZThiZmU0ZjE5MzA0NjFmMDI5YmMzOWY4NWNkYzlhMDU3OTRiODQ1NTU0MGRjMjM1ODFjYTkxZGZjNGVjZWVlOTJhNzUwNDM3M2ZhMzE0ODYiLCJpYXQiOjE3NjE1NDgwMDMsIm5iZiI6MTc2MTU0ODAwMywiZXhwIjo0OTE3MjIxNjAyLCJzdWIiOiIzOTE2NSIsInNjb3BlcyI6W119.JMXIJ5DAZAcb7ONZN0jQVu_7xzH24pG4TeD1lP3pwi5g9Esi--2KsY22_p7o4E5EWfqKqWwl8SB6351_Nh-OGweRuDCFDJs89YEFYh9qtb6uPORAlly7KJbhCF-zgvk97a5SFZLrrBj3uftAzIO9-FEPXgtUnT67oUrC1C5ZVKmz3Ie-dItYhGb8OqEL0AoiFAGVOayjQaxYAxuXsqUV1eM21aa2y7nvOHats3fxDmeJGrEQj6s_77kZmWWK_nfdCnrJOevBiOyrbP35Ofh0EFnNIHv0nqyicQyzP0CkIv7fOSiUFmbwB8SjxwXdOhLIX3vu25avt9EnDvzfqw7DISg9IO_PY8xCcyi1Vp4B6CPLXdxkVMdQ90_iwVgghGIWAuLdK_sWDHROAQ6DgdLFupfo8q5c9pUYKc6Hjo1YcJObev0dz9t72aW3M5OnYKfmWSZr7-z5DuBJWryZlKtU9uWZgUl3VArwOH7bf1AMyNEGzngoB1jsl-KKzqkVQkyemlKCkj5spyniDf3M0EYy90QDX3CEtlACgcEM1p7FYssUtJEdo4m7F4pjceE_fi4v9eUBaak2d3_L7nCZmSy-HjfP62dYZ9RSj9WM9TC9K05AjyCEA7zmixaGmiFlAfY5E74pygMX4crixvjDoYPXgQ264C6vuysRYXRW79TOXxA',
  }) async {
    final baseUrl = FoodListNewGroup.getBaseUrl(
      baseURL: baseURL,
      appTokenNew: appTokenNew,
      authTokenNew: authTokenNew,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'GET Food Categories',
      apiUrl: '${baseUrl}/food/categories',
      callType: ApiCallType.GET,
      headers: {
        'Content-type': 'application/json',
        'AppToken': '${appTokenNew}',
        'Authorization': 'Bearer ${authTokenNew}',
        'App': 'shae',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class GETFoodPrepDetailsCall {
  Future<ApiCallResponse> call({
    int? id,
    String? baseURL = 'https://api2.shae.ai/api:food',
    String? appTokenNew =
        'egw9bnSf8TYwruUU0wlf0OAn689fgbEk5OKVFvhRnTu3vwSnheHuXD3N1iMi6RGzIcSAktKQGV1ndXJ4Nsp7FcUD2GndJ68dKoybchEF8HQ3rKoYmunZJIUe44hwryuP4Sr5Iecv3Hgi2zGmWryZCbHWpHg',
    String? authTokenNew =
        'eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiIsImp0aSI6ImU4YmZlNGYxOTMwNDYxZjAyOWJjMzlmODVjZGM5YTA1Nzk0Yjg0NTU1NDBkYzIzNTgxY2E5MWRmYzRlY2VlZTkyYTc1MDQzNzNmYTMxNDg2In0.eyJhdWQiOiIxIiwianRpIjoiZThiZmU0ZjE5MzA0NjFmMDI5YmMzOWY4NWNkYzlhMDU3OTRiODQ1NTU0MGRjMjM1ODFjYTkxZGZjNGVjZWVlOTJhNzUwNDM3M2ZhMzE0ODYiLCJpYXQiOjE3NjE1NDgwMDMsIm5iZiI6MTc2MTU0ODAwMywiZXhwIjo0OTE3MjIxNjAyLCJzdWIiOiIzOTE2NSIsInNjb3BlcyI6W119.JMXIJ5DAZAcb7ONZN0jQVu_7xzH24pG4TeD1lP3pwi5g9Esi--2KsY22_p7o4E5EWfqKqWwl8SB6351_Nh-OGweRuDCFDJs89YEFYh9qtb6uPORAlly7KJbhCF-zgvk97a5SFZLrrBj3uftAzIO9-FEPXgtUnT67oUrC1C5ZVKmz3Ie-dItYhGb8OqEL0AoiFAGVOayjQaxYAxuXsqUV1eM21aa2y7nvOHats3fxDmeJGrEQj6s_77kZmWWK_nfdCnrJOevBiOyrbP35Ofh0EFnNIHv0nqyicQyzP0CkIv7fOSiUFmbwB8SjxwXdOhLIX3vu25avt9EnDvzfqw7DISg9IO_PY8xCcyi1Vp4B6CPLXdxkVMdQ90_iwVgghGIWAuLdK_sWDHROAQ6DgdLFupfo8q5c9pUYKc6Hjo1YcJObev0dz9t72aW3M5OnYKfmWSZr7-z5DuBJWryZlKtU9uWZgUl3VArwOH7bf1AMyNEGzngoB1jsl-KKzqkVQkyemlKCkj5spyniDf3M0EYy90QDX3CEtlACgcEM1p7FYssUtJEdo4m7F4pjceE_fi4v9eUBaak2d3_L7nCZmSy-HjfP62dYZ9RSj9WM9TC9K05AjyCEA7zmixaGmiFlAfY5E74pygMX4crixvjDoYPXgQ264C6vuysRYXRW79TOXxA',
  }) async {
    final baseUrl = FoodListNewGroup.getBaseUrl(
      baseURL: baseURL,
      appTokenNew: appTokenNew,
      authTokenNew: authTokenNew,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'GET Food Prep Details',
      apiUrl: '${baseUrl}/food/prep/${id}',
      callType: ApiCallType.GET,
      headers: {
        'Content-type': 'application/json',
        'AppToken': '${appTokenNew}',
        'Authorization': 'Bearer ${authTokenNew}',
        'App': 'shae',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class POSTFoodComponentMarkAsAllergyCall {
  Future<ApiCallResponse> call({
    int? id,
    String? baseURL = 'https://api2.shae.ai/api:food',
    String? appTokenNew =
        'egw9bnSf8TYwruUU0wlf0OAn689fgbEk5OKVFvhRnTu3vwSnheHuXD3N1iMi6RGzIcSAktKQGV1ndXJ4Nsp7FcUD2GndJ68dKoybchEF8HQ3rKoYmunZJIUe44hwryuP4Sr5Iecv3Hgi2zGmWryZCbHWpHg',
    String? authTokenNew =
        'eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiIsImp0aSI6ImU4YmZlNGYxOTMwNDYxZjAyOWJjMzlmODVjZGM5YTA1Nzk0Yjg0NTU1NDBkYzIzNTgxY2E5MWRmYzRlY2VlZTkyYTc1MDQzNzNmYTMxNDg2In0.eyJhdWQiOiIxIiwianRpIjoiZThiZmU0ZjE5MzA0NjFmMDI5YmMzOWY4NWNkYzlhMDU3OTRiODQ1NTU0MGRjMjM1ODFjYTkxZGZjNGVjZWVlOTJhNzUwNDM3M2ZhMzE0ODYiLCJpYXQiOjE3NjE1NDgwMDMsIm5iZiI6MTc2MTU0ODAwMywiZXhwIjo0OTE3MjIxNjAyLCJzdWIiOiIzOTE2NSIsInNjb3BlcyI6W119.JMXIJ5DAZAcb7ONZN0jQVu_7xzH24pG4TeD1lP3pwi5g9Esi--2KsY22_p7o4E5EWfqKqWwl8SB6351_Nh-OGweRuDCFDJs89YEFYh9qtb6uPORAlly7KJbhCF-zgvk97a5SFZLrrBj3uftAzIO9-FEPXgtUnT67oUrC1C5ZVKmz3Ie-dItYhGb8OqEL0AoiFAGVOayjQaxYAxuXsqUV1eM21aa2y7nvOHats3fxDmeJGrEQj6s_77kZmWWK_nfdCnrJOevBiOyrbP35Ofh0EFnNIHv0nqyicQyzP0CkIv7fOSiUFmbwB8SjxwXdOhLIX3vu25avt9EnDvzfqw7DISg9IO_PY8xCcyi1Vp4B6CPLXdxkVMdQ90_iwVgghGIWAuLdK_sWDHROAQ6DgdLFupfo8q5c9pUYKc6Hjo1YcJObev0dz9t72aW3M5OnYKfmWSZr7-z5DuBJWryZlKtU9uWZgUl3VArwOH7bf1AMyNEGzngoB1jsl-KKzqkVQkyemlKCkj5spyniDf3M0EYy90QDX3CEtlACgcEM1p7FYssUtJEdo4m7F4pjceE_fi4v9eUBaak2d3_L7nCZmSy-HjfP62dYZ9RSj9WM9TC9K05AjyCEA7zmixaGmiFlAfY5E74pygMX4crixvjDoYPXgQ264C6vuysRYXRW79TOXxA',
  }) async {
    final baseUrl = FoodListNewGroup.getBaseUrl(
      baseURL: baseURL,
      appTokenNew: appTokenNew,
      authTokenNew: authTokenNew,
    );

    final ffApiRequestBody = '''
{
  "answers": [
    ${id}
  ]
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'POST Food Component Mark As Allergy',
      apiUrl: '${baseUrl}/food/mark-as-allergy',
      callType: ApiCallType.POST,
      headers: {
        'Content-type': 'application/json',
        'AppToken': '${appTokenNew}',
        'Authorization': 'Bearer ${authTokenNew}',
        'App': 'shae',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class GETShoppingBasketListCall {
  Future<ApiCallResponse> call({
    String? baseURL = 'https://api2.shae.ai/api:food',
    String? appTokenNew =
        'egw9bnSf8TYwruUU0wlf0OAn689fgbEk5OKVFvhRnTu3vwSnheHuXD3N1iMi6RGzIcSAktKQGV1ndXJ4Nsp7FcUD2GndJ68dKoybchEF8HQ3rKoYmunZJIUe44hwryuP4Sr5Iecv3Hgi2zGmWryZCbHWpHg',
    String? authTokenNew =
        'eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiIsImp0aSI6ImU4YmZlNGYxOTMwNDYxZjAyOWJjMzlmODVjZGM5YTA1Nzk0Yjg0NTU1NDBkYzIzNTgxY2E5MWRmYzRlY2VlZTkyYTc1MDQzNzNmYTMxNDg2In0.eyJhdWQiOiIxIiwianRpIjoiZThiZmU0ZjE5MzA0NjFmMDI5YmMzOWY4NWNkYzlhMDU3OTRiODQ1NTU0MGRjMjM1ODFjYTkxZGZjNGVjZWVlOTJhNzUwNDM3M2ZhMzE0ODYiLCJpYXQiOjE3NjE1NDgwMDMsIm5iZiI6MTc2MTU0ODAwMywiZXhwIjo0OTE3MjIxNjAyLCJzdWIiOiIzOTE2NSIsInNjb3BlcyI6W119.JMXIJ5DAZAcb7ONZN0jQVu_7xzH24pG4TeD1lP3pwi5g9Esi--2KsY22_p7o4E5EWfqKqWwl8SB6351_Nh-OGweRuDCFDJs89YEFYh9qtb6uPORAlly7KJbhCF-zgvk97a5SFZLrrBj3uftAzIO9-FEPXgtUnT67oUrC1C5ZVKmz3Ie-dItYhGb8OqEL0AoiFAGVOayjQaxYAxuXsqUV1eM21aa2y7nvOHats3fxDmeJGrEQj6s_77kZmWWK_nfdCnrJOevBiOyrbP35Ofh0EFnNIHv0nqyicQyzP0CkIv7fOSiUFmbwB8SjxwXdOhLIX3vu25avt9EnDvzfqw7DISg9IO_PY8xCcyi1Vp4B6CPLXdxkVMdQ90_iwVgghGIWAuLdK_sWDHROAQ6DgdLFupfo8q5c9pUYKc6Hjo1YcJObev0dz9t72aW3M5OnYKfmWSZr7-z5DuBJWryZlKtU9uWZgUl3VArwOH7bf1AMyNEGzngoB1jsl-KKzqkVQkyemlKCkj5spyniDf3M0EYy90QDX3CEtlACgcEM1p7FYssUtJEdo4m7F4pjceE_fi4v9eUBaak2d3_L7nCZmSy-HjfP62dYZ9RSj9WM9TC9K05AjyCEA7zmixaGmiFlAfY5E74pygMX4crixvjDoYPXgQ264C6vuysRYXRW79TOXxA',
  }) async {
    final baseUrl = FoodListNewGroup.getBaseUrl(
      baseURL: baseURL,
      appTokenNew: appTokenNew,
      authTokenNew: authTokenNew,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'GET Shopping Basket List',
      apiUrl: '${baseUrl}/food/cart',
      callType: ApiCallType.GET,
      headers: {
        'Content-type': 'application/json',
        'AppToken': '${appTokenNew}',
        'Authorization': 'Bearer ${authTokenNew}',
        'App': 'shae',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  List? cartList(dynamic response) => getJsonField(
        response,
        r'''$.data''',
        true,
      ) as List?;
}

class POSTAddFoodToShoppingBasketCall {
  Future<ApiCallResponse> call({
    String? foodId = '',
    String? baseURL = 'https://api2.shae.ai/api:food',
    String? appTokenNew =
        'egw9bnSf8TYwruUU0wlf0OAn689fgbEk5OKVFvhRnTu3vwSnheHuXD3N1iMi6RGzIcSAktKQGV1ndXJ4Nsp7FcUD2GndJ68dKoybchEF8HQ3rKoYmunZJIUe44hwryuP4Sr5Iecv3Hgi2zGmWryZCbHWpHg',
    String? authTokenNew =
        'eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiIsImp0aSI6ImU4YmZlNGYxOTMwNDYxZjAyOWJjMzlmODVjZGM5YTA1Nzk0Yjg0NTU1NDBkYzIzNTgxY2E5MWRmYzRlY2VlZTkyYTc1MDQzNzNmYTMxNDg2In0.eyJhdWQiOiIxIiwianRpIjoiZThiZmU0ZjE5MzA0NjFmMDI5YmMzOWY4NWNkYzlhMDU3OTRiODQ1NTU0MGRjMjM1ODFjYTkxZGZjNGVjZWVlOTJhNzUwNDM3M2ZhMzE0ODYiLCJpYXQiOjE3NjE1NDgwMDMsIm5iZiI6MTc2MTU0ODAwMywiZXhwIjo0OTE3MjIxNjAyLCJzdWIiOiIzOTE2NSIsInNjb3BlcyI6W119.JMXIJ5DAZAcb7ONZN0jQVu_7xzH24pG4TeD1lP3pwi5g9Esi--2KsY22_p7o4E5EWfqKqWwl8SB6351_Nh-OGweRuDCFDJs89YEFYh9qtb6uPORAlly7KJbhCF-zgvk97a5SFZLrrBj3uftAzIO9-FEPXgtUnT67oUrC1C5ZVKmz3Ie-dItYhGb8OqEL0AoiFAGVOayjQaxYAxuXsqUV1eM21aa2y7nvOHats3fxDmeJGrEQj6s_77kZmWWK_nfdCnrJOevBiOyrbP35Ofh0EFnNIHv0nqyicQyzP0CkIv7fOSiUFmbwB8SjxwXdOhLIX3vu25avt9EnDvzfqw7DISg9IO_PY8xCcyi1Vp4B6CPLXdxkVMdQ90_iwVgghGIWAuLdK_sWDHROAQ6DgdLFupfo8q5c9pUYKc6Hjo1YcJObev0dz9t72aW3M5OnYKfmWSZr7-z5DuBJWryZlKtU9uWZgUl3VArwOH7bf1AMyNEGzngoB1jsl-KKzqkVQkyemlKCkj5spyniDf3M0EYy90QDX3CEtlACgcEM1p7FYssUtJEdo4m7F4pjceE_fi4v9eUBaak2d3_L7nCZmSy-HjfP62dYZ9RSj9WM9TC9K05AjyCEA7zmixaGmiFlAfY5E74pygMX4crixvjDoYPXgQ264C6vuysRYXRW79TOXxA',
  }) async {
    final baseUrl = FoodListNewGroup.getBaseUrl(
      baseURL: baseURL,
      appTokenNew: appTokenNew,
      authTokenNew: authTokenNew,
    );

    final ffApiRequestBody = '''
{
  "food_id": "${escapeStringForJson(foodId)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'POST Add Food to Shopping Basket',
      apiUrl: '${baseUrl}/food/add-to-cart',
      callType: ApiCallType.POST,
      headers: {
        'Content-type': 'application/json',
        'AppToken': '${appTokenNew}',
        'Authorization': 'Bearer ${authTokenNew}',
        'App': 'shae',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

/// End Food List New Group Code

String _toEncodable(dynamic item) {
  return item;
}

String _serializeList(List? list) {
  list ??= <String>[];
  try {
    return json.encode(list, toEncodable: _toEncodable);
  } catch (_) {
    if (kDebugMode) {
      print("List serialization failed. Returning empty list.");
    }
    return '[]';
  }
}

String _serializeJson(dynamic jsonVar, [bool isList = false]) {
  jsonVar ??= (isList ? [] : {});
  try {
    return json.encode(jsonVar, toEncodable: _toEncodable);
  } catch (_) {
    if (kDebugMode) {
      print("Json serialization failed. Returning empty json.");
    }
    return isList ? '[]' : '{}';
  }
}

String? escapeStringForJson(String? input) {
  if (input == null) {
    return null;
  }
  return input
      .replaceAll('\\', '\\\\')
      .replaceAll('"', '\\"')
      .replaceAll('\n', '\\n')
      .replaceAll('\t', '\\t');
}
