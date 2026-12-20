/// Formats prices and currency suffixes consistently across RU and BY regions.
class PriceFormatter {
  const PriceFormatter._();

  /// Returns the currency symbol/code for [countryIso].
  static String currencyLabel(String? countryIso) {
    return countryIso == 'RU' ? '₽' : 'BYN';
  }

  /// Converts a BYN [amount] to integer RUB using [rate], or rounds when 1.
  static int toRub(double amount, double? rate) {
    final safeRate = (rate != null && rate > 0) ? rate : 1.0;
    return (amount * safeRate).round();
  }

  /// Formats [amount] for the user's [countryIso] using optional [rubRate].
  static String format(
    double? amount, {
    required String? countryIso,
    double? rubRate,
  }) {
    final value = amount ?? 0.0;
    if (countryIso == 'RU') {
      return '${toRub(value, rubRate)} ₽';
    }
    final text = value == value.roundToDouble()
        ? value.toStringAsFixed(0)
        : value.toStringAsFixed(2);
    return '$text BYN';
  }
}
