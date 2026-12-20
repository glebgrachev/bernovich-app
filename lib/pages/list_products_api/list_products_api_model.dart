import '/backend/api_requests/api_calls.dart';
import '/components/nav_bar/nav_bar_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'list_products_api_widget.dart' show ListProductsApiWidget;
import 'package:flutter/material.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

class ListProductsApiModel extends FlutterFlowModel<ListProductsApiWidget> {
  ///  Local state fields for this page.

  int selectedCategory = 1;

  int limit = 6;

  ///  State fields for stateful widgets in this page.

  // State field(s) for GridViewApi widget.

  PagingController<ApiPagingParams, dynamic>? gridViewApiPagingController;
  Function(ApiPagingParams nextPageMarker)? gridViewApiApiCall;

  // Model for NavBar component.
  late NavBarModel navBarModel;

  @override
  void initState(BuildContext context) {
    navBarModel = createModel(context, () => NavBarModel());
  }

  @override
  void dispose() {
    gridViewApiPagingController?.dispose();
    navBarModel.dispose();
  }

  /// Additional helper methods.
  PagingController<ApiPagingParams, dynamic> setGridViewApiController(
    Function(ApiPagingParams) apiCall,
  ) {
    gridViewApiApiCall = apiCall;
    return gridViewApiPagingController ??=
        _createGridViewApiController(apiCall);
  }

  PagingController<ApiPagingParams, dynamic> _createGridViewApiController(
    Function(ApiPagingParams) query,
  ) {
    final controller = PagingController<ApiPagingParams, dynamic>(
      firstPageKey: ApiPagingParams(
        nextPageNumber: 0,
        numItems: 0,
        lastResponse: null,
      ),
    );
    return controller
      ..addPageRequestListener(gridViewApiGetListProductsPaginatedPage);
  }

  void gridViewApiGetListProductsPaginatedPage(
          ApiPagingParams nextPageMarker) =>
      gridViewApiApiCall!(nextPageMarker)
          .then((gridViewApiGetListProductsPaginatedResponse) {
        final pageItems =
            (gridViewApiGetListProductsPaginatedResponse.jsonBody ?? [])
                .toList() as List;
        final newNumItems = nextPageMarker.numItems + pageItems.length;
        gridViewApiPagingController?.appendPage(
          pageItems,
          (pageItems.length > 0)
              ? ApiPagingParams(
                  nextPageNumber: nextPageMarker.nextPageNumber + 1,
                  numItems: newNumItems,
                  lastResponse: gridViewApiGetListProductsPaginatedResponse,
                )
              : null,
        );
      });
}
