import '/backend/supabase/supabase.dart';
import '/components/nav_bar/nav_bar_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'dart:async';
import '/index.dart';
import 'details_product_widget.dart' show DetailsProductWidget;
import 'package:flutter/material.dart';

class DetailsProductModel extends FlutterFlowModel<DetailsProductWidget> {
  ///  Local state fields for this page.

  bool aboutExpanded = false;

  bool infoExpanded = false;

  bool ingredientsExpanded = false;

  bool deliveryExpanded = false;

  double sumPosition = 0.0;

  double sumPositionFullprice = 0.0;

  int count = 0;

  CartItemsDetailsRow? cartItem;

  double? sumPositionRub;

  double? sumPosFullRub;

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - Query Rows] action in DetailsProduct widget.
  List<CartItemsDetailsRow>? cartItems;
  // Stores action output result for [Custom Action - getCurrentVersion] action in DetailsProduct widget.
  String? currentVersion;
  // State field(s) for Main widget.
  ScrollController? mainScrollController;
  // State field(s) for PageView widget.
  PageController? pageViewController;

  int get pageViewCurrentIndex => pageViewController != null &&
          pageViewController!.hasClients &&
          pageViewController!.page != null
      ? pageViewController!.page!.round()
      : 0;
  // State field(s) for Row widget.
  ScrollController? rowController;
  // Stores action output result for [Backend Call - Query Rows] action in IconButton widget.
  List<UsersWithOrdersRow>? cartItemsCount16;
  // Stores action output result for [Backend Call - Query Rows] action in IconButton widget.
  List<GuestsWithDataRow>? cartItemsCountGuestMinus;
  // Stores action output result for [Backend Call - Query Rows] action in IconButton widget.
  List<UsersWithOrdersRow>? cartItemsCount17;
  // Stores action output result for [Backend Call - Query Rows] action in IconButton widget.
  List<GuestsWithDataRow>? cartItemsCountGuestRemove;
  // Stores action output result for [Backend Call - Query Rows] action in IconButton widget.
  List<UsersWithOrdersRow>? cartItemsCount15;
  // Stores action output result for [Backend Call - Query Rows] action in IconButton widget.
  List<GuestsWithDataRow>? cartItemsCountGuestAdd;
  // Stores action output result for [Backend Call - Insert Row] action in Button widget.
  CartItemsRow? newCartItem;
  Completer<List<ProductsWithDetailsRow>>? requestCompleter;
  // Stores action output result for [Backend Call - Query Rows] action in Button widget.
  List<CartItemsDetailsRow>? newCartItemDetailes;
  // Stores action output result for [Backend Call - Query Rows] action in Button widget.
  List<UsersWithOrdersRow>? cartItemsCount;
  // Stores action output result for [Backend Call - Insert Row] action in Button widget.
  CartItemsRow? newCartItemGuestProduct;
  // Stores action output result for [Backend Call - Query Rows] action in Button widget.
  List<CartItemsDetailsRow>? newCartItemDetailesGuest;
  // Stores action output result for [Backend Call - Query Rows] action in Button widget.
  List<GuestsWithDataRow>? cartItemsCountGuest;
  // Stores action output result for [Backend Call - Insert Row] action in Button widget.
  WaitlistRow? newWaitlistItem;
  // Model for NavBar component.
  late NavBarModel navBarModel;

  @override
  void initState(BuildContext context) {
    mainScrollController = ScrollController();
    rowController = ScrollController();
    navBarModel = createModel(context, () => NavBarModel());
  }

  @override
  void dispose() {
    mainScrollController?.dispose();
    rowController?.dispose();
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
