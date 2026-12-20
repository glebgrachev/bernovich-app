import 'package:flutter/material.dart'
    show ChangeNotifier, Color, Colors, VoidCallback;
import '/backend/backend.dart';
import '/backend/schema/enums/enums.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:csv/csv.dart';
import 'package:synchronized/synchronized.dart';
import 'flutter_flow/flutter_flow_util.dart';

class FFAppState extends ChangeNotifier {
  static FFAppState _instance = FFAppState._internal();

  factory FFAppState() {
    return _instance;
  }

  FFAppState._internal();

  static void reset() {
    _instance = FFAppState._internal();
  }

  Future initializePersistedState() async {
    secureStorage = FlutterSecureStorage();
    await _safeInitAsync(() async {
      _adminID = await secureStorage.getString('ff_adminID') ?? _adminID;
    });
    await _safeInitAsync(() async {
      _apiKeyBepaid =
          await secureStorage.getString('ff_apiKeyBepaid') ?? _apiKeyBepaid;
    });
    await _safeInitAsync(() async {
      _apikeySupabase =
          await secureStorage.getString('ff_apikeySupabase') ?? _apikeySupabase;
    });
    await _safeInitAsync(() async {
      _apiKeyYandex =
          await secureStorage.getString('ff_apiKeyYandex') ?? _apiKeyYandex;
    });
    await _safeInitAsync(() async {
      _cartItems = (await secureStorage.getStringList('ff_cartItems'))
              ?.map(int.parse)
              .toList() ??
          _cartItems;
    });
    await _safeInitAsync(() async {
      _cartItemsCount =
          await secureStorage.getInt('ff_cartItemsCount') ?? _cartItemsCount;
    });
    await _safeInitAsync(() async {
      _clientidSdek =
          await secureStorage.getString('ff_clientidSdek') ?? _clientidSdek;
    });
    await _safeInitAsync(() async {
      _clientsecretSdek =
          await secureStorage.getString('ff_clientsecretSdek') ??
              _clientsecretSdek;
    });
    await _safeInitAsync(() async {
      if (await secureStorage.read(key: 'ff_deliveryAddress') != null) {
        try {
          final serializedData =
              await secureStorage.getString('ff_deliveryAddress') ?? '{}';
          _deliveryAddress =
              AddressStruct.fromSerializableMap(jsonDecode(serializedData));
        } catch (e) {
          print("Can't decode persisted data type. Error: $e.");
        }
      }
    });
    await _safeInitAsync(() async {
      _favorites = (await secureStorage.getStringList('ff_favorites'))
              ?.map(int.parse)
              .toList() ??
          _favorites;
    });
    await _safeInitAsync(() async {
      _guestUid = await secureStorage.getString('ff_guestUid') ?? _guestUid;
    });
    await _safeInitAsync(() async {
      _JWTEuropost =
          await secureStorage.getString('ff_JWTEuropost') ?? _JWTEuropost;
    });
    await _safeInitAsync(() async {
      _JWTSdek = await secureStorage.getString('ff_JWTSdek') ?? _JWTSdek;
    });
    await _safeInitAsync(() async {
      _LoginEuropost =
          await secureStorage.getString('ff_LoginEuropost') ?? _LoginEuropost;
    });
    await _safeInitAsync(() async {
      _loginSDEK = await secureStorage.getString('ff_loginSDEK') ?? _loginSDEK;
    });
    await _safeInitAsync(() async {
      _PasswordEuropost =
          await secureStorage.getString('ff_PasswordEuropost') ??
              _PasswordEuropost;
    });
    await _safeInitAsync(() async {
      _passwordSDEK =
          await secureStorage.getString('ff_passwordSDEK') ?? _passwordSDEK;
    });
    await _safeInitAsync(() async {
      if (await secureStorage.read(key: 'ff_selectedRecipient') != null) {
        try {
          final serializedData =
              await secureStorage.getString('ff_selectedRecipient') ?? '{}';
          _selectedRecipient =
              RecipientStruct.fromSerializableMap(jsonDecode(serializedData));
        } catch (e) {
          print("Can't decode persisted data type. Error: $e.");
        }
      }
    });
    await _safeInitAsync(() async {
      _ServiceNumberEuropost =
          await secureStorage.getString('ff_ServiceNumberEuropost') ??
              _ServiceNumberEuropost;
    });
    await _safeInitAsync(() async {
      _tokenBePaid =
          await secureStorage.getString('ff_tokenBePaid') ?? _tokenBePaid;
    });
    await _safeInitAsync(() async {
      _waitlist = (await secureStorage.getStringList('ff_waitlist'))
              ?.map(int.parse)
              .toList() ??
          _waitlist;
    });
    await _safeInitAsync(() async {
      _blogerPromoEnd =
          await secureStorage.read(key: 'ff_blogerPromoEnd') != null
              ? DateTime.fromMillisecondsSinceEpoch(
                  (await secureStorage.getInt('ff_blogerPromoEnd'))!)
              : _blogerPromoEnd;
    });
  }

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  late FlutterSecureStorage secureStorage;

  String _adminID = '';
  String get adminID => _adminID;
  set adminID(String value) {
    _adminID = value;
    secureStorage.setString('ff_adminID', value);
  }

  void deleteAdminID({bool resetState = false}) {
    if (resetState) {
      _adminID = '';
    }
    secureStorage.delete(key: 'ff_adminID');
  }

  String _apiKeyBepaid =
      'NDIyNTozODM0ZmJlZjFmZTZlYTAyNGVmNzdmNWM3OWVjN2ZmMWJhNzEwZWE2MjQxYzA4YzJmMzQxYWZkYThhZjRjMWM0';
  String get apiKeyBepaid => _apiKeyBepaid;
  set apiKeyBepaid(String value) {
    _apiKeyBepaid = value;
    secureStorage.setString('ff_apiKeyBepaid', value);
  }

  void deleteApiKeyBepaid({bool resetState = false}) {
    if (resetState) {
      _apiKeyBepaid =
          'NDIyNTozODM0ZmJlZjFmZTZlYTAyNGVmNzdmNWM3OWVjN2ZmMWJhNzEwZWE2MjQxYzA4YzJmMzQxYWZkYThhZjRjMWM0';
    }
    secureStorage.delete(key: 'ff_apiKeyBepaid');
  }

  String _apikeySupabase =
      'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJyb2xlIjoiYW5vbiIsImlzcyI6InN1cGFiYXNlIiwiaWF0IjoxNzU1MDMyNDAwLCJleHAiOjE5MTI3OTg4MDB9.Omg_JIH0V0uDLY2TiwNTBRTwLMZejYnS8-ptCOs0Lbk';
  String get apikeySupabase => _apikeySupabase;
  set apikeySupabase(String value) {
    _apikeySupabase = value;
    secureStorage.setString('ff_apikeySupabase', value);
  }

  void deleteApikeySupabase({bool resetState = false}) {
    if (resetState) {
      _apikeySupabase =
          'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJyb2xlIjoiYW5vbiIsImlzcyI6InN1cGFiYXNlIiwiaWF0IjoxNzU1MDMyNDAwLCJleHAiOjE5MTI3OTg4MDB9.Omg_JIH0V0uDLY2TiwNTBRTwLMZejYnS8-ptCOs0Lbk';
    }
    secureStorage.delete(key: 'ff_apikeySupabase');
  }

  String _apiKeyYandex = '92bcf7c3-bc98-4394-ad36-20828c6317f7';
  String get apiKeyYandex => _apiKeyYandex;
  set apiKeyYandex(String value) {
    _apiKeyYandex = value;
    secureStorage.setString('ff_apiKeyYandex', value);
  }

  void deleteApiKeyYandex({bool resetState = false}) {
    if (resetState) {
      _apiKeyYandex = '92bcf7c3-bc98-4394-ad36-20828c6317f7';
    }
    secureStorage.delete(key: 'ff_apiKeyYandex');
  }

  List<int> _cartItems = [];
  List<int> get cartItems => _cartItems;
  set cartItems(List<int> value) {
    _cartItems = value;
    secureStorage.setStringList(
        'ff_cartItems', value.map((x) => x.toString()).toList());
  }

  void deleteCartItems({bool resetState = false}) {
    if (resetState) {
      _cartItems = [];
    }
    secureStorage.delete(key: 'ff_cartItems');
  }

  void addToCartItems(int value) {
    cartItems.add(value);
    secureStorage.setStringList(
        'ff_cartItems', _cartItems.map((x) => x.toString()).toList());
  }

  void removeFromCartItems(int value) {
    cartItems.remove(value);
    secureStorage.setStringList(
        'ff_cartItems', _cartItems.map((x) => x.toString()).toList());
  }

  void removeAtIndexFromCartItems(int index) {
    cartItems.removeAt(index);
    secureStorage.setStringList(
        'ff_cartItems', _cartItems.map((x) => x.toString()).toList());
  }

  void updateCartItemsAtIndex(
    int index,
    int Function(int) updateFn,
  ) {
    cartItems[index] = updateFn(_cartItems[index]);
    secureStorage.setStringList(
        'ff_cartItems', _cartItems.map((x) => x.toString()).toList());
  }

  void insertAtIndexInCartItems(int index, int value) {
    cartItems.insert(index, value);
    secureStorage.setStringList(
        'ff_cartItems', _cartItems.map((x) => x.toString()).toList());
  }

  int _cartItemsCount = 0;
  int get cartItemsCount => _cartItemsCount;
  set cartItemsCount(int value) {
    _cartItemsCount = value;
    secureStorage.setInt('ff_cartItemsCount', value);
  }

  void deleteCartItemsCount({bool resetState = false}) {
    if (resetState) {
      _cartItemsCount = 0;
    }
    secureStorage.delete(key: 'ff_cartItemsCount');
  }

  List<CartItemStruct> _cartItemsDetails = [];
  List<CartItemStruct> get cartItemsDetails => _cartItemsDetails;
  set cartItemsDetails(List<CartItemStruct> value) {
    _cartItemsDetails = value;
  }

  void addToCartItemsDetails(CartItemStruct value) {
    cartItemsDetails.add(value);
  }

  void removeFromCartItemsDetails(CartItemStruct value) {
    cartItemsDetails.remove(value);
  }

  void removeAtIndexFromCartItemsDetails(int index) {
    cartItemsDetails.removeAt(index);
  }

  void updateCartItemsDetailsAtIndex(
    int index,
    CartItemStruct Function(CartItemStruct) updateFn,
  ) {
    cartItemsDetails[index] = updateFn(_cartItemsDetails[index]);
  }

  void insertAtIndexInCartItemsDetails(int index, CartItemStruct value) {
    cartItemsDetails.insert(index, value);
  }

  bool _cartUpdated = false;
  bool get cartUpdated => _cartUpdated;
  set cartUpdated(bool value) {
    _cartUpdated = value;
  }

  String _clientidSdek = 'wqGwiQx0gg8mLtiEKsUinjVSICCjtTEP';
  String get clientidSdek => _clientidSdek;
  set clientidSdek(String value) {
    _clientidSdek = value;
    secureStorage.setString('ff_clientidSdek', value);
  }

  void deleteClientidSdek({bool resetState = false}) {
    if (resetState) {
      _clientidSdek = 'wqGwiQx0gg8mLtiEKsUinjVSICCjtTEP';
    }
    secureStorage.delete(key: 'ff_clientidSdek');
  }

  String _clientsecretSdek = 'RmAmgvSgSl1yirlz9QupbzOJVqhCxcP5';
  String get clientsecretSdek => _clientsecretSdek;
  set clientsecretSdek(String value) {
    _clientsecretSdek = value;
    secureStorage.setString('ff_clientsecretSdek', value);
  }

  void deleteClientsecretSdek({bool resetState = false}) {
    if (resetState) {
      _clientsecretSdek = 'RmAmgvSgSl1yirlz9QupbzOJVqhCxcP5';
    }
    secureStorage.delete(key: 'ff_clientsecretSdek');
  }

  bool _countrySelected = false;
  bool get countrySelected => _countrySelected;
  set countrySelected(bool value) {
    _countrySelected = value;
  }

  AddressStruct _deliveryAddress = AddressStruct();
  AddressStruct get deliveryAddress => _deliveryAddress;
  set deliveryAddress(AddressStruct value) {
    _deliveryAddress = value;
    secureStorage.setString('ff_deliveryAddress', value.serialize());
  }

  void deleteDeliveryAddress({bool resetState = false}) {
    if (resetState) {
      _deliveryAddress = AddressStruct();
    }
    secureStorage.delete(key: 'ff_deliveryAddress');
  }

  void updateDeliveryAddressStruct(Function(AddressStruct) updateFn) {
    updateFn(_deliveryAddress);
    secureStorage.setString('ff_deliveryAddress', _deliveryAddress.serialize());
  }

  String _deliveryType = 'notSet';
  String get deliveryType => _deliveryType;
  set deliveryType(String value) {
    _deliveryType = value;
  }

  bool _dropCountry = false;
  bool get dropCountry => _dropCountry;
  set dropCountry(bool value) {
    _dropCountry = value;
  }

  List<EuropostPointsStruct> _europostPoints = [];
  List<EuropostPointsStruct> get europostPoints => _europostPoints;
  set europostPoints(List<EuropostPointsStruct> value) {
    _europostPoints = value;
  }

  void addToEuropostPoints(EuropostPointsStruct value) {
    europostPoints.add(value);
  }

  void removeFromEuropostPoints(EuropostPointsStruct value) {
    europostPoints.remove(value);
  }

  void removeAtIndexFromEuropostPoints(int index) {
    europostPoints.removeAt(index);
  }

  void updateEuropostPointsAtIndex(
    int index,
    EuropostPointsStruct Function(EuropostPointsStruct) updateFn,
  ) {
    europostPoints[index] = updateFn(_europostPoints[index]);
  }

  void insertAtIndexInEuropostPoints(int index, EuropostPointsStruct value) {
    europostPoints.insert(index, value);
  }

  List<int> _favorites = [];
  List<int> get favorites => _favorites;
  set favorites(List<int> value) {
    _favorites = value;
    secureStorage.setStringList(
        'ff_favorites', value.map((x) => x.toString()).toList());
  }

  void deleteFavorites({bool resetState = false}) {
    if (resetState) {
      _favorites = [];
    }
    secureStorage.delete(key: 'ff_favorites');
  }

  void addToFavorites(int value) {
    favorites.add(value);
    secureStorage.setStringList(
        'ff_favorites', _favorites.map((x) => x.toString()).toList());
  }

  void removeFromFavorites(int value) {
    favorites.remove(value);
    secureStorage.setStringList(
        'ff_favorites', _favorites.map((x) => x.toString()).toList());
  }

  void removeAtIndexFromFavorites(int index) {
    favorites.removeAt(index);
    secureStorage.setStringList(
        'ff_favorites', _favorites.map((x) => x.toString()).toList());
  }

  void updateFavoritesAtIndex(
    int index,
    int Function(int) updateFn,
  ) {
    favorites[index] = updateFn(_favorites[index]);
    secureStorage.setStringList(
        'ff_favorites', _favorites.map((x) => x.toString()).toList());
  }

  void insertAtIndexInFavorites(int index, int value) {
    favorites.insert(index, value);
    secureStorage.setStringList(
        'ff_favorites', _favorites.map((x) => x.toString()).toList());
  }

  List<int> _giftCartItems = [];
  List<int> get giftCartItems => _giftCartItems;
  set giftCartItems(List<int> value) {
    _giftCartItems = value;
  }

  void addToGiftCartItems(int value) {
    giftCartItems.add(value);
  }

  void removeFromGiftCartItems(int value) {
    giftCartItems.remove(value);
  }

  void removeAtIndexFromGiftCartItems(int index) {
    giftCartItems.removeAt(index);
  }

  void updateGiftCartItemsAtIndex(
    int index,
    int Function(int) updateFn,
  ) {
    giftCartItems[index] = updateFn(_giftCartItems[index]);
  }

  void insertAtIndexInGiftCartItems(int index, int value) {
    giftCartItems.insert(index, value);
  }

  String _guestUid = '';
  String get guestUid => _guestUid;
  set guestUid(String value) {
    _guestUid = value;
    secureStorage.setString('ff_guestUid', value);
  }

  void deleteGuestUid({bool resetState = false}) {
    if (resetState) {
      _guestUid = '';
    }
    secureStorage.delete(key: 'ff_guestUid');
  }

  String _JWTEuropost =
      'eyJhbGciOiJSUzUxMk0iLCJ0eXAiOiJKV1QifQ.eyJMb2dpbklkIjoiMzMxMDMiLCJMb2dpblR5cGVJZCI6IjEiLCJpYXQiOiIxNzYwMzc5ODQ2IiwianRpIjoie0U3MDA2RTQwLUUzNEMtNDU5NS04OTM5LUI3MUQwOTY4NTc0NX0ifQ.HPpwFkb_zKZKMGtEMaX6DFSz-AkCP-VXbj208tFNrhbfQ3E2K1KClP-_qkMbB5H7iCaAdwal9o41R__WfGZRQJarpcYMGnVuFbOyTxeUXJ7gRPpFFjBCdDIewhLFJDdCY5G0aNM2FBYp4nZTlIGYFtY7tQrmqut3x3lzo6OdYQRNbVPzgjKidppNhLKusrKbA7PHjxjPbkJMc6uJRPnME3JzOVq2kyyP1bpEVafO2Nt2fQVaAFBan1TfSnCfybIG3N_ZcWjsy1M2bdGB1RyVNWg0df5nFfyeOmRW6GU4bgP7uY7U3UrcGtXLRaqscCx6MM7OAMxIJzd94rYp6fXWqg';
  String get JWTEuropost => _JWTEuropost;
  set JWTEuropost(String value) {
    _JWTEuropost = value;
    secureStorage.setString('ff_JWTEuropost', value);
  }

  void deleteJWTEuropost({bool resetState = false}) {
    if (resetState) {
      _JWTEuropost =
          'eyJhbGciOiJSUzUxMk0iLCJ0eXAiOiJKV1QifQ.eyJMb2dpbklkIjoiMzMxMDMiLCJMb2dpblR5cGVJZCI6IjEiLCJpYXQiOiIxNzYwMzc5ODQ2IiwianRpIjoie0U3MDA2RTQwLUUzNEMtNDU5NS04OTM5LUI3MUQwOTY4NTc0NX0ifQ.HPpwFkb_zKZKMGtEMaX6DFSz-AkCP-VXbj208tFNrhbfQ3E2K1KClP-_qkMbB5H7iCaAdwal9o41R__WfGZRQJarpcYMGnVuFbOyTxeUXJ7gRPpFFjBCdDIewhLFJDdCY5G0aNM2FBYp4nZTlIGYFtY7tQrmqut3x3lzo6OdYQRNbVPzgjKidppNhLKusrKbA7PHjxjPbkJMc6uJRPnME3JzOVq2kyyP1bpEVafO2Nt2fQVaAFBan1TfSnCfybIG3N_ZcWjsy1M2bdGB1RyVNWg0df5nFfyeOmRW6GU4bgP7uY7U3UrcGtXLRaqscCx6MM7OAMxIJzd94rYp6fXWqg';
    }
    secureStorage.delete(key: 'ff_JWTEuropost');
  }

  String _JWTSdek = '';
  String get JWTSdek => _JWTSdek;
  set JWTSdek(String value) {
    _JWTSdek = value;
    secureStorage.setString('ff_JWTSdek', value);
  }

  void deleteJWTSdek({bool resetState = false}) {
    if (resetState) {
      _JWTSdek = '';
    }
    secureStorage.delete(key: 'ff_JWTSdek');
  }

  String _LoginEuropost = '191250811_Kharlap';
  String get LoginEuropost => _LoginEuropost;
  set LoginEuropost(String value) {
    _LoginEuropost = value;
    secureStorage.setString('ff_LoginEuropost', value);
  }

  void deleteLoginEuropost({bool resetState = false}) {
    if (resetState) {
      _LoginEuropost = '191250811_Kharlap';
    }
    secureStorage.delete(key: 'ff_LoginEuropost');
  }

  String _loginSDEK = 'wqGwiQx0gg8mLtiEKsUinjVSICCjtTEP';
  String get loginSDEK => _loginSDEK;
  set loginSDEK(String value) {
    _loginSDEK = value;
    secureStorage.setString('ff_loginSDEK', value);
  }

  void deleteLoginSDEK({bool resetState = false}) {
    if (resetState) {
      _loginSDEK = 'wqGwiQx0gg8mLtiEKsUinjVSICCjtTEP';
    }
    secureStorage.delete(key: 'ff_loginSDEK');
  }

  StatusOrder? _orderStatus = StatusOrder.created;
  StatusOrder? get orderStatus => _orderStatus;
  set orderStatus(StatusOrder? value) {
    _orderStatus = value;
  }

  String _PasswordEuropost = 'G739KMFOPTHE001';
  String get PasswordEuropost => _PasswordEuropost;
  set PasswordEuropost(String value) {
    _PasswordEuropost = value;
    secureStorage.setString('ff_PasswordEuropost', value);
  }

  void deletePasswordEuropost({bool resetState = false}) {
    if (resetState) {
      _PasswordEuropost = 'G739KMFOPTHE001';
    }
    secureStorage.delete(key: 'ff_PasswordEuropost');
  }

  String _passwordSDEK = 'RmAmgvSgSl1yirlz9QupbzOJVqhCxcP5';
  String get passwordSDEK => _passwordSDEK;
  set passwordSDEK(String value) {
    _passwordSDEK = value;
    secureStorage.setString('ff_passwordSDEK', value);
  }

  void deletePasswordSDEK({bool resetState = false}) {
    if (resetState) {
      _passwordSDEK = 'RmAmgvSgSl1yirlz9QupbzOJVqhCxcP5';
    }
    secureStorage.delete(key: 'ff_passwordSDEK');
  }

  String _paymentToken = '';
  String get paymentToken => _paymentToken;
  set paymentToken(String value) {
    _paymentToken = value;
  }

  String _paymentTokenBepaid = '';
  String get paymentTokenBepaid => _paymentTokenBepaid;
  set paymentTokenBepaid(String value) {
    _paymentTokenBepaid = value;
  }

  String _phone = '';
  String get phone => _phone;
  set phone(String value) {
    _phone = value;
  }

  String _proPromoOwner = '';
  String get proPromoOwner => _proPromoOwner;
  set proPromoOwner(String value) {
    _proPromoOwner = value;
  }

  String _selectedComment = '';
  String get selectedComment => _selectedComment;
  set selectedComment(String value) {
    _selectedComment = value;
  }

  UserLocationStruct _selectedCountry = UserLocationStruct();
  UserLocationStruct get selectedCountry => _selectedCountry;
  set selectedCountry(UserLocationStruct value) {
    _selectedCountry = value;
  }

  void updateSelectedCountryStruct(Function(UserLocationStruct) updateFn) {
    updateFn(_selectedCountry);
  }

  EuropostPointsStruct _selectedEuropostPoint = EuropostPointsStruct();
  EuropostPointsStruct get selectedEuropostPoint => _selectedEuropostPoint;
  set selectedEuropostPoint(EuropostPointsStruct value) {
    _selectedEuropostPoint = value;
  }

  void updateSelectedEuropostPointStruct(
      Function(EuropostPointsStruct) updateFn) {
    updateFn(_selectedEuropostPoint);
  }

  PromocodeStruct _selectedPromocode = PromocodeStruct();
  PromocodeStruct get selectedPromocode => _selectedPromocode;
  set selectedPromocode(PromocodeStruct value) {
    _selectedPromocode = value;
  }

  void updateSelectedPromocodeStruct(Function(PromocodeStruct) updateFn) {
    updateFn(_selectedPromocode);
  }

  PaymentType? _selectedPaymentType = PaymentType.online;
  PaymentType? get selectedPaymentType => _selectedPaymentType;
  set selectedPaymentType(PaymentType? value) {
    _selectedPaymentType = value;
  }

  SdekPointStruct _selectedSdekPoint = SdekPointStruct();
  SdekPointStruct get selectedSdekPoint => _selectedSdekPoint;
  set selectedSdekPoint(SdekPointStruct value) {
    _selectedSdekPoint = value;
  }

  void updateSelectedSdekPointStruct(Function(SdekPointStruct) updateFn) {
    updateFn(_selectedSdekPoint);
  }

  RecipientStruct _selectedRecipient = RecipientStruct();
  RecipientStruct get selectedRecipient => _selectedRecipient;
  set selectedRecipient(RecipientStruct value) {
    _selectedRecipient = value;
    secureStorage.setString('ff_selectedRecipient', value.serialize());
  }

  void deleteSelectedRecipient({bool resetState = false}) {
    if (resetState) {
      _selectedRecipient = RecipientStruct();
    }
    secureStorage.delete(key: 'ff_selectedRecipient');
  }

  void updateSelectedRecipientStruct(Function(RecipientStruct) updateFn) {
    updateFn(_selectedRecipient);
    secureStorage.setString(
        'ff_selectedRecipient', _selectedRecipient.serialize());
  }

  String _selectedCourierAddress = '';
  String get selectedCourierAddress => _selectedCourierAddress;
  set selectedCourierAddress(String value) {
    _selectedCourierAddress = value;
  }

  String _ServiceNumberEuropost = 'D0E68F19-8D95-468D-902B-D1ED06CA0A8F';
  String get ServiceNumberEuropost => _ServiceNumberEuropost;
  set ServiceNumberEuropost(String value) {
    _ServiceNumberEuropost = value;
    secureStorage.setString('ff_ServiceNumberEuropost', value);
  }

  void deleteServiceNumberEuropost({bool resetState = false}) {
    if (resetState) {
      _ServiceNumberEuropost = 'D0E68F19-8D95-468D-902B-D1ED06CA0A8F';
    }
    secureStorage.delete(key: 'ff_ServiceNumberEuropost');
  }

  bool _sortProducts = false;
  bool get sortProducts => _sortProducts;
  set sortProducts(bool value) {
    _sortProducts = value;
  }

  SortProducts? _sortSelection = SortProducts.new_item;
  SortProducts? get sortSelection => _sortSelection;
  set sortSelection(SortProducts? value) {
    _sortSelection = value;
  }

  double _sumCart = 0.0;
  double get sumCart => _sumCart;
  set sumCart(double value) {
    _sumCart = value;
  }

  double _sumDelivery = 0.0;
  double get sumDelivery => _sumDelivery;
  set sumDelivery(double value) {
    _sumDelivery = value;
  }

  double _sumDiscountPromocode = 0.0;
  double get sumDiscountPromocode => _sumDiscountPromocode;
  set sumDiscountPromocode(double value) {
    _sumDiscountPromocode = value;
  }

  double _sumToPay = 0.0;
  double get sumToPay => _sumToPay;
  set sumToPay(double value) {
    _sumToPay = value;
  }

  String _tokenBePaid =
      'NDIyNTozODM0ZmJlZjFmZTZlYTAyNGVmNzdmNWM3OWVjN2ZmMWJhNzEwZWE2MjQxYzA4YzJmMzQxYWZkYThhZjRjMWM0';
  String get tokenBePaid => _tokenBePaid;
  set tokenBePaid(String value) {
    _tokenBePaid = value;
    secureStorage.setString('ff_tokenBePaid', value);
  }

  void deleteTokenBePaid({bool resetState = false}) {
    if (resetState) {
      _tokenBePaid =
          'NDIyNTozODM0ZmJlZjFmZTZlYTAyNGVmNzdmNWM3OWVjN2ZmMWJhNzEwZWE2MjQxYzA4YzJmMzQxYWZkYThhZjRjMWM0';
    }
    secureStorage.delete(key: 'ff_tokenBePaid');
  }

  int _unreadMessages = 0;
  int get unreadMessages => _unreadMessages;
  set unreadMessages(int value) {
    _unreadMessages = value;
  }

  bool _useBonuses = false;
  bool get useBonuses => _useBonuses;
  set useBonuses(bool value) {
    _useBonuses = value;
  }

  bool _usePromo = false;
  bool get usePromo => _usePromo;
  set usePromo(bool value) {
    _usePromo = value;
  }

  UserRole? _userRole = UserRole.customer;
  UserRole? get userRole => _userRole;
  set userRole(UserRole? value) {
    _userRole = value;
  }

  List<LatLng> _locationOrders = [
    LatLng(55.7749, 37.6344),
    LatLng(55.7423, 37.6156),
    LatLng(55.7414, 37.6207)
  ];
  List<LatLng> get locationOrders => _locationOrders;
  set locationOrders(List<LatLng> value) {
    _locationOrders = value;
  }

  void addToLocationOrders(LatLng value) {
    locationOrders.add(value);
  }

  void removeFromLocationOrders(LatLng value) {
    locationOrders.remove(value);
  }

  void removeAtIndexFromLocationOrders(int index) {
    locationOrders.removeAt(index);
  }

  void updateLocationOrdersAtIndex(
    int index,
    LatLng Function(LatLng) updateFn,
  ) {
    locationOrders[index] = updateFn(_locationOrders[index]);
  }

  void insertAtIndexInLocationOrders(int index, LatLng value) {
    locationOrders.insert(index, value);
  }

  String _functionUrl =
      'https://getdirections-getdirections-pjntv4djlq-uc.a.run.app';
  String get functionUrl => _functionUrl;
  set functionUrl(String value) {
    _functionUrl = value;
  }

  List<int> _waitlist = [];
  List<int> get waitlist => _waitlist;
  set waitlist(List<int> value) {
    _waitlist = value;
    secureStorage.setStringList(
        'ff_waitlist', value.map((x) => x.toString()).toList());
  }

  void deleteWaitlist({bool resetState = false}) {
    if (resetState) {
      _waitlist = [];
    }
    secureStorage.delete(key: 'ff_waitlist');
  }

  void addToWaitlist(int value) {
    waitlist.add(value);
    secureStorage.setStringList(
        'ff_waitlist', _waitlist.map((x) => x.toString()).toList());
  }

  void removeFromWaitlist(int value) {
    waitlist.remove(value);
    secureStorage.setStringList(
        'ff_waitlist', _waitlist.map((x) => x.toString()).toList());
  }

  void removeAtIndexFromWaitlist(int index) {
    waitlist.removeAt(index);
    secureStorage.setStringList(
        'ff_waitlist', _waitlist.map((x) => x.toString()).toList());
  }

  void updateWaitlistAtIndex(
    int index,
    int Function(int) updateFn,
  ) {
    waitlist[index] = updateFn(_waitlist[index]);
    secureStorage.setStringList(
        'ff_waitlist', _waitlist.map((x) => x.toString()).toList());
  }

  void insertAtIndexInWaitlist(int index, int value) {
    waitlist.insert(index, value);
    secureStorage.setStringList(
        'ff_waitlist', _waitlist.map((x) => x.toString()).toList());
  }

  DateTime? _blogerPromoEnd =
      DateTime.fromMillisecondsSinceEpoch(4917661200000);
  DateTime? get blogerPromoEnd => _blogerPromoEnd;
  set blogerPromoEnd(DateTime? value) {
    _blogerPromoEnd = value;
    value != null
        ? secureStorage.setInt(
            'ff_blogerPromoEnd', value.millisecondsSinceEpoch)
        : secureStorage.remove('ff_blogerPromoEnd');
  }

  void deleteBlogerPromoEnd({bool resetState = false}) {
    if (resetState) {
      _blogerPromoEnd = DateTime.fromMillisecondsSinceEpoch(4917661200000);
    }
    secureStorage.delete(key: 'ff_blogerPromoEnd');
  }
}

void _safeInit(Function() initializeField) {
  try {
    initializeField();
  } catch (_) {}
}

Future _safeInitAsync(Function() initializeField) async {
  try {
    await initializeField();
  } catch (_) {}
}

extension FlutterSecureStorageExtensions on FlutterSecureStorage {
  static final _lock = Lock();

  Future<void> writeSync({required String key, String? value}) async =>
      await _lock.synchronized(() async {
        await write(key: key, value: value);
      });

  void remove(String key) => delete(key: key);

  Future<String?> getString(String key) async => await read(key: key);
  Future<void> setString(String key, String value) async =>
      await writeSync(key: key, value: value);

  Future<bool?> getBool(String key) async {
    final value = await read(key: key);
    return value == null ? null : value == 'true';
  }

  Future<void> setBool(String key, bool value) async =>
      await writeSync(key: key, value: value.toString());

  Future<int?> getInt(String key) async =>
      int.tryParse(await read(key: key) ?? '');
  Future<void> setInt(String key, int value) async =>
      await writeSync(key: key, value: value.toString());

  Future<double?> getDouble(String key) async =>
      double.tryParse(await read(key: key) ?? '');
  Future<void> setDouble(String key, double value) async =>
      await writeSync(key: key, value: value.toString());

  Future<List<String>?> getStringList(String key) async =>
      await read(key: key).then((result) {
        if (result == null || result.isEmpty) {
          return null;
        }
        // Lists are stored as JSON. Older versions stored CSV, which never
        // starts with `["` because CSV quotes any field containing a quote.
        if (result == '[]' || result.startsWith('["')) {
          return (jsonDecode(result) as List).map((e) => e.toString()).toList();
        }
        return const CsvToListConverter(shouldParseNumbers: false)
            .convert(result)
            .first
            .map((e) => e.toString())
            .toList();
      });
  Future<void> setStringList(String key, List<String> value) async =>
      await writeSync(key: key, value: jsonEncode(value));
}
