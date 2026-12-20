import '/backend/schema/enums/enums.dart';
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'dart:async';
import 'list_addresses_widget.dart' show ListAddressesWidget;
import 'package:flutter/material.dart';

class ListAddressesModel extends FlutterFlowModel<ListAddressesWidget> {
  ///  Local state fields for this page.

  DeliveryType? typeDelivery = DeliveryType.sdek_pvz;

  ///  State fields for stateful widgets in this page.

  Completer<List<AddressesRow>>? requestCompleter;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}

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
