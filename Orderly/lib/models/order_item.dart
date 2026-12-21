import 'package:orderly/utils/money.dart';

class OrderItem {
  final String id;
  final String menuItemId;
  final String nameSnapshot;
  final double priceSnapshot;
  int quantity;

  OrderItem({
    required this.id,
    required this.menuItemId,
    required this.nameSnapshot,
    required this.priceSnapshot,
    this.quantity = 1,
  });

  double get totalPrice => roundMoney(priceSnapshot * quantity);
}
