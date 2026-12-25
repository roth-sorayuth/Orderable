import 'package:flutter/material.dart';
import 'package:orderly/models/menu_item.dart';
import 'package:orderly/models/order.dart';
import 'package:orderly/models/order_item.dart';
import 'package:orderly/models/restaurant_table.dart';
import 'package:orderly/utils/money.dart';

import 'menu_picker_screen.dart';

class OrderForm extends StatefulWidget {
  const OrderForm({
    super.key,
    required this.availableTables,
    required this.menuItems,
  });

  final List<RestaurantTable> availableTables;
  final List<MenuItem> menuItems;

  @override
  State<OrderForm> createState() => _OrderFormState();
}

class _OrderFormState extends State<OrderForm> {
  String? selectedTableId;
  List<OrderItem> items = [];

  double get totalAmount {
    double total = 0.0;
    for (OrderItem item in items) {
      total += item.totalPrice;
    }
    return roundMoney(total);
  }
  

    bool get isFormValid {
    return selectedTableId != null && items.isNotEmpty;
  }

  void onAddItem() async {
    List<OrderItem>? pickedItem = await Navigator.push<List<OrderItem>>(
      context,
      MaterialPageRoute(
        builder: (context) => MenuPickerScreen(menuItems: widget.menuItems),
      ),
    );

    if (pickedItem != null) {
      setState(() {
        for (OrderItem newItem in pickedItem) {
          bool found = false;
          for (OrderItem existing in items) {
            if (existing.menuItemId == newItem.menuItemId &&
                existing.nameSnapshot == newItem.nameSnapshot &&
                roundMoney(existing.priceSnapshot) ==
                    roundMoney(newItem.priceSnapshot)) {
              existing.quantity += newItem.quantity;
              found = true;
              break;
            }
          }
          if (!found) {
            items.add(newItem);
          }
        }
      });
    }
  }

  void updateQuantity(OrderItem item, int newQuantity) {
    setState(() {
      if (newQuantity <= 0) {
        items.remove(item);
      } else {
        item.quantity = newQuantity;
      }
    });
  }

  void onCreate() {
    if (!isFormValid) {
      return;
    }
    Order newOrder = Order(tableId: selectedTableId!);
    newOrder.items.addAll(items);
    Navigator.pop(context, newOrder);
  }

  void onCancel() {
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 250, 249, 249),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,

            children: [
              Row(
                children: [
                  
                  IconButton(
                    onPressed: onCancel,
                    icon: const Icon(Icons.chevron_left, size: 28),
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                  ),
                  const SizedBox(width: 8),
                  const Text(
                    'New order',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF111827),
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
                      const Text(
                        'Table',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: const Color(0xFF2A2A2A)),
                        ),
                        child: DropdownButtonHideUnderline(
                          child: DropdownButton<String>(
                            padding: EdgeInsets.only(left: 12, right: 12),
                            isExpanded: true,
                            hint: const Text('Select table'),
                            value: selectedTableId,
                            items: [
                              for (RestaurantTable table
                                  in widget.availableTables)
                                DropdownMenuItem<String>(
                                  value: table.id,
                                  child: Text('Table ${table.id}'),
                                ),
                            ],
                            onChanged: (String? newTableId) {
                              if (newTableId == null) return;
                              setState(() {
                                selectedTableId = newTableId;
                              });
                            },
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),

                      const Text(
                        'Items',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      if (items.isEmpty)
                        const Text(
                          'No items yet. Tap “Add item” to start.',
                          style: TextStyle(
                            fontSize: 14,
                            color: Color(0xFF6B7280),
                          ),
                        )
                      else
                        for (OrderItem item in items)
                          Container(
                            margin: const EdgeInsets.only(bottom: 10),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 10,
                            ),
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: const Color.fromARGB(255, 22, 23, 23),
                              ),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        item.nameSnapshot,
                                        style: const TextStyle(
                                          fontSize: 15,
                                          fontWeight: FontWeight.w600,
                                          color: Color(0xFF111827),
                                        ),
                                      ),
                                      const SizedBox(height: 2),
                                      Text(
                                        '\$${item.priceSnapshot.toStringAsFixed(2)}',
                                        style: const TextStyle(
                                          fontSize: 13,
                                          color: Color(0xFF6B7280),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                IconButton(
                                  onPressed: () =>
                                      updateQuantity(item, item.quantity - 1),
                                  icon: const Icon(Icons.remove, size: 18),
                                ),
                                Text(
                                  '${item.quantity}',
                                  style: const TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                IconButton(
                                  onPressed: () =>
                                      updateQuantity(item, item.quantity + 1),
                                  icon: const Icon(Icons.add, size: 18),
                                ),
                              ],
                            ),
                          ),
                      const SizedBox(height: 20),

                      ElevatedButton(
                        onPressed: onAddItem,
                        style: ElevatedButton.styleFrom(
                          side: const BorderSide(
                            color: Color(0xFF2A2A2A),
                            width: 1,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),

                        child: Text('Add Item'),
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
                            '\$${totalAmount.toStringAsFixed(2)}',
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF111827),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),

              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  ElevatedButton(
                    onPressed: onCancel,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromARGB(255, 193, 194, 195),
                    ),
                    child: Text("Cancel", style: TextStyle(color: Colors.white)),
                  ),
                  SizedBox(width: 10),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                    ),

                    onPressed: isFormValid ? onCreate : null,
                    child: Text("Save", style: TextStyle(color: Colors.white)),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
