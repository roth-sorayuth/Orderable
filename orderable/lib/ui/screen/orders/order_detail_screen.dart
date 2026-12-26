import 'package:flutter/material.dart';
import 'package:orderly/models/order.dart';
import 'package:orderly/models/order_item.dart';
import 'package:orderly/services/order_service.dart';
import 'package:orderly/ui/screen/orders/payment_screen.dart';

import 'menu_picker_screen.dart';

class OrderDetailScreen extends StatefulWidget {
  const OrderDetailScreen({
    super.key,
    required this.orderService,
    required this.order,
    required this.index,
  });

  final OrderService orderService;
  final Order order;
  final int index;

  @override
  State<OrderDetailScreen> createState() => _OrderDetailScreenState();
}

class _OrderDetailScreenState extends State<OrderDetailScreen> {
  bool get isOpen => widget.order.status == OrderStatus.open;

  void onAddItem() async {
    List<OrderItem>? picked = await Navigator.push<List<OrderItem>>(
      context,
      MaterialPageRoute(
        builder: (context) => MenuPickerScreen(
          menuItems: widget.orderService.menuService.menuItems,
          existingItems: widget.order.items,
        ),
      ),
    );

    if (picked != null) {
      setState(() {
        for (OrderItem item in picked) {
          widget.orderService.addItemToOrder(
            orderId: widget.order.id,
            menuItemId: item.menuItemId,
            quantity: item.quantity,
          );
        }
      });
    }
  }

  void updateQuantity(OrderItem item, int newQuantity) {
    setState(() {
      widget.orderService.updateItemQuantity(
        orderId: widget.order.id,
        orderItemId: item.id,
        quantity: newQuantity,
      );
    });
  }

  void onPay() async {
    double? amountPaid = await Navigator.push<double>(
      context,
      MaterialPageRoute(
        builder: (context) =>
            PaymentScreen(totalAmount: widget.order.totalAmount),
      ),
    );

    if (amountPaid != null) {
      widget.orderService.payOrder(
        orderId: widget.order.id,
        amountPaid: amountPaid,
      );
      if (!mounted) return;
      Navigator.pop(context);
    }
  }

  void onSave() {
    Navigator.pop(context);
  }

  void onCancelOrder() {
    widget.orderService.cancelOrder(orderId: widget.order.id);
    Navigator.pop(context);
  }

  void onBack() {
    Navigator.pop(context);
  }

  List<Widget> openOrderAction(Order order) {
    return [
      const SizedBox(height: 16),
      ElevatedButton(
        onPressed: order.items.isNotEmpty ? onPay : null,
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color.fromARGB(255, 50, 12, 243),

          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        child: const Text(
          'Pay this order',
          style: TextStyle(fontSize: 15, color: Colors.white),
        ),
      ),
      const SizedBox(height: 10),
      ElevatedButton(
        onPressed: onCancelOrder,
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color.fromARGB(255, 60, 59, 62),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        child: const Text(
          'Cancel this order',
          style: TextStyle(fontSize: 15, color: Colors.white),
        ),
      ),
      const SizedBox(height: 10),
      Row(
        children: [
          Expanded(
            child: ElevatedButton(
              onPressed: onSave,

              child: const Text(
                'Save',
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600,),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: ElevatedButton(
              onPressed: onBack,
             
              child: const Text(
                'Cancel',
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
              ),
            ),
          ),
        ],
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    Order order = widget.order;

    return Scaffold(
      backgroundColor: Colors.white,
      body:  Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  IconButton(
                    onPressed: onBack,
                    icon: const Icon(Icons.chevron_left, size: 28),
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Order #${widget.index + 1}',
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF111827),
                      ),
                    ),
                  ),
                  Text(
                    order.status.name,
                    style: const TextStyle(
                      fontSize: 24,
                      color: Color.fromARGB(255, 6, 89, 255),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        'Table ${order.tableId}',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Color.fromARGB(255, 46, 47, 48),
                        ),
                      ),

                      const SizedBox(height: 20),

                      const Text(
                        'Items',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF111827),
                        ),
                      ),
                      const SizedBox(height: 8),
                      if (order.items.isEmpty)
                        const Text(
                          'No items in this order.',
                          style: TextStyle(
                            fontSize: 14,
                            color: Color(0xFF6B7280),
                          ),
                        )
                      else
                        for (OrderItem item in order.items)
                          Container(
                            margin: const EdgeInsets.only(bottom: 10),
                            
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: const Color(0xFFD1D5DB),
                              ),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Row(
                              children: [
                                Expanded(
                                  child: ListTile(
                                    title: Text(item.nameSnapshot),
                                    subtitle: Text(
                                      '\$${item.priceSnapshot.toStringAsFixed(2)}',
                                    ),
                                    trailing: Text(
                                      'X${item.quantity}',
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 14,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                      const SizedBox(height: 12),

                      if (isOpen)
                        ElevatedButton(
                          onPressed: onAddItem,
                          style: ElevatedButton.styleFrom(
                            foregroundColor: const Color(0xFF111827),
                            side: const BorderSide(color: Color(0xFF9CA3AF)),
                            minimumSize: const Size(double.infinity, 48),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          child: const Text(
                            '+ Add item',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      const SizedBox(height: 20),

                     
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Total',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF111827),
                            ),
                          ),
                          Text(
                            '\$${order.totalAmount.toStringAsFixed(2)}',
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Colors.red,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              if (isOpen) ...openOrderAction(order),
            ],
          ),
        ),
      
    );
  }
}
