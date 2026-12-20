import '/flutter_flow/flutter_flow_util.dart';
import 'add_comment_widget.dart' show AddCommentWidget;
import 'package:flutter/material.dart';

class AddCommentModel extends FlutterFlowModel<AddCommentWidget> {
  ///  State fields for stateful widgets in this component.

  // State field(s) for Comment widget.
  FocusNode? commentFocusNode;
  TextEditingController? commentTextController;
  String? Function(BuildContext, String?)? commentTextControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    commentFocusNode?.dispose();
    commentTextController?.dispose();
  }
}
