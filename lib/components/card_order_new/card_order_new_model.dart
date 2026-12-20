import '/components/chip_order_status/chip_order_status_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'card_order_new_widget.dart' show CardOrderNewWidget;
import 'package:flutter/material.dart';

class CardOrderNewModel extends FlutterFlowModel<CardOrderNewWidget> {
  ///  State fields for stateful widgets in this component.

  // Model for chip_order_status component.
  late ChipOrderStatusModel chipOrderStatusModel;

  @override
  void initState(BuildContext context) {
    chipOrderStatusModel = createModel(context, () => ChipOrderStatusModel());
  }

  @override
  void dispose() {
    chipOrderStatusModel.dispose();
  }
}
