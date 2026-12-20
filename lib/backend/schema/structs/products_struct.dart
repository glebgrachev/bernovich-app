// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart' hide Type;

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ProductsStruct extends FFFirebaseStruct {
  ProductsStruct({
    int? id,
    String? createdAt,
    String? name,
    int? category,
    int? subcategory,
    String? dateStart,
    String? dateEnd,
    int? discount,
    String? photo,
    String? description,
    int? countInStock,
    bool? highlighted,
    String? unit,
    bool? isActive,
    double? discountPrice,
    double? priceBel,
    double? weight,
    String? country,
    List<String>? imagesList,
    String? status,
    String? about,
    bool? vegan,
    int? diameter,
    int? ean,
    String? ingredients,
    int? carton,
    int? glass,
    int? aluminium,
    int? plastic,
    String? color,
    int? pricePairBel,
    bool? isNew,
    bool? hit,
    bool? liquidation,
    bool? sale,
    double? pricePro,
    int? priceRub,
    double? proPriceBel,
    int? proPriceRub,
    String? categoryName,
    String? subcategoryName,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _id = id,
        _createdAt = createdAt,
        _name = name,
        _category = category,
        _subcategory = subcategory,
        _dateStart = dateStart,
        _dateEnd = dateEnd,
        _discount = discount,
        _photo = photo,
        _description = description,
        _countInStock = countInStock,
        _highlighted = highlighted,
        _unit = unit,
        _isActive = isActive,
        _discountPrice = discountPrice,
        _priceBel = priceBel,
        _weight = weight,
        _country = country,
        _imagesList = imagesList,
        _status = status,
        _about = about,
        _vegan = vegan,
        _diameter = diameter,
        _ean = ean,
        _ingredients = ingredients,
        _carton = carton,
        _glass = glass,
        _aluminium = aluminium,
        _plastic = plastic,
        _color = color,
        _pricePairBel = pricePairBel,
        _isNew = isNew,
        _hit = hit,
        _liquidation = liquidation,
        _sale = sale,
        _pricePro = pricePro,
        _priceRub = priceRub,
        _proPriceBel = proPriceBel,
        _proPriceRub = proPriceRub,
        _categoryName = categoryName,
        _subcategoryName = subcategoryName,
        super(firestoreUtilData);

  // "id" field.
  int? _id;
  int get id => _id ?? 0;
  set id(int? val) => _id = val;

  void incrementId(int amount) => id = id + amount;

  bool hasId() => _id != null;

  // "created_at" field.
  String? _createdAt;
  String get createdAt => _createdAt ?? '';
  set createdAt(String? val) => _createdAt = val;

  bool hasCreatedAt() => _createdAt != null;

  // "name" field.
  String? _name;
  String get name => _name ?? '';
  set name(String? val) => _name = val;

  bool hasName() => _name != null;

  // "category" field.
  int? _category;
  int get category => _category ?? 0;
  set category(int? val) => _category = val;

  void incrementCategory(int amount) => category = category + amount;

  bool hasCategory() => _category != null;

  // "subcategory" field.
  int? _subcategory;
  int get subcategory => _subcategory ?? 0;
  set subcategory(int? val) => _subcategory = val;

  void incrementSubcategory(int amount) => subcategory = subcategory + amount;

  bool hasSubcategory() => _subcategory != null;

  // "date_start" field.
  String? _dateStart;
  String get dateStart => _dateStart ?? '';
  set dateStart(String? val) => _dateStart = val;

  bool hasDateStart() => _dateStart != null;

  // "date_end" field.
  String? _dateEnd;
  String get dateEnd => _dateEnd ?? '';
  set dateEnd(String? val) => _dateEnd = val;

  bool hasDateEnd() => _dateEnd != null;

  // "discount" field.
  int? _discount;
  int get discount => _discount ?? 0;
  set discount(int? val) => _discount = val;

  void incrementDiscount(int amount) => discount = discount + amount;

  bool hasDiscount() => _discount != null;

  // "photo" field.
  String? _photo;
  String get photo => _photo ?? '';
  set photo(String? val) => _photo = val;

  bool hasPhoto() => _photo != null;

  // "description" field.
  String? _description;
  String get description => _description ?? '';
  set description(String? val) => _description = val;

  bool hasDescription() => _description != null;

  // "count_in_stock" field.
  int? _countInStock;
  int get countInStock => _countInStock ?? 0;
  set countInStock(int? val) => _countInStock = val;

  void incrementCountInStock(int amount) =>
      countInStock = countInStock + amount;

  bool hasCountInStock() => _countInStock != null;

  // "highlighted" field.
  bool? _highlighted;
  bool get highlighted => _highlighted ?? false;
  set highlighted(bool? val) => _highlighted = val;

  bool hasHighlighted() => _highlighted != null;

  // "unit" field.
  String? _unit;
  String get unit => _unit ?? '';
  set unit(String? val) => _unit = val;

  bool hasUnit() => _unit != null;

  // "is_active" field.
  bool? _isActive;
  bool get isActive => _isActive ?? false;
  set isActive(bool? val) => _isActive = val;

  bool hasIsActive() => _isActive != null;

  // "discount_price" field.
  double? _discountPrice;
  double get discountPrice => _discountPrice ?? 0.0;
  set discountPrice(double? val) => _discountPrice = val;

  void incrementDiscountPrice(double amount) =>
      discountPrice = discountPrice + amount;

  bool hasDiscountPrice() => _discountPrice != null;

  // "price_bel" field.
  double? _priceBel;
  double get priceBel => _priceBel ?? 0.0;
  set priceBel(double? val) => _priceBel = val;

  void incrementPriceBel(double amount) => priceBel = priceBel + amount;

  bool hasPriceBel() => _priceBel != null;

  // "weight" field.
  double? _weight;
  double get weight => _weight ?? 0.0;
  set weight(double? val) => _weight = val;

  void incrementWeight(double amount) => weight = weight + amount;

  bool hasWeight() => _weight != null;

  // "country" field.
  String? _country;
  String get country => _country ?? '';
  set country(String? val) => _country = val;

  bool hasCountry() => _country != null;

  // "images_list" field.
  List<String>? _imagesList;
  List<String> get imagesList => _imagesList ?? const [];
  set imagesList(List<String>? val) => _imagesList = val;

  void updateImagesList(Function(List<String>) updateFn) {
    updateFn(_imagesList ??= []);
  }

  bool hasImagesList() => _imagesList != null;

  // "status" field.
  String? _status;
  String get status => _status ?? '';
  set status(String? val) => _status = val;

  bool hasStatus() => _status != null;

  // "about" field.
  String? _about;
  String get about => _about ?? '';
  set about(String? val) => _about = val;

  bool hasAbout() => _about != null;

  // "vegan" field.
  bool? _vegan;
  bool get vegan => _vegan ?? false;
  set vegan(bool? val) => _vegan = val;

  bool hasVegan() => _vegan != null;

  // "diameter" field.
  int? _diameter;
  int get diameter => _diameter ?? 0;
  set diameter(int? val) => _diameter = val;

  void incrementDiameter(int amount) => diameter = diameter + amount;

  bool hasDiameter() => _diameter != null;

  // "ean" field.
  int? _ean;
  int get ean => _ean ?? 0;
  set ean(int? val) => _ean = val;

  void incrementEan(int amount) => ean = ean + amount;

  bool hasEan() => _ean != null;

  // "ingredients" field.
  String? _ingredients;
  String get ingredients => _ingredients ?? '';
  set ingredients(String? val) => _ingredients = val;

  bool hasIngredients() => _ingredients != null;

  // "carton" field.
  int? _carton;
  int get carton => _carton ?? 0;
  set carton(int? val) => _carton = val;

  void incrementCarton(int amount) => carton = carton + amount;

  bool hasCarton() => _carton != null;

  // "glass" field.
  int? _glass;
  int get glass => _glass ?? 0;
  set glass(int? val) => _glass = val;

  void incrementGlass(int amount) => glass = glass + amount;

  bool hasGlass() => _glass != null;

  // "aluminium" field.
  int? _aluminium;
  int get aluminium => _aluminium ?? 0;
  set aluminium(int? val) => _aluminium = val;

  void incrementAluminium(int amount) => aluminium = aluminium + amount;

  bool hasAluminium() => _aluminium != null;

  // "plastic" field.
  int? _plastic;
  int get plastic => _plastic ?? 0;
  set plastic(int? val) => _plastic = val;

  void incrementPlastic(int amount) => plastic = plastic + amount;

  bool hasPlastic() => _plastic != null;

  // "color" field.
  String? _color;
  String get color => _color ?? '';
  set color(String? val) => _color = val;

  bool hasColor() => _color != null;

  // "price_pair_bel" field.
  int? _pricePairBel;
  int get pricePairBel => _pricePairBel ?? 0;
  set pricePairBel(int? val) => _pricePairBel = val;

  void incrementPricePairBel(int amount) =>
      pricePairBel = pricePairBel + amount;

  bool hasPricePairBel() => _pricePairBel != null;

  // "is_new" field.
  bool? _isNew;
  bool get isNew => _isNew ?? false;
  set isNew(bool? val) => _isNew = val;

  bool hasIsNew() => _isNew != null;

  // "hit" field.
  bool? _hit;
  bool get hit => _hit ?? false;
  set hit(bool? val) => _hit = val;

  bool hasHit() => _hit != null;

  // "liquidation" field.
  bool? _liquidation;
  bool get liquidation => _liquidation ?? false;
  set liquidation(bool? val) => _liquidation = val;

  bool hasLiquidation() => _liquidation != null;

  // "sale" field.
  bool? _sale;
  bool get sale => _sale ?? false;
  set sale(bool? val) => _sale = val;

  bool hasSale() => _sale != null;

  // "price_pro" field.
  double? _pricePro;
  double get pricePro => _pricePro ?? 0.0;
  set pricePro(double? val) => _pricePro = val;

  void incrementPricePro(double amount) => pricePro = pricePro + amount;

  bool hasPricePro() => _pricePro != null;

  // "price_rub" field.
  int? _priceRub;
  int get priceRub => _priceRub ?? 0;
  set priceRub(int? val) => _priceRub = val;

  void incrementPriceRub(int amount) => priceRub = priceRub + amount;

  bool hasPriceRub() => _priceRub != null;

  // "pro_price_bel" field.
  double? _proPriceBel;
  double get proPriceBel => _proPriceBel ?? 0.0;
  set proPriceBel(double? val) => _proPriceBel = val;

  void incrementProPriceBel(double amount) =>
      proPriceBel = proPriceBel + amount;

  bool hasProPriceBel() => _proPriceBel != null;

  // "pro_price_rub" field.
  int? _proPriceRub;
  int get proPriceRub => _proPriceRub ?? 0;
  set proPriceRub(int? val) => _proPriceRub = val;

  void incrementProPriceRub(int amount) => proPriceRub = proPriceRub + amount;

  bool hasProPriceRub() => _proPriceRub != null;

  // "category_name" field.
  String? _categoryName;
  String get categoryName => _categoryName ?? '';
  set categoryName(String? val) => _categoryName = val;

  bool hasCategoryName() => _categoryName != null;

  // "subcategory_name" field.
  String? _subcategoryName;
  String get subcategoryName => _subcategoryName ?? '';
  set subcategoryName(String? val) => _subcategoryName = val;

  bool hasSubcategoryName() => _subcategoryName != null;

  static ProductsStruct fromMap(Map<String, dynamic> data) => ProductsStruct(
        id: castToType<int>(data['id']),
        createdAt: data['created_at'] as String?,
        name: data['name'] as String?,
        category: castToType<int>(data['category']),
        subcategory: castToType<int>(data['subcategory']),
        dateStart: data['date_start'] as String?,
        dateEnd: data['date_end'] as String?,
        discount: castToType<int>(data['discount']),
        photo: data['photo'] as String?,
        description: data['description'] as String?,
        countInStock: castToType<int>(data['count_in_stock']),
        highlighted: data['highlighted'] as bool?,
        unit: data['unit'] as String?,
        isActive: data['is_active'] as bool?,
        discountPrice: castToType<double>(data['discount_price']),
        priceBel: castToType<double>(data['price_bel']),
        weight: castToType<double>(data['weight']),
        country: data['country'] as String?,
        imagesList: getDataList(data['images_list']),
        status: data['status'] as String?,
        about: data['about'] as String?,
        vegan: data['vegan'] as bool?,
        diameter: castToType<int>(data['diameter']),
        ean: castToType<int>(data['ean']),
        ingredients: data['ingredients'] as String?,
        carton: castToType<int>(data['carton']),
        glass: castToType<int>(data['glass']),
        aluminium: castToType<int>(data['aluminium']),
        plastic: castToType<int>(data['plastic']),
        color: data['color'] as String?,
        pricePairBel: castToType<int>(data['price_pair_bel']),
        isNew: data['is_new'] as bool?,
        hit: data['hit'] as bool?,
        liquidation: data['liquidation'] as bool?,
        sale: data['sale'] as bool?,
        pricePro: castToType<double>(data['price_pro']),
        priceRub: castToType<int>(data['price_rub']),
        proPriceBel: castToType<double>(data['pro_price_bel']),
        proPriceRub: castToType<int>(data['pro_price_rub']),
        categoryName: data['category_name'] as String?,
        subcategoryName: data['subcategory_name'] as String?,
      );

  static ProductsStruct? maybeFromMap(dynamic data) =>
      data is Map ? ProductsStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'id': _id,
        'created_at': _createdAt,
        'name': _name,
        'category': _category,
        'subcategory': _subcategory,
        'date_start': _dateStart,
        'date_end': _dateEnd,
        'discount': _discount,
        'photo': _photo,
        'description': _description,
        'count_in_stock': _countInStock,
        'highlighted': _highlighted,
        'unit': _unit,
        'is_active': _isActive,
        'discount_price': _discountPrice,
        'price_bel': _priceBel,
        'weight': _weight,
        'country': _country,
        'images_list': _imagesList,
        'status': _status,
        'about': _about,
        'vegan': _vegan,
        'diameter': _diameter,
        'ean': _ean,
        'ingredients': _ingredients,
        'carton': _carton,
        'glass': _glass,
        'aluminium': _aluminium,
        'plastic': _plastic,
        'color': _color,
        'price_pair_bel': _pricePairBel,
        'is_new': _isNew,
        'hit': _hit,
        'liquidation': _liquidation,
        'sale': _sale,
        'price_pro': _pricePro,
        'price_rub': _priceRub,
        'pro_price_bel': _proPriceBel,
        'pro_price_rub': _proPriceRub,
        'category_name': _categoryName,
        'subcategory_name': _subcategoryName,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'id': serializeParam(
          _id,
          ParamType.int,
        ),
        'created_at': serializeParam(
          _createdAt,
          ParamType.String,
        ),
        'name': serializeParam(
          _name,
          ParamType.String,
        ),
        'category': serializeParam(
          _category,
          ParamType.int,
        ),
        'subcategory': serializeParam(
          _subcategory,
          ParamType.int,
        ),
        'date_start': serializeParam(
          _dateStart,
          ParamType.String,
        ),
        'date_end': serializeParam(
          _dateEnd,
          ParamType.String,
        ),
        'discount': serializeParam(
          _discount,
          ParamType.int,
        ),
        'photo': serializeParam(
          _photo,
          ParamType.String,
        ),
        'description': serializeParam(
          _description,
          ParamType.String,
        ),
        'count_in_stock': serializeParam(
          _countInStock,
          ParamType.int,
        ),
        'highlighted': serializeParam(
          _highlighted,
          ParamType.bool,
        ),
        'unit': serializeParam(
          _unit,
          ParamType.String,
        ),
        'is_active': serializeParam(
          _isActive,
          ParamType.bool,
        ),
        'discount_price': serializeParam(
          _discountPrice,
          ParamType.double,
        ),
        'price_bel': serializeParam(
          _priceBel,
          ParamType.double,
        ),
        'weight': serializeParam(
          _weight,
          ParamType.double,
        ),
        'country': serializeParam(
          _country,
          ParamType.String,
        ),
        'images_list': serializeParam(
          _imagesList,
          ParamType.String,
          isList: true,
        ),
        'status': serializeParam(
          _status,
          ParamType.String,
        ),
        'about': serializeParam(
          _about,
          ParamType.String,
        ),
        'vegan': serializeParam(
          _vegan,
          ParamType.bool,
        ),
        'diameter': serializeParam(
          _diameter,
          ParamType.int,
        ),
        'ean': serializeParam(
          _ean,
          ParamType.int,
        ),
        'ingredients': serializeParam(
          _ingredients,
          ParamType.String,
        ),
        'carton': serializeParam(
          _carton,
          ParamType.int,
        ),
        'glass': serializeParam(
          _glass,
          ParamType.int,
        ),
        'aluminium': serializeParam(
          _aluminium,
          ParamType.int,
        ),
        'plastic': serializeParam(
          _plastic,
          ParamType.int,
        ),
        'color': serializeParam(
          _color,
          ParamType.String,
        ),
        'price_pair_bel': serializeParam(
          _pricePairBel,
          ParamType.int,
        ),
        'is_new': serializeParam(
          _isNew,
          ParamType.bool,
        ),
        'hit': serializeParam(
          _hit,
          ParamType.bool,
        ),
        'liquidation': serializeParam(
          _liquidation,
          ParamType.bool,
        ),
        'sale': serializeParam(
          _sale,
          ParamType.bool,
        ),
        'price_pro': serializeParam(
          _pricePro,
          ParamType.double,
        ),
        'price_rub': serializeParam(
          _priceRub,
          ParamType.int,
        ),
        'pro_price_bel': serializeParam(
          _proPriceBel,
          ParamType.double,
        ),
        'pro_price_rub': serializeParam(
          _proPriceRub,
          ParamType.int,
        ),
        'category_name': serializeParam(
          _categoryName,
          ParamType.String,
        ),
        'subcategory_name': serializeParam(
          _subcategoryName,
          ParamType.String,
        ),
      }.withoutNulls;

  static ProductsStruct fromSerializableMap(Map<String, dynamic> data) =>
      ProductsStruct(
        id: deserializeParam(
          data['id'],
          ParamType.int,
          false,
        ),
        createdAt: deserializeParam(
          data['created_at'],
          ParamType.String,
          false,
        ),
        name: deserializeParam(
          data['name'],
          ParamType.String,
          false,
        ),
        category: deserializeParam(
          data['category'],
          ParamType.int,
          false,
        ),
        subcategory: deserializeParam(
          data['subcategory'],
          ParamType.int,
          false,
        ),
        dateStart: deserializeParam(
          data['date_start'],
          ParamType.String,
          false,
        ),
        dateEnd: deserializeParam(
          data['date_end'],
          ParamType.String,
          false,
        ),
        discount: deserializeParam(
          data['discount'],
          ParamType.int,
          false,
        ),
        photo: deserializeParam(
          data['photo'],
          ParamType.String,
          false,
        ),
        description: deserializeParam(
          data['description'],
          ParamType.String,
          false,
        ),
        countInStock: deserializeParam(
          data['count_in_stock'],
          ParamType.int,
          false,
        ),
        highlighted: deserializeParam(
          data['highlighted'],
          ParamType.bool,
          false,
        ),
        unit: deserializeParam(
          data['unit'],
          ParamType.String,
          false,
        ),
        isActive: deserializeParam(
          data['is_active'],
          ParamType.bool,
          false,
        ),
        discountPrice: deserializeParam(
          data['discount_price'],
          ParamType.double,
          false,
        ),
        priceBel: deserializeParam(
          data['price_bel'],
          ParamType.double,
          false,
        ),
        weight: deserializeParam(
          data['weight'],
          ParamType.double,
          false,
        ),
        country: deserializeParam(
          data['country'],
          ParamType.String,
          false,
        ),
        imagesList: deserializeParam<String>(
          data['images_list'],
          ParamType.String,
          true,
        ),
        status: deserializeParam(
          data['status'],
          ParamType.String,
          false,
        ),
        about: deserializeParam(
          data['about'],
          ParamType.String,
          false,
        ),
        vegan: deserializeParam(
          data['vegan'],
          ParamType.bool,
          false,
        ),
        diameter: deserializeParam(
          data['diameter'],
          ParamType.int,
          false,
        ),
        ean: deserializeParam(
          data['ean'],
          ParamType.int,
          false,
        ),
        ingredients: deserializeParam(
          data['ingredients'],
          ParamType.String,
          false,
        ),
        carton: deserializeParam(
          data['carton'],
          ParamType.int,
          false,
        ),
        glass: deserializeParam(
          data['glass'],
          ParamType.int,
          false,
        ),
        aluminium: deserializeParam(
          data['aluminium'],
          ParamType.int,
          false,
        ),
        plastic: deserializeParam(
          data['plastic'],
          ParamType.int,
          false,
        ),
        color: deserializeParam(
          data['color'],
          ParamType.String,
          false,
        ),
        pricePairBel: deserializeParam(
          data['price_pair_bel'],
          ParamType.int,
          false,
        ),
        isNew: deserializeParam(
          data['is_new'],
          ParamType.bool,
          false,
        ),
        hit: deserializeParam(
          data['hit'],
          ParamType.bool,
          false,
        ),
        liquidation: deserializeParam(
          data['liquidation'],
          ParamType.bool,
          false,
        ),
        sale: deserializeParam(
          data['sale'],
          ParamType.bool,
          false,
        ),
        pricePro: deserializeParam(
          data['price_pro'],
          ParamType.double,
          false,
        ),
        priceRub: deserializeParam(
          data['price_rub'],
          ParamType.int,
          false,
        ),
        proPriceBel: deserializeParam(
          data['pro_price_bel'],
          ParamType.double,
          false,
        ),
        proPriceRub: deserializeParam(
          data['pro_price_rub'],
          ParamType.int,
          false,
        ),
        categoryName: deserializeParam(
          data['category_name'],
          ParamType.String,
          false,
        ),
        subcategoryName: deserializeParam(
          data['subcategory_name'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'ProductsStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    const listEquality = ListEquality();
    return other is ProductsStruct &&
        id == other.id &&
        createdAt == other.createdAt &&
        name == other.name &&
        category == other.category &&
        subcategory == other.subcategory &&
        dateStart == other.dateStart &&
        dateEnd == other.dateEnd &&
        discount == other.discount &&
        photo == other.photo &&
        description == other.description &&
        countInStock == other.countInStock &&
        highlighted == other.highlighted &&
        unit == other.unit &&
        isActive == other.isActive &&
        discountPrice == other.discountPrice &&
        priceBel == other.priceBel &&
        weight == other.weight &&
        country == other.country &&
        listEquality.equals(imagesList, other.imagesList) &&
        status == other.status &&
        about == other.about &&
        vegan == other.vegan &&
        diameter == other.diameter &&
        ean == other.ean &&
        ingredients == other.ingredients &&
        carton == other.carton &&
        glass == other.glass &&
        aluminium == other.aluminium &&
        plastic == other.plastic &&
        color == other.color &&
        pricePairBel == other.pricePairBel &&
        isNew == other.isNew &&
        hit == other.hit &&
        liquidation == other.liquidation &&
        sale == other.sale &&
        pricePro == other.pricePro &&
        priceRub == other.priceRub &&
        proPriceBel == other.proPriceBel &&
        proPriceRub == other.proPriceRub &&
        categoryName == other.categoryName &&
        subcategoryName == other.subcategoryName;
  }

  @override
  int get hashCode => const ListEquality().hash([
        id,
        createdAt,
        name,
        category,
        subcategory,
        dateStart,
        dateEnd,
        discount,
        photo,
        description,
        countInStock,
        highlighted,
        unit,
        isActive,
        discountPrice,
        priceBel,
        weight,
        country,
        const ListEquality().hash(imagesList),
        status,
        about,
        vegan,
        diameter,
        ean,
        ingredients,
        carton,
        glass,
        aluminium,
        plastic,
        color,
        pricePairBel,
        isNew,
        hit,
        liquidation,
        sale,
        pricePro,
        priceRub,
        proPriceBel,
        proPriceRub,
        categoryName,
        subcategoryName
      ]);
}

ProductsStruct createProductsStruct({
  int? id,
  String? createdAt,
  String? name,
  int? category,
  int? subcategory,
  String? dateStart,
  String? dateEnd,
  int? discount,
  String? photo,
  String? description,
  int? countInStock,
  bool? highlighted,
  String? unit,
  bool? isActive,
  double? discountPrice,
  double? priceBel,
  double? weight,
  String? country,
  String? status,
  String? about,
  bool? vegan,
  int? diameter,
  int? ean,
  String? ingredients,
  int? carton,
  int? glass,
  int? aluminium,
  int? plastic,
  String? color,
  int? pricePairBel,
  bool? isNew,
  bool? hit,
  bool? liquidation,
  bool? sale,
  double? pricePro,
  int? priceRub,
  double? proPriceBel,
  int? proPriceRub,
  String? categoryName,
  String? subcategoryName,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    ProductsStruct(
      id: id,
      createdAt: createdAt,
      name: name,
      category: category,
      subcategory: subcategory,
      dateStart: dateStart,
      dateEnd: dateEnd,
      discount: discount,
      photo: photo,
      description: description,
      countInStock: countInStock,
      highlighted: highlighted,
      unit: unit,
      isActive: isActive,
      discountPrice: discountPrice,
      priceBel: priceBel,
      weight: weight,
      country: country,
      status: status,
      about: about,
      vegan: vegan,
      diameter: diameter,
      ean: ean,
      ingredients: ingredients,
      carton: carton,
      glass: glass,
      aluminium: aluminium,
      plastic: plastic,
      color: color,
      pricePairBel: pricePairBel,
      isNew: isNew,
      hit: hit,
      liquidation: liquidation,
      sale: sale,
      pricePro: pricePro,
      priceRub: priceRub,
      proPriceBel: proPriceBel,
      proPriceRub: proPriceRub,
      categoryName: categoryName,
      subcategoryName: subcategoryName,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

ProductsStruct? updateProductsStruct(
  ProductsStruct? products, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    products
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addProductsStructData(
  Map<String, dynamic> firestoreData,
  ProductsStruct? products,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (products == null) {
    return;
  }
  if (products.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && products.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final productsData = getProductsFirestoreData(products, forFieldValue);
  final nestedData = productsData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = products.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getProductsFirestoreData(
  ProductsStruct? products, [
  bool forFieldValue = false,
]) {
  if (products == null) {
    return {};
  }
  final firestoreData = mapToFirestore(products.toMap());

  // Add any Firestore field values
  mapToFirestore(products.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getProductsListFirestoreData(
  List<ProductsStruct>? productss,
) =>
    productss?.map((e) => getProductsFirestoreData(e, true)).toList() ?? [];
