
import 'package:flutter/material.dart';
import '../../../models/order.dart';

class OrderTile extends StatelessWidget {
  const OrderTile({super.key, required this.order, required this.index});

  final Order order;
  final int index;

  @override
  Widget build(BuildContext context) {
    return  Padding(
      
      padding: EdgeInsets.all(16),
      
      child: ListTile(
    
        title: Text('Order #${index+1}'),
        subtitle: Text('Table ${order.tableId}'),
        trailing: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('\$${order.totalAmount.toStringAsFixed(2)}'),
            Text(order.status.name),
          ],
        )
        
      ),
    );
  }
}