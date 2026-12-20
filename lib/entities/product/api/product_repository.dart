import '/backend/supabase/supabase.dart';
import '/shared/index.dart';

import '../model/product_entity.dart';

/// Read-only product catalog repository backed by Supabase and [AppQueryCache].
class ProductRepository {
  ProductRepository({AppQueryCache? cache})
      : _cache = cache ?? AppQueryCache.instance;

  final AppQueryCache _cache;

  /// Fetches active products for [subcategoryId] with short-lived caching.
  Future<List<ProductEntity>> fetchBySubcategory(int subcategoryId) async {
    final rows = await _cache.getOrFetch<List<ProductsWithDetailsRow>>(
      'products_sub_$subcategoryId',
      () => ProductsWithDetailsTable().queryRows(
        queryFn: (q) => q
            .eq('subcategory', subcategoryId)
            .eq('is_active', true),
      ),
      ttl: const Duration(minutes: 2),
    );
    return rows.map(_mapRow).toList(growable: false);
  }

  /// Fetches current BYN->RUB currency rate (cached for 10 minutes).
  Future<double> fetchRubRate() async {
    final rows = await _cache.getOrFetch<List<CurrencyRatesRow>>(
      'currency_rates',
      () => CurrencyRatesTable().querySingleRow(queryFn: (q) => q),
      ttl: const Duration(minutes: 10),
    );
    return rows.firstOrNull?.rate ?? 1.0;
  }

  ProductEntity _mapRow(ProductsWithDetailsRow row) {
    return ProductEntity(
      id: row.id ?? 0,
      name: row.name ?? '',
      shortName: row.shortName ?? '',
      color: row.color ?? '',
      photoUrl: row.photo ?? '',
      priceByn: row.priceBel ?? 0.0,
      discountPriceByn: row.discountPrice ?? row.priceBel ?? 0.0,
      discountPercent: row.discount ?? 0,
      countInStock: row.countInStock ?? 0,
      isActive: row.isActive ?? true,
    );
  }
}
