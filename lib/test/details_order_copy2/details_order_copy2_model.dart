import '/backend/supabase/supabase.dart';
import '/components/chip_order_status/chip_order_status_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/request_manager.dart';

import '/index.dart';
import 'details_order_copy2_widget.dart' show DetailsOrderCopy2Widget;
import 'package:flutter/material.dart';

class DetailsOrderCopy2Model extends FlutterFlowModel<DetailsOrderCopy2Widget> {
  ///  State fields for stateful widgets in this page.

  // Model for chip_order_status component.
  late ChipOrderStatusModel chipOrderStatusModel;
  // State field(s) for TextComment widget.
  FocusNode? textCommentFocusNode;
  TextEditingController? textCommentTextController;
  String? Function(BuildContext, String?)? textCommentTextControllerValidator;

  /// Query cache managers for this widget.

  final _orderItemsManager = FutureRequestManager<List<OrderItemInfoRow>>();
  Future<List<OrderItemInfoRow>> orderItems({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<List<OrderItemInfoRow>> Function() requestFn,
  }) =>
      _orderItemsManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearOrderItemsCache() => _orderItemsManager.clear();
  void clearOrderItemsCacheKey(String? uniqueKey) =>
      _orderItemsManager.clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {
    chipOrderStatusModel = createModel(context, () => ChipOrderStatusModel());
  }

  @override
  void dispose() {
    chipOrderStatusModel.dispose();
    textCommentFocusNode?.dispose();
    textCommentTextController?.dispose();

    /// Dispose query cache managers for this widget.

    clearOrderItemsCache();
  }
}
