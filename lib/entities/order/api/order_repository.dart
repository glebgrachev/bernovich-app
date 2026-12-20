import '/backend/supabase/supabase.dart';
import '/shared/index.dart';

import '../model/delivery_rule_entity.dart';

/// Repository for order delivery rules backed by Supabase and [AppQueryCache].
class OrderRepository {
  OrderRepository({AppQueryCache? cache})
      : _cache = cache ?? AppQueryCache.instance;

  final AppQueryCache _cache;

  /// Fetches active delivery rules for [countryIso] (cached for 10 minutes).
  Future<List<DeliveryRuleEntity>> fetchDeliveryRules(
    String countryIso,
  ) async {
    final rows = await _cache.getOrFetch<List<DeliveryRulesRow>>(
      'delivery_rules_$countryIso',
      () => DeliveryRulesTable().queryRows(
        queryFn: (q) => q
            .eq('is_active', true)
            .eq('country_iso', countryIso),
      ),
      ttl: const Duration(minutes: 10),
    );
    return rows.map(_mapRule).toList(growable: false);
  }

  DeliveryRuleEntity _mapRule(DeliveryRulesRow row) {
    return DeliveryRuleEntity(
      id: row.id,
      deliveryType: row.deliveryType,
      countryIso: row.countryIso ?? '',
      currencyCode: row.currencyCode,
      basePriceRegular: row.basePriceRegular,
      freeShippingRegular: row.freeShippingRegular,
      basePricePro: row.basePricePro,
      freeShippingPro: row.freeShippingPro,
      forMinsk: row.forMinsk ?? false,
      isDefault: row.isDefault,
    );
  }
}
