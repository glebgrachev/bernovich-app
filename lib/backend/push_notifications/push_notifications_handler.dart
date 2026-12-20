import 'dart:async';

import 'serialization_util.dart';

import '../../flutter_flow/flutter_flow_util.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';


final _handledMessageIds = <String?>{};

class PushNotificationsHandler extends StatefulWidget {
  const PushNotificationsHandler({Key? key, required this.child})
      : super(key: key);

  final Widget child;

  @override
  _PushNotificationsHandlerState createState() =>
      _PushNotificationsHandlerState();
}

class _PushNotificationsHandlerState extends State<PushNotificationsHandler> {
  bool _loading = false;

  Future handleOpenedPushNotification() async {
    if (isWeb) {
      return;
    }

    final notification = await FirebaseMessaging.instance.getInitialMessage();
    if (notification != null) {
      await _handlePushNotification(notification);
    }
    FirebaseMessaging.onMessageOpenedApp.listen(_handlePushNotification);
  }

  Future _handlePushNotification(RemoteMessage message) async {
    if (_handledMessageIds.contains(message.messageId)) {
      return;
    }
    _handledMessageIds.add(message.messageId);

    await _handlePushNotificationData(message.data);
  }

  Future _handlePushNotificationData(Map<String, dynamic> messageData) async {
    safeSetState(() => _loading = true);
    try {
      final initialPageName = messageData['initialPageName'] as String;
      final initialParameterData = getInitialParameterData(messageData);
      final parametersBuilder = parametersBuilderMap[initialPageName];
      if (parametersBuilder != null) {
        final parameterData = await parametersBuilder(initialParameterData);
        if (mounted) {
          context.pushNamed(
            initialPageName,
            pathParameters: parameterData.pathParameters,
            extra: parameterData.extra,
          );
        } else {
          appNavigatorKey.currentContext?.pushNamed(
            initialPageName,
            pathParameters: parameterData.pathParameters,
            extra: parameterData.extra,
          );
        }
      }
    } catch (e) {
      print('Error: $e');
    } finally {
      safeSetState(() => _loading = false);
    }
  }

  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((_) {
      handleOpenedPushNotification();
    });
  }

  @override
  Widget build(BuildContext context) => _loading
      ? Container(
          color: Colors.transparent,
          child: Image.asset(
            'assets/images/Splashscreen_(1).jpg',
            fit: BoxFit.cover,
          ),
        )
      : widget.child;
}

class ParameterData {
  const ParameterData(
      {this.requiredParams = const {}, this.allParams = const {}});
  final Map<String, String?> requiredParams;
  final Map<String, dynamic> allParams;

  Map<String, String> get pathParameters => Map.fromEntries(
        requiredParams.entries
            .where((e) => e.value != null)
            .map((e) => MapEntry(e.key, e.value!)),
      );
  Map<String, dynamic> get extra => Map.fromEntries(
        allParams.entries.where((e) => e.value != null),
      );

  static Future<ParameterData> Function(Map<String, dynamic>) none() =>
      (data) async => ParameterData();
}

final parametersBuilderMap =
    <String, Future<ParameterData> Function(Map<String, dynamic>)>{
  'Home_old': ParameterData.none(),
  'EndSignup': ParameterData.none(),
  'Loading': ParameterData.none(),
  'ResetPassword': ParameterData.none(),
  'AboutService': (data) async => ParameterData(
        allParams: <String, dynamic>{},
      ),
  'DetailsProfile': ParameterData.none(),
  'EditProfile': ParameterData.none(),
  'Categories': ParameterData.none(),
  'List_products': (data) async => ParameterData(
        allParams: {
          'subcategoryID': getParameter<int>(data, 'subcategoryID'),
          'subName': getParameter<String>(data, 'subName'),
          'categoryName': getParameter<String>(data, 'categoryName'),
        },
      ),
  'Search': ParameterData.none(),
  'Cart': (data) async => ParameterData(
        allParams: {
          'isFavorite': getParameter<bool>(data, 'isFavorite'),
        },
      ),
  'MakingOrder': ParameterData.none(),
  'DetailsProduct': (data) async => ParameterData(
        allParams: {
          'productID': getParameter<int>(data, 'productID'),
        },
      ),
  'List_Sale': ParameterData.none(),
  'List_addresses': ParameterData.none(),
  'SelectAddress': ParameterData.none(),
  'PaymentBepaid': (data) async => ParameterData(
        allParams: {
          'urlPayment': getParameter<String>(data, 'urlPayment'),
          'orderID': getParameter<int>(data, 'orderID'),
          'orderType': getParameter<String>(data, 'orderType'),
        },
      ),
  'Profile': ParameterData.none(),
  'AboutDelivery': ParameterData.none(),
  'SighUp': ParameterData.none(),
  'Login': ParameterData.none(),
  'AboutUs': ParameterData.none(),
  'SupportForm': ParameterData.none(),
  'UsersGuide': ParameterData.none(),
  'List_Waiting': (data) async => ParameterData(
        allParams: {
          'subcategoryID': getParameter<int>(data, 'subcategoryID'),
          'subName': getParameter<String>(data, 'subName'),
          'categoryName': getParameter<String>(data, 'categoryName'),
        },
      ),
  'SuccessOrder': (data) async => ParameterData(
        allParams: {
          'orderID': getParameter<int>(data, 'orderID'),
        },
      ),
  'List_recipients': ParameterData.none(),
  'AddRecipient': ParameterData.none(),
  'EditRecipient': (data) async => ParameterData(
        allParams: {
          'recipientID': getParameter<int>(data, 'recipientID'),
        },
      ),
  'SelectEuropost': ParameterData.none(),
  'SelectSdekPvz': ParameterData.none(),
  'SuccessSignUp': ParameterData.none(),
  'Location': ParameterData.none(),
  'StartPage': ParameterData.none(),
  'SelectSdekCourier': ParameterData.none(),
  'List_orders': ParameterData.none(),
  'DetailsOrder': (data) async => ParameterData(
        allParams: <String, dynamic>{},
      ),
  'List_promocodes': ParameterData.none(),
  'PaymentYouKassa': (data) async => ParameterData(
        allParams: {
          'paymentUrl': getParameter<String>(data, 'paymentUrl'),
          'orderID': getParameter<int>(data, 'orderID'),
          'orderType': getParameter<String>(data, 'orderType'),
        },
      ),
  'MakingOrderCopy': ParameterData.none(),
  'SuccessPro': (data) async => ParameterData(
        allParams: {
          'orderID': getParameter<int>(data, 'orderID'),
        },
      ),
  'SelectPromo': ParameterData.none(),
  'DetailsOrderCopy': (data) async => ParameterData(
        allParams: <String, dynamic>{},
      ),
  'DetailsOrderCopy2': (data) async => ParameterData(
        allParams: <String, dynamic>{},
      ),
  'List_products_api': ParameterData.none(),
  'QRcode': ParameterData.none(),
  'ListOrdersCopy': ParameterData.none(),
  'Settings': ParameterData.none(),
  'List_products_increasing': (data) async => ParameterData(
        allParams: {
          'subcategoryID': getParameter<int>(data, 'subcategoryID'),
          'subName': getParameter<String>(data, 'subName'),
          'categoryName': getParameter<String>(data, 'categoryName'),
        },
      ),
  'Home': ParameterData.none(),
  'CartCopy': (data) async => ParameterData(
        allParams: {
          'isFavorite': getParameter<bool>(data, 'isFavorite'),
        },
      ),
  'SelectPromoNew': ParameterData.none(),
  'CartCopy2': (data) async => ParameterData(
        allParams: {
          'isFavorite': getParameter<bool>(data, 'isFavorite'),
        },
      ),
  'List_products_banners': (data) async => ParameterData(
        allParams: {
          'subcategoryID': getParameter<int>(data, 'subcategoryID'),
          'subName': getParameter<String>(data, 'subName'),
          'categoryName': getParameter<String>(data, 'categoryName'),
        },
      ),
  'List_Sale_banners': ParameterData.none(),
  'List_Waiting_bsnners': (data) async => ParameterData(
        allParams: {
          'subcategoryID': getParameter<int>(data, 'subcategoryID'),
          'subName': getParameter<String>(data, 'subName'),
          'categoryName': getParameter<String>(data, 'categoryName'),
        },
      ),
  'Cart_gift': ParameterData.none(),
  'Cart_gift_Old': ParameterData.none(),
  'DetailsDelivery': (data) async => ParameterData(
        allParams: {
          'statusUrl': getParameter<String>(data, 'statusUrl'),
          'trackID': getParameter<String>(data, 'trackID'),
        },
      ),
  'DetailsDelivTinkoff': (data) async => ParameterData(
        allParams: {
          'statusUrl': getParameter<String>(data, 'statusUrl'),
        },
      ),
  'MakingOrder_onlinepayment': ParameterData.none(),
  'SuccessOrder_cash': (data) async => ParameterData(
        allParams: {
          'orderID': getParameter<int>(data, 'orderID'),
        },
      ),
  'DetailsProductOld': (data) async => ParameterData(
        allParams: {
          'productID': getParameter<int>(data, 'productID'),
        },
      ),
  'ListNotifications': ParameterData.none(),
  'Cart_giftCopy': ParameterData.none(),
  'PaymentYouKassaCopy': (data) async => ParameterData(
        allParams: {
          'paymentUrl': getParameter<String>(data, 'paymentUrl'),
          'orderID': getParameter<int>(data, 'orderID'),
          'orderType': getParameter<String>(data, 'orderType'),
        },
      ),
};

Map<String, dynamic> getInitialParameterData(Map<String, dynamic> data) {
  try {
    final parameterDataStr = data['parameterData'];
    if (parameterDataStr == null ||
        parameterDataStr is! String ||
        parameterDataStr.isEmpty) {
      return {};
    }
    return jsonDecode(parameterDataStr) as Map<String, dynamic>;
  } catch (e) {
    print('Error parsing parameter data: $e');
    return {};
  }
}
