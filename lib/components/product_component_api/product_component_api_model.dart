import '/flutter_flow/flutter_flow_util.dart';
import 'product_component_api_widget.dart' show ProductComponentApiWidget;
import 'package:flutter/material.dart';

class ProductComponentApiModel
    extends FlutterFlowModel<ProductComponentApiWidget> {
  ///  State fields for stateful widgets in this component.

  // State field(s) for PageView widget.
  PageController? pageViewController;

  int get pageViewCurrentIndex => pageViewController != null &&
          pageViewController!.hasClients &&
          pageViewController!.page != null
      ? pageViewController!.page!.round()
      : 0;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
