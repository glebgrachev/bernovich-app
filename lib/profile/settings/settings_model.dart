import '/flutter_flow/flutter_flow_util.dart';
import 'settings_widget.dart' show SettingsWidget;
import 'package:flutter/material.dart';

class SettingsModel extends FlutterFlowModel<SettingsWidget> {
  ///  Local state fields for this page.

  bool deliveryExpanded = false;

  bool refundExpended = false;

  bool refundMoneyExpended = false;

  bool paymentMethodExpended = false;

  bool paymentContactsExpended = false;

  bool requisitesExpended = false;

  ///  State fields for stateful widgets in this page.

  // State field(s) for Switch widget.
  bool? switchValue;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
