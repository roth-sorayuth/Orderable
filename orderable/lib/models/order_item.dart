import 'package:orderly/utils/money.dart';


import 'package:uuid/uuid.dart';

const _uuid = Uuid();

class OrderItem {
  final String id;
  final String menuItemId;
  final String nameSnapshot;
  final double priceSnapshot;
  int quantity;

  OrderItem({
    String ? id,
    required this.menuItemId,
    required this.nameSnapshot,
    required this.priceSnapshot,
    this.quantity = 1,
  }): id = id ?? _uuid.v4();

  double get totalPrice => roundMoney(priceSnapshot * quantity);
}
