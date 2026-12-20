import '/auth/firebase_auth/auth_util.dart';
import '/backend/api_requests/api_calls.dart';
import '/backend/supabase/supabase.dart';
import '/components/empty_product/empty_product_widget.dart';
import '/components/empty_state_simple/empty_state_simple_widget.dart';
import '/components/nav_bar/nav_bar_widget.dart';
import '/components/product_component_api/product_component_api_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'dart:async';
import '/custom_code/actions/index.dart' as actions;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_keyboard_visibility/flutter_keyboard_visibility.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:provider/provider.dart';
import 'list_products_api_model.dart';
export 'list_products_api_model.dart';

class ListProductsApiWidget extends StatefulWidget {
  const ListProductsApiWidget({super.key});

  static String routeName = 'List_products_api';
  static String routePath = '/listProductsApi';

  @override
  State<ListProductsApiWidget> createState() => _ListProductsApiWidgetState();
}

class _ListProductsApiWidgetState extends State<ListProductsApiWidget> {
  late ListProductsApiModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();
  late StreamSubscription<bool> _keyboardVisibilitySubscription;
  bool _isKeyboardVisible = false;

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ListProductsApiModel());

    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      await actions.lockOrientation();
    });

    if (!isWeb) {
      _keyboardVisibilitySubscription =
          KeyboardVisibilityController().onChange.listen((bool visible) {
        safeSetState(() {
          _isKeyboardVisible = visible;
        });
      });
    }
  }

  @override
  void dispose() {
    _model.dispose();

    if (!isWeb) {
      _keyboardVisibilitySubscription.cancel();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();

    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: PopScope(
        canPop: false,
        child: Scaffold(
          key: scaffoldKey,
          backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
          appBar: AppBar(
            backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
            automaticallyImplyLeading: false,
            leading: FlutterFlowIconButton(
              borderColor: Colors.transparent,
              borderRadius: 30.0,
              borderWidth: 1.0,
              buttonSize: 54.0,
              icon: Icon(
                Icons.chevron_left,
                color: FlutterFlowTheme.of(context).secondaryText,
                size: 24.0,
              ),
              onPressed: () async {
                context.pop();
              },
            ),
            title: Text(
              'Бесконечный скролл',
              style: FlutterFlowTheme.of(context).labelSmall.override(
                    fontFamily: FlutterFlowTheme.of(context).labelSmallFamily,
                    letterSpacing: 0.0,
                    useGoogleFonts:
                        !FlutterFlowTheme.of(context).labelSmallIsCustom,
                  ),
            ),
            actions: [],
            centerTitle: true,
            elevation: 0.0,
          ),
          body: SafeArea(
            top: true,
            child: Stack(
              children: [
                Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(0.0, 12.0, 0.0, 0.0),
                  child: SingleChildScrollView(
                    child: Column(
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        Container(
                          width: MediaQuery.sizeOf(context).width * 1.0,
                          height: 28.0,
                          decoration: BoxDecoration(
                            color:
                                FlutterFlowTheme.of(context).primaryBackground,
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(8.0),
                            child: Image.asset(
                              'assets/images/logo_text.png',
                              width: 200.0,
                              height: 200.0,
                              fit: BoxFit.contain,
                            ),
                          ),
                        ),
                        Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              0.0, 16.0, 0.0, 0.0),
                          child: FutureBuilder<List<CartItemsDetailsRow>>(
                            future: CartItemsDetailsTable().queryRows(
                              queryFn: (q) => q.eqOrNull(
                                'user_id',
                                loggedIn
                                    ? currentUserUid
                                    : FFAppState().guestUid,
                              ),
                            ),
                            builder: (context, snapshot) {
                              // Customize what your widget looks like when it's loading.
                              if (!snapshot.hasData) {
                                return Center(
                                  child: SizedBox(
                                    width: 10.0,
                                    height: 10.0,
                                    child: CircularProgressIndicator(
                                      valueColor: AlwaysStoppedAnimation<Color>(
                                        Color(0x00F9CAC6),
                                      ),
                                    ),
                                  ),
                                );
                              }
                              List<CartItemsDetailsRow>
                                  cartItemsCartItemsDetailsRowList =
                                  snapshot.data!;

                              return Container(
                                width: MediaQuery.sizeOf(context).width * 1.0,
                                height:
                                    MediaQuery.sizeOf(context).height * 0.76,
                                decoration: BoxDecoration(),
                                child: Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      20.0, 0.0, 20.0, 0.0),
                                  child: FutureBuilder<List<ConstantsRow>>(
                                    future: ConstantsTable().querySingleRow(
                                      queryFn: (q) => q,
                                    ),
                                    builder: (context, snapshot) {
                                      // Customize what your widget looks like when it's loading.
                                      if (!snapshot.hasData) {
                                        return Center(
                                          child: SizedBox(
                                            width: 10.0,
                                            height: 10.0,
                                            child: CircularProgressIndicator(
                                              valueColor:
                                                  AlwaysStoppedAnimation<Color>(
                                                Color(0x00F9CAC6),
                                              ),
                                            ),
                                          ),
                                        );
                                      }
                                      List<ConstantsRow>
                                          constantsConstantsRowList =
                                          snapshot.data!;

                                      final constantsConstantsRow =
                                          constantsConstantsRowList.isNotEmpty
                                              ? constantsConstantsRowList.first
                                              : null;

                                      return Container(
                                        decoration: BoxDecoration(),
                                        child: PagedGridView<ApiPagingParams,
                                            dynamic>(
                                          pagingController:
                                              _model.setGridViewApiController(
                                            (nextPageMarker) =>
                                                GetListProductsPaginatedCall
                                                    .call(
                                              apiKey:
                                                  FFAppState().apikeySupabase,
                                              limit: _model.limit,
                                              offset: nextPageMarker
                                                      .nextPageNumber *
                                                  _model.limit,
                                            ),
                                          ),
                                          padding: EdgeInsets.fromLTRB(
                                            0,
                                            0,
                                            0,
                                            150.0,
                                          ),
                                          gridDelegate:
                                              SliverGridDelegateWithFixedCrossAxisCount(
                                            crossAxisCount: 2,
                                            crossAxisSpacing: 10.0,
                                            mainAxisSpacing: 30.0,
                                            childAspectRatio: 0.6,
                                          ),
                                          scrollDirection: Axis.vertical,
                                          builderDelegate:
                                              PagedChildBuilderDelegate<
                                                  dynamic>(
                                            // Customize what your widget looks like when it's loading the first page.
                                            firstPageProgressIndicatorBuilder:
                                                (_) => EmptyProductWidget(),
                                            // Customize what your widget looks like when it's loading another page.
                                            newPageProgressIndicatorBuilder:
                                                (_) => EmptyProductWidget(),
                                            noItemsFoundIndicatorBuilder: (_) =>
                                                EmptyStateSimpleWidget(
                                              icon: Icon(
                                                Icons.list_alt,
                                                size: 100.0,
                                              ),
                                              title: 'Пока здесь пусто',
                                              body: 'но скоро появятся товары',
                                            ),
                                            itemBuilder: (context, _,
                                                listProductsIndex) {
                                              final listProductsItem = _model
                                                  .gridViewApiPagingController!
                                                  .itemList![listProductsIndex];
                                              return ProductComponentApiWidget(
                                                key: Key(
                                                    'Keyahw_${listProductsIndex}_of_${_model.gridViewApiPagingController!.itemList!.length}'),
                                                currencyRate:
                                                    constantsConstantsRow!
                                                        .bynRubRate,
                                                discount: getJsonField(
                                                  listProductsItem,
                                                  r'''$.discount''',
                                                ),
                                                isNew: getJsonField(
                                                  listProductsItem,
                                                  r'''$.is_new''',
                                                ),
                                                isHit: getJsonField(
                                                  listProductsItem,
                                                  r'''$.hit''',
                                                ),
                                                subName: getJsonField(
                                                  listProductsItem,
                                                  r'''$.subcategory_name''',
                                                ).toString(),
                                                color: getJsonField(
                                                  listProductsItem,
                                                  r'''$.color''',
                                                ).toString(),
                                                name: getJsonField(
                                                  listProductsItem,
                                                  r'''$.name''',
                                                ).toString(),
                                                proPriceRub: getJsonField(
                                                  listProductsItem,
                                                  r'''$.pro_price_rub''',
                                                ),
                                                proPriceByn: getJsonField(
                                                  listProductsItem,
                                                  r'''$.pro_price_bel''',
                                                ),
                                                discountPrice: getJsonField(
                                                  listProductsItem,
                                                  r'''$.discount_price''',
                                                ),
                                                fullPrice: getJsonField(
                                                  listProductsItem,
                                                  r'''$.price_bel''',
                                                ),
                                                productId: getJsonField(
                                                  listProductsItem,
                                                  r'''$.id''',
                                                ),
                                                cartItemsRows:
                                                    cartItemsCartItemsDetailsRowList,
                                                imagesList: (getJsonField(
                                                  listProductsItem,
                                                  r'''$.images_list''',
                                                  true,
                                                ) as List?)!
                                                    .map<String>(
                                                        (e) => e.toString())
                                                    .toList()
                                                    .cast<String>(),
                                                addToCart: () async {},
                                                removeCart: () async {},
                                                favorite: () async {},
                                                unfavorite: () async {},
                                              );
                                            },
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      ].divide(SizedBox(height: 14.0)),
                    ),
                  ),
                ),
                if ((isWeb
                        ? MediaQuery.viewInsetsOf(context).bottom > 0
                        : _isKeyboardVisible) ==
                    false)
                  Column(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      wrapWithModel(
                        model: _model.navBarModel,
                        updateCallback: () => safeSetState(() {}),
                        child: NavBarWidget(
                          index: 0,
                        ),
                      ),
                    ],
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
