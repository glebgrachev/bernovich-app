import '/backend/api_requests/api_calls.dart';
import '/backend/supabase/supabase.dart';
import '/components/empty_state_bern/empty_state_bern_widget.dart';
import '/components/nav_bar/nav_bar_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'cart_gift_copy_widget.dart' show CartGiftCopyWidget;
import 'dart:async';
import 'package:flutter/material.dart';

class CartGiftCopyModel extends FlutterFlowModel<CartGiftCopyWidget> {
  ///  Local state fields for this page.

  bool isFavorite = false;

  double? sumCart;

  bool isCartOk = false;

  bool useBonuses = false;

  int? maxBonuses;

  bool buttonPressed = false;

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Custom Action - getCurrentVersion] action in Cart_giftCopy widget.
  String? currentVersion;
  // Stores action output result for [Backend Call - Insert Row] action in product_component widget.
  CartItemsRow? newItemFavorites;
  Completer<List<CartItemsDetailsRow>>? requestCompleter1;
  Completer<List<CartSummaryRow>>? requestCompleter2;
  // Stores action output result for [Backend Call - Query Rows] action in product_component widget.
  List<UsersWithOrdersRow>? cartItemsCount12;
  // Stores action output result for [Backend Call - Insert Row] action in product_component widget.
  CartItemsRow? newItemFavoritesGuest;
  // Stores action output result for [Backend Call - Query Rows] action in product_component widget.
  List<GuestsWithDataRow>? cartItemsCountGuestFavorite;
  // Stores action output result for [Backend Call - Query Rows] action in product_component widget.
  List<UsersWithOrdersRow>? cartItemsCount13;
  // Stores action output result for [Backend Call - Query Rows] action in product_component widget.
  List<GuestsWithDataRow>? cartItemsCountFevoriteRemove;
  // Stores action output result for [Backend Call - Query Rows] action in product_component widget.
  List<WaitlistRow>? waitItemEmptyFavorites2;
  // Model for emptyStateBern component.
  late EmptyStateBernModel emptyStateBernModel1;
  // Stores action output result for [Backend Call - Insert Row] action in product_component widget.
  CartItemsRow? newItemEmptyFavories;
  // Stores action output result for [Backend Call - Query Rows] action in product_component widget.
  List<UsersWithOrdersRow>? cartItemsCountEmptyFavorites;
  // Stores action output result for [Backend Call - Insert Row] action in product_component widget.
  CartItemsRow? newItemGuestEmptyFavorites;
  // Stores action output result for [Backend Call - Query Rows] action in product_component widget.
  List<GuestsWithDataRow>? cartItemsCountGuestFavoriteEmpty;
  // Stores action output result for [Backend Call - Query Rows] action in product_component widget.
  List<UsersWithOrdersRow>? cartItemsCountFavoriteEmptyRemove;
  // Stores action output result for [Backend Call - Query Rows] action in product_component widget.
  List<GuestsWithDataRow>? cartItemsCountFevoriteEmptyRemove;
  // Stores action output result for [Backend Call - Query Rows] action in product_component widget.
  List<WaitlistRow>? waitItemEmptyFavorites;
  // Stores action output result for [Backend Call - Query Rows] action in cart_item widget.
  List<UsersWithOrdersRow>? cartItemsCount9;
  // Stores action output result for [Backend Call - Query Rows] action in cart_item widget.
  List<GuestsWithDataRow>? cartItemsCountGuestCartMinus;
  // Stores action output result for [Backend Call - Query Rows] action in cart_item widget.
  List<UsersWithOrdersRow>? cartItemsCount10;
  // Stores action output result for [Backend Call - Query Rows] action in cart_item widget.
  List<GuestsWithDataRow>? cartItemsCountGuestCartPlus;
  // Stores action output result for [Backend Call - Query Rows] action in cart_item widget.
  List<UsersWithOrdersRow>? cartItemsCount11;
  // Stores action output result for [Backend Call - Query Rows] action in cart_item widget.
  List<GuestsWithDataRow>? cartItemsCountGuestCartRemove;
  // State field(s) for SwitchIskra widget.
  bool? switchIskraValue;
  // Stores action output result for [Backend Call - Insert Row] action in product_gift_component widget.
  CartItemsRow? newItemGift;
  // Stores action output result for [Backend Call - Query Rows] action in product_gift_component widget.
  List<UsersWithOrdersRow>? cartItemsCountGift;
  // Stores action output result for [Backend Call - Insert Row] action in product_gift_component widget.
  CartItemsRow? newItemGuestGift;
  // Stores action output result for [Backend Call - Query Rows] action in product_gift_component widget.
  List<GuestsWithDataRow>? cartItemsCountGuestCartGift;
  // Stores action output result for [Backend Call - Query Rows] action in product_gift_component widget.
  List<UsersWithOrdersRow>? cartItemsCountGiftRemove;
  // Stores action output result for [Backend Call - Query Rows] action in product_gift_component widget.
  List<GuestsWithDataRow>? cartItemsCountGuestCartGiftRemove;
  // Stores action output result for [Backend Call - API (Check Cart Items Timeweb)] action in Button_make_order widget.
  ApiCallResponse? cartCheckResult;
  // Stores action output result for [Backend Call - Insert Row] action in product_component widget.
  CartItemsRow? newItem;
  // Stores action output result for [Backend Call - Query Rows] action in product_component widget.
  List<UsersWithOrdersRow>? cartItemsCount2;
  // Stores action output result for [Backend Call - Insert Row] action in product_component widget.
  CartItemsRow? newItemGuest;
  // Stores action output result for [Backend Call - Query Rows] action in product_component widget.
  List<GuestsWithDataRow>? cartItemsCountGuestCart;
  // Stores action output result for [Backend Call - Query Rows] action in product_component widget.
  List<UsersWithOrdersRow>? cartItemsCount;
  // Stores action output result for [Backend Call - Query Rows] action in product_component widget.
  List<GuestsWithDataRow>? cartItemsCountGuestCart2;
  // Stores action output result for [Backend Call - Query Rows] action in product_component widget.
  List<WaitlistRow>? waitItemGuestCart;
  // Model for emptyStateBern component.
  late EmptyStateBernModel emptyStateBernModel2;
  // Stores action output result for [Backend Call - Insert Row] action in product_component widget.
  CartItemsRow? newItemEmptyCart;
  // Stores action output result for [Backend Call - Query Rows] action in product_component widget.
  List<UsersWithOrdersRow>? cartItemsCountEmptyCart;
  // Stores action output result for [Backend Call - Insert Row] action in product_component widget.
  CartItemsRow? newItemGuestEmptyCart;
  // Stores action output result for [Backend Call - Query Rows] action in product_component widget.
  List<GuestsWithDataRow>? cartItemsCountGuestCartEmpty;
  Completer<List<UsersWithOrdersRow>>? requestCompleter3;
  // Stores action output result for [Backend Call - Query Rows] action in product_component widget.
  List<UsersWithOrdersRow>? cartItemsCountEmptyStateRemove;
  // Stores action output result for [Backend Call - Query Rows] action in product_component widget.
  List<GuestsWithDataRow>? cartItemsCountGuestCartEmptyRemove;
  // Stores action output result for [Backend Call - Query Rows] action in product_component widget.
  List<WaitlistRow>? waitItemEmptyCart;
  // Model for NavBar component.
  late NavBarModel navBarModel;

  @override
  void initState(BuildContext context) {
    emptyStateBernModel1 = createModel(context, () => EmptyStateBernModel());
    emptyStateBernModel2 = createModel(context, () => EmptyStateBernModel());
    navBarModel = createModel(context, () => NavBarModel());
  }

  @override
  void dispose() {
    emptyStateBernModel1.dispose();
    emptyStateBernModel2.dispose();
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

  Future waitForRequestCompleted3({
    double minWait = 0,
    double maxWait = double.infinity,
  }) async {
    final stopwatch = Stopwatch()..start();
    while (true) {
      await Future.delayed(Duration(milliseconds: 50));
      final timeElapsed = stopwatch.elapsedMilliseconds;
      final requestComplete = requestCompleter3?.isCompleted ?? false;
      if (timeElapsed > maxWait || (requestComplete && timeElapsed > minWait)) {
        break;
      }
    }
  }
}
