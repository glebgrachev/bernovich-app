import '/backend/api_requests/api_calls.dart';
import '/backend/supabase/supabase.dart';
import '/components/empty_state_simple/empty_state_simple_widget.dart';
import '/components/nav_bar/nav_bar_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'dart:async';
import '/index.dart';
import 'cart_copy_widget.dart' show CartCopyWidget;
import 'package:flutter/material.dart';

class CartCopyModel extends FlutterFlowModel<CartCopyWidget> {
  ///  Local state fields for this page.

  bool isFavorite = false;

  double? sumCart;

  bool isCartOk = false;

  bool useBonuses = false;

  int? maxBonuses;

  bool buttonPressed = false;

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - Insert Row] action in product_component widget.
  CartItemsRow? newItemFavorites;
  Completer<List<CartItemsDetailsRow>>? requestCompleter1;
  // Stores action output result for [Backend Call - Query Rows] action in product_component widget.
  List<UsersWithOrdersRow>? cartItemsCount12;
  // Stores action output result for [Backend Call - Insert Row] action in product_component widget.
  CartItemsRow? newItemFavoritesGuest;
  // Stores action output result for [Backend Call - Query Rows] action in product_component widget.
  List<GuestsWithDataRow>? cartItemsCountGuestFavorite;
  // Stores action output result for [Backend Call - Query Rows] action in product_component widget.
  List<UsersWithOrdersRow>? cartItemsCount13;
  Completer<List<CartSummaryRow>>? requestCompleter2;
  // Stores action output result for [Backend Call - Query Rows] action in cart_item widget.
  List<UsersWithOrdersRow>? cartItemsCount9;
  // Stores action output result for [Backend Call - Update Row(s)] action in cart_item widget.
  List<CartItemsRow>? newCount;
  // Stores action output result for [Backend Call - Query Rows] action in cart_item widget.
  List<UsersWithOrdersRow>? cartItemsCount10;
  // Stores action output result for [Backend Call - Query Rows] action in cart_item widget.
  List<UsersWithOrdersRow>? cartItemsCount11;
  // State field(s) for SwitchIskra widget.
  bool? switchIskraValue;
  // Stores action output result for [Backend Call - API (Check Cart Items Timeweb)] action in Container widget.
  ApiCallResponse? cartCheckResult;
  // Stores action output result for [Backend Call - Insert Row] action in product_component widget.
  CartItemsRow? newItem;
  // Stores action output result for [Backend Call - Query Rows] action in product_component widget.
  List<UsersWithOrdersRow>? cartItemsCount2;
  // Stores action output result for [Backend Call - Query Rows] action in product_component widget.
  List<WaitlistRow>? waitItem;
  // Stores action output result for [Backend Call - Insert Row] action in product_component widget.
  CartItemsRow? newItemGuest;
  // Stores action output result for [Backend Call - Query Rows] action in product_component widget.
  List<UsersWithOrdersRow>? cartItemsCount;
  // Model for emptyStateSimple component.
  late EmptyStateSimpleModel emptyStateSimpleModel;
  // Model for NavBar component.
  late NavBarModel navBarModel;

  @override
  void initState(BuildContext context) {
    emptyStateSimpleModel = createModel(context, () => EmptyStateSimpleModel());
    navBarModel = createModel(context, () => NavBarModel());
  }

  @override
  void dispose() {
    emptyStateSimpleModel.dispose();
    navBarModel.dispose();
  }

  /// Additional helper methods.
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
}
