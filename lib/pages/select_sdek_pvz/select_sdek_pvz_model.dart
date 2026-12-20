import '/backend/api_requests/api_calls.dart';
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'select_sdek_pvz_widget.dart' show SelectSdekPvzWidget;
import 'package:flutter/material.dart';

class SelectSdekPvzModel extends FlutterFlowModel<SelectSdekPvzWidget> {
  ///  Local state fields for this page.

  String? selectedCity;

  List<SdekCityStruct> listCities = [];
  void addToListCities(SdekCityStruct item) => listCities.add(item);
  void removeFromListCities(SdekCityStruct item) => listCities.remove(item);
  void removeAtIndexFromListCities(int index) => listCities.removeAt(index);
  void insertAtIndexInListCities(int index, SdekCityStruct item) =>
      listCities.insert(index, item);
  void updateListCitiesAtIndex(int index, Function(SdekCityStruct) updateFn) =>
      listCities[index] = updateFn(listCities[index]);

  SdekCityStruct? selectedCityData;
  void updateSelectedCityDataStruct(Function(SdekCityStruct) updateFn) {
    updateFn(selectedCityData ??= SdekCityStruct());
  }

  List<SdekPointStruct> listPointsSdek = [];
  void addToListPointsSdek(SdekPointStruct item) => listPointsSdek.add(item);
  void removeFromListPointsSdek(SdekPointStruct item) =>
      listPointsSdek.remove(item);
  void removeAtIndexFromListPointsSdek(int index) =>
      listPointsSdek.removeAt(index);
  void insertAtIndexInListPointsSdek(int index, SdekPointStruct item) =>
      listPointsSdek.insert(index, item);
  void updateListPointsSdekAtIndex(
          int index, Function(SdekPointStruct) updateFn) =>
      listPointsSdek[index] = updateFn(listPointsSdek[index]);

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - API (Test token Sdek)] action in SelectSdekPvz widget.
  ApiCallResponse? tokenSdek;
  // State field(s) for CityName widget.
  FocusNode? cityNameFocusNode;
  TextEditingController? cityNameTextController;
  String? Function(BuildContext, String?)? cityNameTextControllerValidator;
  // Stores action output result for [Backend Call - API (sdek cities)] action in CityName widget.
  ApiCallResponse? listCitiesSDEK;
  // Stores action output result for [Backend Call - API (Sdek points)] action in TextAddress widget.
  ApiCallResponse? pointsList;
  // Stores action output result for [Backend Call - API (Get Sdek delivery price)] action in TextAddress widget.
  ApiCallResponse? deliveryCostRus;
  // Stores action output result for [Backend Call - API (Get Sdek delivery price)] action in TextAddress widget.
  ApiCallResponse? deliveryCost;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    cityNameFocusNode?.dispose();
    cityNameTextController?.dispose();
  }
}
