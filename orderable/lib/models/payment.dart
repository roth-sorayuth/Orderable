

import 'package:uuid/uuid.dart';

const _uuid = Uuid();


class Payment {
  final String id;
  final String orderId;
  final double totalAmount;
  final double amountPaid;
  final double change;
  final DateTime paidAt;

  Payment({
    String ?id,
    required this.orderId,
    required this.totalAmount,
    required this.amountPaid,
    required this.change,
    DateTime? paidAt,
  }) : paidAt = paidAt ?? DateTime.now(), id = id ?? _uuid.v4();
}
