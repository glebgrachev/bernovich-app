import '/backend/supabase/supabase.dart';
import '/components/nav_bar/nav_bar_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'dart:async';
import '/index.dart';
import 'list_waiting_bsnners_widget.dart' show ListWaitingBsnnersWidget;
import 'package:flutter/material.dart';

class ListWaitingBsnnersModel
    extends FlutterFlowModel<ListWaitingBsnnersWidget> {
  ///  Local state fields for this page.

  int selectedCategory = 1;

  ///  State fields for stateful widgets in this page.

  Completer<List<WaitlistDetailsRow>>? requestCompleter2;
  // Stores action output result for [Backend Call - Insert Row] action in product_component_waitlist widget.
  CartItemsRow? newItem;
  Completer<List<CartItemsDetailsRow>>? requestCompleter1;
  // Stores action output result for [Backend Call - Query Rows] action in product_component_waitlist widget.
  List<UsersWithOrdersRow>? cartItemsCount4;
  // Stores action output result for [Backend Call - Insert Row] action in product_component_waitlist widget.
  CartItemsRow? newItemGuestWaitlist;
  // Stores action output result for [Backend Call - Query Rows] action in product_component_waitlist widget.
  List<GuestsWithDataRow>? cartItemsCountGuestWait;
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
}
