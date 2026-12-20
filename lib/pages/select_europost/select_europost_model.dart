import '/backend/api_requests/api_calls.dart';
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'select_europost_widget.dart' show SelectEuropostWidget;
import 'package:flutter/material.dart';

class SelectEuropostModel extends FlutterFlowModel<SelectEuropostWidget> {
  ///  Local state fields for this page.

  String? selectedCity;

  List<EuropostPointsStruct> listPoints = [];
  void addToListPoints(EuropostPointsStruct item) => listPoints.add(item);
  void removeFromListPoints(EuropostPointsStruct item) =>
      listPoints.remove(item);
  void removeAtIndexFromListPoints(int index) => listPoints.removeAt(index);
  void insertAtIndexInListPoints(int index, EuropostPointsStruct item) =>
      listPoints.insert(index, item);
  void updateListPointsAtIndex(
          int index, Function(EuropostPointsStruct) updateFn) =>
      listPoints[index] = updateFn(listPoints[index]);

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - API (JWTtoken)] action in SelectEuropost widget.
  ApiCallResponse? tokenEuropost;
  // Stores action output result for [Backend Call - API (ListPointOut)] action in SelectEuropost widget.
  ApiCallResponse? listPointsEuropost;
  // State field(s) for CityName widget.
  FocusNode? cityNameFocusNode;
  TextEditingController? cityNameTextController;
  String? Function(BuildContext, String?)? cityNameTextControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    cityNameFocusNode?.dispose();
    cityNameTextController?.dispose();
  }
}
