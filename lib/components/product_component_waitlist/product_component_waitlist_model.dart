import '/flutter_flow/flutter_flow_util.dart';
import 'product_component_waitlist_widget.dart'
    show ProductComponentWaitlistWidget;
import 'package:flutter/material.dart';

class ProductComponentWaitlistModel
    extends FlutterFlowModel<ProductComponentWaitlistWidget> {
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
