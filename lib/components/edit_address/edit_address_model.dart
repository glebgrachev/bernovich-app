import '/flutter_flow/flutter_flow_util.dart';
import 'edit_address_widget.dart' show EditAddressWidget;
import 'package:flutter/material.dart';

class EditAddressModel extends FlutterFlowModel<EditAddressWidget> {
  ///  State fields for stateful widgets in this component.

  // State field(s) for TextFieldCity widget.
  FocusNode? textFieldCityFocusNode;
  TextEditingController? textFieldCityTextController;
  String? Function(BuildContext, String?)? textFieldCityTextControllerValidator;
  // State field(s) for TextFieldStreet widget.
  FocusNode? textFieldStreetFocusNode;
  TextEditingController? textFieldStreetTextController;
  String? Function(BuildContext, String?)?
      textFieldStreetTextControllerValidator;
  // State field(s) for TextFieldPostCode widget.
  FocusNode? textFieldPostCodeFocusNode;
  TextEditingController? textFieldPostCodeTextController;
  String? Function(BuildContext, String?)?
      textFieldPostCodeTextControllerValidator;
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
  // State field(s) for TextFiPodjezd widget.
  FocusNode? textFiPodjezdFocusNode;
  TextEditingController? textFiPodjezdTextController;
  String? Function(BuildContext, String?)? textFiPodjezdTextControllerValidator;
  // State field(s) for TextFieldFloor widget.
  FocusNode? textFieldFloorFocusNode;
  TextEditingController? textFieldFloorTextController;
  String? Function(BuildContext, String?)?
      textFieldFloorTextControllerValidator;
  // Stores action output result for [Custom Action - buildFullAddress] action in Button widget.
  String? fullAddress;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldCityFocusNode?.dispose();
    textFieldCityTextController?.dispose();

    textFieldStreetFocusNode?.dispose();
    textFieldStreetTextController?.dispose();

    textFieldPostCodeFocusNode?.dispose();
    textFieldPostCodeTextController?.dispose();

    textFieldHouseFocusNode?.dispose();
    textFieldHouseTextController?.dispose();

    textFieldBuildingFocusNode?.dispose();
    textFieldBuildingTextController?.dispose();

    textFieldCorpusFocusNode?.dispose();
    textFieldCorpusTextController?.dispose();

    textFieldAppartFocusNode?.dispose();
    textFieldAppartTextController?.dispose();

    textFiPodjezdFocusNode?.dispose();
    textFiPodjezdTextController?.dispose();

    textFieldFloorFocusNode?.dispose();
    textFieldFloorTextController?.dispose();
  }
}
