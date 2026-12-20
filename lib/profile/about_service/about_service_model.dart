import '/backend/schema/enums/enums.dart';
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/request_manager.dart';

import 'about_service_widget.dart' show AboutServiceWidget;
import 'package:flutter/material.dart';

class AboutServiceModel extends FlutterFlowModel<AboutServiceWidget> {
  ///  Local state fields for this page.

  About? selected = About.policy;

  /// Query cache managers for this widget.

  final _aboutManager = FutureRequestManager<List<AboutServiceRow>>();
  Future<List<AboutServiceRow>> about({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<List<AboutServiceRow>> Function() requestFn,
  }) =>
      _aboutManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearAboutCache() => _aboutManager.clear();
  void clearAboutCacheKey(String? uniqueKey) =>
      _aboutManager.clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    /// Dispose query cache managers for this widget.

    clearAboutCache();
  }
}
