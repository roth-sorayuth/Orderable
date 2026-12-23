
import 'package:flutter/material.dart';
import '../../../models/order.dart';

class OrderTile extends StatelessWidget {
  const OrderTile({super.key, required this.order});

  final Order order;

  @override
  Widget build(BuildContext context) {
    return  Padding(
      padding: EdgeInsets.all(16),
      child: ListTile(
        title: Text('Order ${order.id}'),
        subtitle: Text('Table ${order.tableId}'),
        trailing: Text('\$${order.totalAmount.toStringAsFixed(2)}'),
        
      ),
    );
  }
}