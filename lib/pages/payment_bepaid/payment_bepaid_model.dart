import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/instant_timer.dart';
import '/index.dart';
import 'payment_bepaid_widget.dart' show PaymentBepaidWidget;
import 'package:flutter/material.dart';

class PaymentBepaidModel extends FlutterFlowModel<PaymentBepaidWidget> {
  ///  Local state fields for this page.

  String? statusPayment;

  int requests = 0;

  ///  State fields for stateful widgets in this page.

  InstantTimer? instantTimer;
  // Stores action output result for [Backend Call - API (Get payment status BePaid)] action in PaymentBepaid widget.
  ApiCallResponse? paymentStatus;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    instantTimer?.cancel();
  }
}
