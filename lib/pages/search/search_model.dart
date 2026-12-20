import '/backend/supabase/supabase.dart';
import '/components/nav_bar/nav_bar_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'dart:async';
import 'search_widget.dart' show SearchWidget;
import 'package:flutter/material.dart';

class SearchModel extends FlutterFlowModel<SearchWidget> {
  ///  Local state fields for this page.

  bool isSearch = false;

  ///  State fields for stateful widgets in this page.

  Completer<List<CartItemsDetailsRow>>? requestCompleter;
  // Stores action output result for [Custom Action - getCurrentVersion] action in Search widget.
  String? currentVersion;
  // State field(s) for SearchField widget.
  FocusNode? searchFieldFocusNode;
  TextEditingController? searchFieldTextController;
  String? Function(BuildContext, String?)? searchFieldTextControllerValidator;
  // Stores action output result for [Backend Call - Insert Row] action in product_component widget.
  CartItemsRow? newItemSearch;
  // Stores action output result for [Backend Call - Query Rows] action in product_component widget.
  List<UsersWithOrdersRow>? cartItemsCount7;
  // Stores action output result for [Backend Call - Query Rows] action in product_component widget.
  List<WaitlistRow>? waitItem;
  // Stores action output result for [Backend Call - Insert Row] action in product_component widget.
  CartItemsRow? newItemSearchGuest;
  // Stores action output result for [Backend Call - Query Rows] action in product_component widget.
  List<GuestsWithDataRow>? cartItemsCountGuestSearch;
  // Stores action output result for [Backend Call - Query Rows] action in product_component widget.
  List<UsersWithOrdersRow>? cartItemsCount8;
  // Stores action output result for [Backend Call - Query Rows] action in product_component widget.
  List<WaitlistRow>? waitItemSearch;
  // Stores action output result for [Backend Call - Insert Row] action in product_component widget.
  CartItemsRow? newItem;
  // Stores action output result for [Backend Call - Query Rows] action in product_component widget.
  List<UsersWithOrdersRow>? cartItemsCount3;
  // Stores action output result for [Backend Call - Query Rows] action in product_component widget.
  List<WaitlistRow>? waitItem1;
  // Stores action output result for [Backend Call - Insert Row] action in product_component widget.
  CartItemsRow? newItemGuestFullList;
  // Stores action output result for [Backend Call - Query Rows] action in product_component widget.
  List<GuestsWithDataRow>? cartItemsCountGuestFullList;
  // Stores action output result for [Backend Call - Query Rows] action in product_component widget.
  List<UsersWithOrdersRow>? cartItemsCount6;
  // Stores action output result for [Backend Call - Query Rows] action in product_component widget.
  List<WaitlistRow>? waitItemFullList;
  // Model for NavBar component.
  late NavBarModel navBarModel;

  @override
  void initState(BuildContext context) {
    navBarModel = createModel(context, () => NavBarModel());
  }

  @override
  void dispose() {
    searchFieldFocusNode?.dispose();
    searchFieldTextController?.dispose();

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
