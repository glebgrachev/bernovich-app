import '/backend/api_requests/api_calls.dart';
import '/backend/schema/enums/enums.dart';
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'dart:async';
import '/index.dart';
import 'making_order_onlinepayment_widget.dart'
    show MakingOrderOnlinepaymentWidget;
import 'package:flutter/material.dart';

class MakingOrderOnlinepaymentModel
    extends FlutterFlowModel<MakingOrderOnlinepaymentWidget> {
  ///  Local state fields for this page.

  DeliveryType? typeDelivery = DeliveryType.sdek_pvz;

  String? promocode;

  int? promoId;

  bool isCartOk = false;

  double? deliverySum;

  int? discountPromocode;

  double sumCart = 0.0;

  bool addComment = false;

  bool buttonPressed = false;

  ///  State fields for stateful widgets in this page.

  Completer<List<DeliveryRulesRow>>? requestCompleter2;
  // State field(s) for Comment widget.
  FocusNode? commentFocusNode;
  TextEditingController? commentTextController;
  String? Function(BuildContext, String?)? commentTextControllerValidator;
  // Stores action output result for [Backend Call - API (Check Cart Items Timeweb)] action in Admin widget.
  ApiCallResponse? cartCheckResult;
  Completer<List<CartItemsDetailsRow>>? requestCompleter1;
  Completer<List<CartSummaryRow>>? requestCompleter3;
  // Stores action output result for [Custom Action - sumOrderCartItems] action in Admin widget.
  double? summOrderFromAction;
  // Stores action output result for [Backend Call - Insert Row] action in Admin widget.
  OrdersRow? newOrder;
  // Stores action output result for [Backend Call - API (BePaidOnRequest)] action in Admin widget.
  ApiCallResponse? paymentUrl;
  // Stores action output result for [Backend Call - API (YooKassa Timeweb)] action in Admin widget.
  ApiCallResponse? ukassaUrl;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    commentFocusNode?.dispose();
    commentTextController?.dispose();
  }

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

  Future waitForRequestCompleted3({
    double minWait = 0,
    double maxWait = double.infinity,
  }) async {
    final stopwatch = Stopwatch()..start();
    while (true) {
      await Future.delayed(Duration(milliseconds: 50));
      final timeElapsed = stopwatch.elapsedMilliseconds;
      final requestComplete = requestCompleter3?.isCompleted ?? false;
      if (timeElapsed > maxWait || (requestComplete && timeElapsed > minWait)) {
        break;
      }
    }
  }
}
