import 'package:equatable/equatable.dart';

/// Immutable domain model for a promotional discount code.
class PromocodeEntity extends Equatable {
  const PromocodeEntity({
    required this.id,
    required this.code,
    required this.discountPercent,
    this.name = '',
    this.isActive = true,
    this.dateStart,
    this.dateEnd,
    this.categoryId,
    this.usedBy = const [],
  });

  final int id;
  final String code;
  final int discountPercent;
  final String name;
  final bool isActive;
  final DateTime? dateStart;
  final DateTime? dateEnd;
  final int? categoryId;
  final List<String> usedBy;

  /// Checks whether this promocode is valid at [now] for [userId].
  bool isValidForUser(String userId, {DateTime? now}) {
    if (!isActive || discountPercent <= 0) return false;
    final current = now ?? DateTime.now();
    if (dateStart != null && current.isBefore(dateStart!)) return false;
    if (dateEnd != null && current.isAfter(dateEnd!)) return false;
    if (userId.isNotEmpty && usedBy.contains(userId)) return false;
    return true;
  }

  @override
  List<Object?> get props => [
        id,
        code,
        discountPercent,
        name,
        isActive,
        dateStart,
        dateEnd,
        categoryId,
        usedBy,
      ];
}
