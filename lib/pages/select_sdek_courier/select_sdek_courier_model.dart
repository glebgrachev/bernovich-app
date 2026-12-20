import '/backend/api_requests/api_calls.dart';
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'select_sdek_courier_widget.dart' show SelectSdekCourierWidget;
import 'package:flutter/material.dart';

class SelectSdekCourierModel extends FlutterFlowModel<SelectSdekCourierWidget> {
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

  String? streetName;

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - API (Test token Sdek)] action in SelectSdekCourier widget.
  ApiCallResponse? tokenSdek;
  // State field(s) for TextFieldCity widget.
  FocusNode? textFieldCityFocusNode;
  TextEditingController? textFieldCityTextController;
  String? Function(BuildContext, String?)? textFieldCityTextControllerValidator;
  // State field(s) for TextFieldPostCod widget.
  FocusNode? textFieldPostCodFocusNode;
  TextEditingController? textFieldPostCodTextController;
  String? Function(BuildContext, String?)?
      textFieldPostCodTextControllerValidator;
  // State field(s) for TextFieldStreet widget.
  FocusNode? textFieldStreetFocusNode;
  TextEditingController? textFieldStreetTextController;
  String? Function(BuildContext, String?)?
      textFieldStreetTextControllerValidator;
  // State field(s) for TextFieldHouse widget.
  FocusNode? textFieldHouseFocusNode;
  TextEditingController? textFieldHouseTextController;
  String? Function(BuildContext, String?)?
      textFieldHouseTextControllerValidator;
  // State field(s) for TextFieldBuilding widget.
  FocusNode? textFieldBuildingFocusNode;
  TextEditingController? textFieldBuildingTextController;
  String? Function(BuildContext, String?)?
      textFieldBuildingTextControllerValidator;
  // State field(s) for TextFieldCorpus widget.
  FocusNode? textFieldCorpusFocusNode;
  TextEditingController? textFieldCorpusTextController;
  String? Function(BuildContext, String?)?
      textFieldCorpusTextControllerValidator;
  // State field(s) for TextFieldAppart widget.
  FocusNode? textFieldAppartFocusNode;
  TextEditingController? textFieldAppartTextController;
  String? Function(BuildContext, String?)?
      textFieldAppartTextControllerValidator;
  // Stores action output result for [Custom Action - buildFullAddress] action in Button widget.
  String? fullAddress;
  // Stores action output result for [Custom Action - yandexGeocodeRequest] action in Button widget.
  List<dynamic>? response;
  // Stores action output result for [Custom Action - buildFullAddressStreet] action in Button widget.
  String? newStreetAddress;
  // Stores action output result for [Backend Call - API (Get Sdekcourier delivery price)] action in Button widget.
  ApiCallResponse? deliveryCost;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldCityFocusNode?.dispose();
    textFieldCityTextController?.dispose();

    textFieldPostCodFocusNode?.dispose();
    textFieldPostCodTextController?.dispose();

    textFieldStreetFocusNode?.dispose();
    textFieldStreetTextController?.dispose();

    textFieldHouseFocusNode?.dispose();
    textFieldHouseTextController?.dispose();

    textFieldBuildingFocusNode?.dispose();
    textFieldBuildingTextController?.dispose();

    textFieldCorpusFocusNode?.dispose();
    textFieldCorpusTextController?.dispose();

    textFieldAppartFocusNode?.dispose();
    textFieldAppartTextController?.dispose();
  }
}
