
import 'package:flutter/material.dart';
import '../../../services/order_service.dart';

class OrderScreen extends StatefulWidget {
  const OrderScreen({super.key, required this.orderService});

  final OrderService orderService;



  @override
  State<OrderScreen> createState() => _OrderScreenState();
}

class _OrderScreenState extends State<OrderScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Orders'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () {
              setState(() {});
            },
          ),
        ],
      ),
      body: const Text('Orders content'),
    );
  }
}