import '/backend/supabase/supabase.dart';
import '/components/nav_bar/nav_bar_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'dart:async';
import '/index.dart';
import 'list_products_banners_widget.dart' show ListProductsBannersWidget;
import 'package:flutter/material.dart';

class ListProductsBannersModel
    extends FlutterFlowModel<ListProductsBannersWidget> {
  ///  Local state fields for this page.

  int selectedCategory = 1;

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - Insert Row] action in product_component widget.
  CartItemsRow? newItem;
  Completer<List<CartItemsDetailsRow>>? requestCompleter;
  // Stores action output result for [Backend Call - Query Rows] action in product_component widget.
  List<UsersWithOrdersRow>? cartItemsCount2;
  // Stores action output result for [Backend Call - Query Rows] action in product_component widget.
  List<WaitlistRow>? waitItem;
  // Stores action output result for [Backend Call - Insert Row] action in product_component widget.
  CartItemsRow? newItemGuest;
  // Stores action output result for [Backend Call - Query Rows] action in product_component widget.
  List<GuestsWithDataRow>? cartItemsCountGuest;
  // Stores action output result for [Backend Call - Query Rows] action in product_component widget.
  List<UsersWithOrdersRow>? cartItemsCount;
  // Stores action output result for [Backend Call - Query Rows] action in product_component widget.
  List<WaitlistRow>? waitItemProductList;
  // Model for NavBar component.
  late NavBarModel navBarModel;

  @override
  void initState(BuildContext context) {
    navBarModel = createModel(context, () => NavBarModel());
  }

  @override
  void dispose() {
    navBarModel.dispose();
  }

  /// Additional helper methods.
  Future waitForRequestCompleted({
    double minWait = 0,
    double maxWait = double.infinity,
  }) async {
    final stopwatch = Stopwatch()..start();
    while (true) {
      await Future.delayed(Duration(milliseconds: 50));
      final timeElapsed = stopwatch.elapsedMilliseconds;
      final requestComplete = requestCompleter?.isCompleted ?? false;
      if (timeElapsed > maxWait || (requestComplete && timeElapsed > minWait)) {
        break;
      }
    }
  }
}
