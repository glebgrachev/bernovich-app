import '/backend/supabase/supabase.dart';
import '/components/nav_bar/nav_bar_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'dart:async';
import '/index.dart';
import 'list_sale_banners_widget.dart' show ListSaleBannersWidget;
import 'package:flutter/material.dart';

class ListSaleBannersModel extends FlutterFlowModel<ListSaleBannersWidget> {
  ///  Local state fields for this page.

  int selectedCategory = 1;

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - Insert Row] action in product_component widget.
  CartItemsRow? newItem;
  Completer<List<CartItemsDetailsRow>>? requestCompleter;
  // Stores action output result for [Backend Call - Query Rows] action in product_component widget.
  List<UsersWithOrdersRow>? cartItemsCount4;
  // Stores action output result for [Backend Call - Query Rows] action in product_component widget.
  List<WaitlistRow>? waitItem;
  // Stores action output result for [Backend Call - Insert Row] action in product_component widget.
  CartItemsRow? newItemGuestSale;
  // Stores action output result for [Backend Call - Query Rows] action in product_component widget.
  List<GuestsWithDataRow>? cartItemsCountGuestSale;
  // Stores action output result for [Backend Call - Query Rows] action in product_component widget.
  List<UsersWithOrdersRow>? cartItemsCount5;
  // Stores action output result for [Backend Call - Query Rows] action in product_component widget.
  List<WaitlistRow>? waitItemSale;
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
