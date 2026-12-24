import 'package:orderly/models/order_item.dart';
import 'package:orderly/utils/money.dart';

import 'package:uuid/uuid.dart';
 
const uuid = Uuid();

enum OrderStatus { open, paid, cancelled }

class Order {
  final String id;
  final String tableId;
  List<OrderItem> items = [];
  OrderStatus status;
  String? paymentId;
  final DateTime createdAt;
  DateTime? closedAt;

  Order({
    required this.tableId,
    this.status = OrderStatus.open,
    this.paymentId,
    DateTime? createdAt,
    this.closedAt,
  }) : createdAt = createdAt ?? DateTime.now(), id = uuid.v4() ;

  double get totalAmount {
    double total = 0.0;
    for (OrderItem item in items) {
      total += item.totalPrice;
    }
    return roundMoney(total);
  }
}
