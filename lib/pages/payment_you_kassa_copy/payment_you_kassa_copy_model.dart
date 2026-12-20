import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/instant_timer.dart';
import '/index.dart';
import 'payment_you_kassa_copy_widget.dart' show PaymentYouKassaCopyWidget;
import 'package:flutter/material.dart';

class PaymentYouKassaCopyModel
    extends FlutterFlowModel<PaymentYouKassaCopyWidget> {
  ///  Local state fields for this page.

  String? statusPayment;

  int requests = 0;

  ///  State fields for stateful widgets in this page.

  InstantTimer? instantTimer;
  // Stores action output result for [Backend Call - API (Get payment status Timeweb)] action in PaymentYouKassaCopy widget.
  ApiCallResponse? paymentStatus;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    instantTimer?.cancel();
  }
}
