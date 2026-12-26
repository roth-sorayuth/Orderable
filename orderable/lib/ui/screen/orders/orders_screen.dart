
import 'package:flutter/material.dart';
import 'package:orderly/ui/screen/orders/order_detail_screen.dart';
import 'package:orderly/ui/screen/orders/order_form.dart';
import 'package:orderly/ui/screen/orders/order_tile.dart';
import '../../../services/order_service.dart';
import '../../../models/order.dart';

class OrderScreen extends StatefulWidget {
  const OrderScreen({super.key, required this.orderService});

  final OrderService orderService;



  @override
  State<OrderScreen> createState() => _OrderScreenState();
}

class _OrderScreenState extends State<OrderScreen> {

void onAddOrder(BuildContext context) async {
  Order? newOrder = await Navigator.push<Order>(
    context,
    MaterialPageRoute(
      builder: (builder) => OrderForm(
        availableTables: widget.orderService.tableService.getAvailableTables(),
        menuItems: widget.orderService.menuService.menuItems,
      ),
    ),
  );

  
     if (newOrder != null) {
      widget.orderService.createOrder(
        tableId: newOrder.tableId,
        items: newOrder.items,
      );
      setState(() {});
    }
  
}




  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        
        title: const Text('Orders'),
        actions: [
          

          ElevatedButton(
                        style: ElevatedButton.styleFrom(
                                padding: const EdgeInsets.all(12),
                                backgroundColor: Colors.blue
                                
                            ),
            onPressed: () => onAddOrder(context), 
                        child: Text('Add order',style: TextStyle(color: Colors.white),),
                        
                        ),

        ],
      ),
      body: ListView.builder(
        itemCount: widget.orderService.orders.length,
        itemBuilder: (context, index) {
          final order = widget.orderService.orders[index];
          return OrderTile(order: order,index: index, onTap:  () async {
      await Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => OrderDetailScreen(
            orderService: widget.orderService,
            order: order,
            index: index,
          ),
        ),
      );
      setState(() {});
    },);
        },
      ),
    );
  }
}