import 'dart:convert';
import '../schema/structs/index.dart';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart' show Color, DateTimeRange;
// Redundant when the data-type schema export already re-exports it.
// ignore: unnecessary_import
import 'package:from_css_color/from_css_color.dart';

import '/flutter_flow/flutter_flow_util.dart';
import 'api_manager.dart';

export 'api_manager.dart' show ApiCallResponse;

const _kPrivateApiFunctionName = 'ffPrivateApiCall';

/// Start Supabase Group Code

class SupabaseGroup {
  static String getBaseUrl({
    String? apiKey = '',
  }) =>
      'https://api.bernovichcosmetics.ru/rest/v1';
  static Map<String, String> headers = {
    'apikey': '[apiKey]',
    'Authorization': 'Bearer [apiKey]',
  };
  static GetSearchProductsCall getSearchProductsCall = GetSearchProductsCall();
  static GetAllProductsCall getAllProductsCall = GetAllProductsCall();
}

class GetSearchProductsCall {
  Future<ApiCallResponse> call({
    int? limit,
    int? offset,
    String? search = '',
    String? apiKey = '',
  }) async {
    final baseUrl = SupabaseGroup.getBaseUrl(
      apiKey: apiKey,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'Get search products',
      apiUrl: '${baseUrl}/products_with_details',
      callType: ApiCallType.GET,
      headers: {
        'apikey': '${apiKey}',
        'Authorization': 'Bearer ${apiKey}',
      },
      params: {
        'limit': limit,
        'offset': offset,
        'or': "=(name.ilike.*${search}*,color.ilike.*${search}*)",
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

class GetAllProductsCall {
  Future<ApiCallResponse> call({
    int? limit,
    int? offset,
    String? order = '',
    String? apiKey = '',
  }) async {
    final baseUrl = SupabaseGroup.getBaseUrl(
      apiKey: apiKey,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'Get all products',
      apiUrl: '${baseUrl}/products_with_details',
      callType: ApiCallType.GET,
      headers: {
        'apikey': '${apiKey}',
        'Authorization': 'Bearer ${apiKey}',
      },
      params: {
        'order': order,
        'offset': offset,
        'limit': limit,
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

/// End Supabase Group Code

class CheckCartOnActualCountInStockCall {
  static Future<ApiCallResponse> call({
    String? userId = '',
  }) async {
    final ffApiRequestBody = '''
{
  "user_id": ${userId == null ? 'null' : '"${escapeStringForJson(userId)}"'}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Check cart on actual count in stock',
      apiUrl: 'https://checkandadjustcart-pjntv4djlq-uc.a.run.app',
      callType: ApiCallType.POST,
      headers: {},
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

  static bool? success(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.success''',
      ));
  static bool? wasAdjusted(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.wasAdjusted''',
      ));
}

class BePaidCheckoutCall {
  static Future<ApiCallResponse> call({
    int? amount = 1000,
    String? description = 'оплата заказа',
    String? token =
        'NDIyNTozODM0ZmJlZjFmZTZlYTAyNGVmNzdmNWM3OWVjN2ZmMWJhNzEwZWE2MjQxYzA4YzJmMzQxYWZkYThhZjRjMWM0',
  }) async {
    final ffApiRequestBody = '''
{
  "checkout": {
    "test": true,
    "transaction_type": "payment",
    "order": {
      "currency": "BYN",
      "amount": ${amount},
      "description": ${description == null ? 'null' : '"${escapeStringForJson(description)}"'}
    }
  }
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'bePaidCheckout',
      apiUrl: 'https://checkout.bepaid.by/ctp/api/checkouts',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Basic ${token}',
        'Accept': 'application/json',
        'X-API-Version': '2',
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

  static String? paymentToken(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.checkout.token''',
      ));
  static String? paymentURL(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.checkout.redirect_url''',
      ));
}

class BePaidStatusPaymentCall {
  static Future<ApiCallResponse> call({
    String? paymentToken = 'e6ec7fb8-4519-4eb5-a3e7-7fa2cb9e2d86',
    String? token =
        'NDIyNTozODM0ZmJlZjFmZTZlYTAyNGVmNzdmNWM3OWVjN2ZmMWJhNzEwZWE2MjQxYzA4YzJmMzQxY',
  }) async {
    return ApiManager.instance.makeApiCall(
      callName: 'bePaidStatusPayment',
      apiUrl: 'https://checkout.bepaid.by/ctp/api/checkouts/${paymentToken}',
      callType: ApiCallType.GET,
      headers: {
        'Accept': 'application/json',
        'Content-Type': 'application/json',
        'X-API-Version': '2',
        'Authorization': 'Basic ${token}',
      },
      params: {
        'payment_token': paymentToken,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static String? status(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.response.status''',
      ));
}

class MergeGuestCartCall {
  static Future<ApiCallResponse> call({
    String? guestUid = '',
    String? userUid = '',
  }) async {
    final ffApiRequestBody = '''
{
  "guestUid": ${guestUid == null ? 'null' : '"${escapeStringForJson(guestUid)}"'},
  "userUid": ${userUid == null ? 'null' : '"${escapeStringForJson(userUid)}"'}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Merge guest cart',
      apiUrl: 'https://mergeguestcart-pjntv4djlq-uc.a.run.app',
      callType: ApiCallType.POST,
      headers: {},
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

class ListPointOutCall {
  static Future<ApiCallResponse> call({
    String? jwt = '',
    String? serviceNumber = '',
  }) async {
    final ffApiRequestBody = '''
{
  "CRC": "",
  "Packet": {
    "JWT": ${jwt == null ? 'null' : '"${escapeStringForJson(jwt)}"'},
    "MethodName": "Postal.OfficesOut",
    "ServiceNumber": ${serviceNumber == null ? 'null' : '"${escapeStringForJson(serviceNumber)}"'},
    "Data": {
      "Dummy": "1"
    }
  }
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'ListPointOut',
      apiUrl: 'https://api.eurotorg.by:10352/Json',
      callType: ApiCallType.POST,
      headers: {},
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: true,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static List? table(dynamic response) => getJsonField(
        response,
        r'''$.Table''',
        true,
      ) as List?;
}

class JWTtokenCall {
  static Future<ApiCallResponse> call({
    String? serviceNumber = 'D0E68F19-8D95-468D-902B-D1ED06CA0A8F',
    String? loginName = '191250811_Kharlap',
    String? password = 'G739KMFOPTHE001',
  }) async {
    final ffApiRequestBody = '''
{
  "CRC": "",
  "Packet": {
    "JWT": "null",
    "MethodName": "GetJWT",
    "ServiceNumber": ${serviceNumber == null ? 'null' : '"${escapeStringForJson(serviceNumber)}"'},
    "Data": {
      "LoginName": ${loginName == null ? 'null' : '"${escapeStringForJson(loginName)}"'},
      "Password": ${password == null ? 'null' : '"${escapeStringForJson(password)}"'},
      "LoginNameTypeId": 1
    }
  }
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'JWTtoken',
      apiUrl: 'https://api.eurotorg.by:10352/Json',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: true,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static String? token(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.Table[:].JWT''',
      ));
}

class TestTokenSdekCall {
  static Future<ApiCallResponse> call({
    String? clientId = '',
    String? clientSecret = '',
  }) async {
    return ApiManager.instance.makeApiCall(
      callName: 'Test token Sdek',
      apiUrl: 'https://api.edu.cdek.ru/v2/oauth/token',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/x-www-form-urlencoded',
      },
      params: {
        'grant_type': "client_credentials",
        'client_id': clientId,
        'client_secret': clientSecret,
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

  static String? token(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.access_token''',
      ));
}

class SdekCitiesCall {
  static Future<ApiCallResponse> call({
    String? token = '',
    String? city = '',
    String? country = '',
  }) async {
    return ApiManager.instance.makeApiCall(
      callName: 'sdek cities',
      apiUrl:
          'https://api.edu.cdek.ru/v2/location/suggest/cities?name=${city}&country_code=${country}',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'bearer ${token}',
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

  static List<String>? cityuuid(dynamic response) => (getJsonField(
        response,
        r'''$[:].city_uuid''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  static List<int>? citycode(dynamic response) => (getJsonField(
        response,
        r'''$[:].code''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  static List<String>? fullname(dynamic response) => (getJsonField(
        response,
        r'''$[:].full_name''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  static List<String>? countrycode(dynamic response) => (getJsonField(
        response,
        r'''$[:].country_code''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
}

class SdekPointsCall {
  static Future<ApiCallResponse> call({
    String? cityCode = '',
    String? token = '',
  }) async {
    return ApiManager.instance.makeApiCall(
      callName: 'Sdek points',
      apiUrl: 'https://api.edu.cdek.ru/v2/deliverypoints?city_code=${cityCode}',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'bearer ${token}',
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

class GetSdekDeliveryPriceCall {
  static Future<ApiCallResponse> call({
    String? token = '',
    int? type,
    int? tariffCode,
    int? currency,
    int? fromLocation,
    int? toLocation,
    int? weight,
  }) async {
    final ffApiRequestBody = '''
{
  "type": ${type},
  "tariff_code": ${tariffCode},
  "currency": ${currency},
  "from_location": {
    "code": ${fromLocation}
  },
  "to_location": {
    "code": ${toLocation}
  },
  "packages": [
    {
      "weight": ${weight}
    }
  ]
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Get Sdek delivery price',
      apiUrl: 'https://api.edu.cdek.ru/v2/calculator/tariff',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'bearer ${token}',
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

class GetSdekcourierDeliveryPriceCall {
  static Future<ApiCallResponse> call({
    String? token = '',
    int? type,
    int? tariffCode,
    int? currency,
    int? fromLocation,
    int? weight,
    String? countryCode = '',
    String? city = '',
    String? address = '',
  }) async {
    final ffApiRequestBody = '''
{
  "type": ${type},
  "tariff_code": ${tariffCode},
  "currency": ${currency},
  "from_location": {
    "code": ${fromLocation}
  },
  "to_location": {
    "country_code": ${countryCode == null ? 'null' : '"${escapeStringForJson(countryCode)}"'},
    "city": ${city == null ? 'null' : '"${escapeStringForJson(city)}"'},
    "address": ${address == null ? 'null' : '"${escapeStringForJson(address)}"'}
  },
  "packages": [
    {
      "weight": ${weight}
    }
  ]
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Get Sdekcourier delivery price',
      apiUrl: 'https://api.edu.cdek.ru/v2/calculator/tariff',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'bearer ${token}',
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

class YooKassaOnRequestCall {
  static Future<ApiCallResponse> call({
    String? order = '',
  }) async {
    final ffApiRequestBody = '''
{
  "orderId": ${order == null ? 'null' : '"${escapeStringForJson(order)}"'}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'YooKassaOnRequest',
      apiUrl: 'https://initialpaymentyookassaapi-pjntv4djlq-uc.a.run.app',
      callType: ApiCallType.POST,
      headers: {},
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

  static String? paymentID(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.paymentId''',
      ));
  static String? paymentUrl(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.paymentUrl''',
      ));
  static String? status(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.status''',
      ));
  static bool? isPaid(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.paid''',
      ));
}

class YooKassaTimewebCall {
  static Future<ApiCallResponse> call({
    String? order = '',
  }) async {
    final ffApiRequestBody = '''
{
  "orderId": ${order == null ? 'null' : '"${escapeStringForJson(order)}"'}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'YooKassa Timeweb',
      apiUrl: 'http://77.233.223.98:3001/api/payment/create',
      callType: ApiCallType.POST,
      headers: {},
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

  static String? paymentID(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.paymentId''',
      ));
  static String? paymentUrl(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.paymentUrl''',
      ));
  static String? status(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.status''',
      ));
  static bool? isPaid(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.paid''',
      ));
}

class BePaidOnRequestCall {
  static Future<ApiCallResponse> call({
    String? order = '',
  }) async {
    final ffApiRequestBody = '''
{
  "orderId": ${order == null ? 'null' : '"${escapeStringForJson(order)}"'}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'BePaidOnRequest',
      apiUrl: 'https://initialpaymentbepaid-pjntv4djlq-uc.a.run.app',
      callType: ApiCallType.POST,
      headers: {},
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

  static String? paymentUrl(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.paymentUrl''',
      ));
  static String? checkoutId(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.checkoutId''',
      ));
  static double? ammount(dynamic response) => castToType<double>(getJsonField(
        response,
        r'''$.amount''',
      ));
}

class GetPaymentStatusCall {
  static Future<ApiCallResponse> call({
    String? orderId = '',
  }) async {
    return ApiManager.instance.makeApiCall(
      callName: 'Get payment status',
      apiUrl:
          'https://checkpaymentstatus-pjntv4djlq-uc.a.run.app?orderId=${orderId}',
      callType: ApiCallType.GET,
      headers: {},
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static bool? isPaid(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.paid''',
      ));
  static String? status(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.status''',
      ));
}

class GetPaymentStatusTimewebCall {
  static Future<ApiCallResponse> call({
    String? orderId = '',
  }) async {
    return ApiManager.instance.makeApiCall(
      callName: 'Get payment status Timeweb',
      apiUrl: 'http://77.233.223.98:3001/api/payment/status?orderId=${orderId}',
      callType: ApiCallType.GET,
      headers: {},
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static bool? isPaid(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.paid''',
      ));
  static String? status(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.status''',
      ));
}

class GetPaymentStatusBePaidCall {
  static Future<ApiCallResponse> call({
    String? paymentToken = '',
  }) async {
    return ApiManager.instance.makeApiCall(
      callName: 'Get payment status BePaid',
      apiUrl:
          'https://checkpaymentstatusbepaid-pjntv4djlq-uc.a.run.app?checkoutToken=${paymentToken}',
      callType: ApiCallType.GET,
      headers: {},
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static String? status(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.status''',
      ));
  static bool? isPaid(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.paid''',
      ));
}

class CheckEmailPasswordCall {
  static Future<ApiCallResponse> call({
    String? email = '',
    String? password = '',
  }) async {
    final ffApiRequestBody = '''
{
  "email": ${email == null ? 'null' : '"${escapeStringForJson(email)}"'},
  "password": ${password == null ? 'null' : '"${escapeStringForJson(password)}"'}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Check Email Password',
      apiUrl: 'https://checkemailpassword-pjntv4djlq-uc.a.run.app',
      callType: ApiCallType.POST,
      headers: {},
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

  static bool? success(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.success''',
      ));
  static int? attempts(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.attempts''',
      ));
  static bool? locked(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.locked''',
      ));
  static int? lockedMinutes(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.lockedMinutes''',
      ));
  static bool? resetPassword(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.resetPassword''',
      ));
}

class GetListProductsPaginatedCall {
  static Future<ApiCallResponse> call({
    int? limit,
    int? offset,
    String? apiKey = '',
    String? order = 'created_at.desc',
  }) async {
    return ApiManager.instance.makeApiCall(
      callName: 'Get list products paginated',
      apiUrl:
          'https://api.bernovichcosmetics.ru/rest/v1/products_with_details?limit=${limit}&offset=${offset}&order=${order}',
      callType: ApiCallType.GET,
      headers: {
        'apikey': '${apiKey}',
        'Authorization': 'Bearer${apiKey}',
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

class CheckCartItemsTimewebCall {
  static Future<ApiCallResponse> call({
    String? userId = '',
  }) async {
    final ffApiRequestBody = '''
{
  "user_id": ${userId == null ? 'null' : '"${escapeStringForJson(userId)}"'}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Check Cart Items Timeweb',
      apiUrl: 'http://77.233.223.98:3002/api/cart/check',
      callType: ApiCallType.POST,
      headers: {},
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

  static bool? success(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.success''',
      ));
  static bool? wasAdjusted(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.wasAdjusted''',
      ));
}

class MergeCartTimewebCall {
  static Future<ApiCallResponse> call({
    String? guestId = '',
    String? userId = '',
  }) async {
    final ffApiRequestBody = '''
{
  "guestUid": ${guestId == null ? 'null' : '"${escapeStringForJson(guestId)}"'},
  "userUid": ${userId == null ? 'null' : '"${escapeStringForJson(userId)}"'}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Merge Cart Timeweb',
      apiUrl: 'http://77.233.223.98:3003/api/merge',
      callType: ApiCallType.POST,
      headers: {},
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

class SendEmailServerCall {
  static Future<ApiCallResponse> call({
    List<String>? toList,
    String? subject = '',
    String? html = '',
  }) async {
    final to = _serializeList(toList);

    final ffApiRequestBody = '''
{
  "from": "Bernovich <no-reply@send.bernovichcosmetics.ru>",
  "to": ${to},
  "subject": ${subject == null ? 'null' : '"${escapeStringForJson(subject)}"'},
  "html": ${html == null ? 'null' : '"${escapeStringForJson(html)}"'}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'SendEmailServer',
      apiUrl: 'http://77.233.223.98:3004/api/send-email',
      callType: ApiCallType.POST,
      headers: {},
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

class ApiPagingParams {
  int nextPageNumber = 0;
  int numItems = 0;
  dynamic lastResponse;

  ApiPagingParams({
    required this.nextPageNumber,
    required this.numItems,
    required this.lastResponse,
  });

  @override
  String toString() =>
      'PagingParams(nextPageNumber: $nextPageNumber, numItems: $numItems, lastResponse: $lastResponse,)';
}

String _toEncodable(dynamic item) {
  if (item is DocumentReference) {
    return item.path;
  }
  if (item is DateTime) {
    return item.toIso8601String();
  }
  if (item is Color) {
    return item.toCssString();
  }
  if (item is LatLng) {
    return item.serialize();
  }
  if (item is DateTimeRange) {
    String millis(DateTime d) =>
        '${d.isUtc ? 'u' : 'l'}${d.millisecondsSinceEpoch}';
    return '${millis(item.start)}|${millis(item.end)}';
  }
  if (item is FFPlace) {
    return jsonEncode({
      'latLng': item.latLng.serialize(),
      'name': item.name,
      'address': item.address,
      'city': item.city,
      'state': item.state,
      'country': item.country,
      'zipCode': item.zipCode,
    });
  }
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
  final encoded = jsonEncode(input);
  return encoded.substring(1, encoded.length - 1);
}
