import '/backend/api_requests/api_calls.dart';
import '/backend/schema/enums/enums.dart';
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'dart:async';
import '/index.dart';
import 'making_order_copy_widget.dart' show MakingOrderCopyWidget;
import 'package:flutter/material.dart';

class MakingOrderCopyModel extends FlutterFlowModel<MakingOrderCopyWidget> {
  ///  Local state fields for this page.

  DeliveryType? typeDelivery = DeliveryType.sdek_pvz;

  String? promocode;

  int? promoId;

  bool isCartOk = false;

  double? deliverySum;

  int? discountPromocode;

  double sumCart = 0.0;

  ///  State fields for stateful widgets in this page.

  Completer<List<DeliveryRulesRow>>? requestCompleter2;
  // Stores action output result for [Backend Call - API (Check cart on actual count in stock)] action in Button widget.
  ApiCallResponse? checkResult;
  Completer<List<CartItemsDetailsRow>>? requestCompleter1;
  // Stores action output result for [Custom Action - sumOrderCartItems] action in Button widget.
  double? summOrderFromAction;
  // Stores action output result for [Backend Call - Insert Row] action in Button widget.
  OrdersRow? newOrder;
  // Stores action output result for [Backend Call - API (bePaidCheckout)] action in Button widget.
  ApiCallResponse? paymentUrl;
  // Stores action output result for [Backend Call - API (YooKassaOnRequest)] action in Button widget.
  ApiCallResponse? ukassaUrl;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}

  /// Additional helper methods.
  Future waitForRequestCompleted2({
    double minWait = 0,
    double maxWait = double.infinity,
  }) async {
    final stopwatch = Stopwatch()..start();
    while (true) {
      await Future.delayed(Duration(milliseconds: 50));
      final timeElapsed = stopwatch.elapsedMilliseconds;
      final requestComplete = requestCompleter2?.isCompleted ?? false;
      if (timeElapsed > maxWait || (requestComplete && timeElapsed > minWait)) {
        break;
      }
    }
  }

  Future waitForRequestCompleted1({
    double minWait = 0,
    double maxWait = double.infinity,
  }) async {
    final stopwatch = Stopwatch()..start();
    while (true) {
      await Future.delayed(Duration(milliseconds: 50));
      final timeElapsed = stopwatch.elapsedMilliseconds;
      final requestComplete = requestCompleter1?.isCompleted ?? false;
      if (timeElapsed > maxWait || (requestComplete && timeElapsed > minWait)) {
        break;
      }
    }
  }
}
