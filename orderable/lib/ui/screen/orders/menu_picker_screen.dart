import 'package:flutter/material.dart';
import 'package:orderly/models/menu_item.dart';
import 'package:orderly/models/order_item.dart';
import 'package:orderly/ui/screen/orders/manu_tile_for_pick.dart';
import 'package:orderly/utils/money.dart';
import 'package:uuid/uuid.dart';

class MenuPickerScreen extends StatefulWidget {
  const MenuPickerScreen({super.key, required this.menuItems});

  final List<MenuItem> menuItems;

  @override
  State<MenuPickerScreen> createState() => _MenuPickerScreenState();
}

class _MenuPickerScreenState extends State<MenuPickerScreen> {
  final Uuid _uuid = Uuid();
  final Map<String, int> quantities = {};
  final List<OrderItem> pickedItems = [];

  int getQuantity(String menuItemId) {
    return quantities[menuItemId] ?? 1;
  }

  void increaseQuantity(String menuItemId) {
    setState(() {
      quantities[menuItemId] = getQuantity(menuItemId) + 1;
    });
  }

  void decreaseQuantity(String menuItemId) {
    int current = getQuantity(menuItemId);
    if (current > 1) {
      setState(() {
        quantities[menuItemId] = current - 1;
      });
    }
  }

  void onAddItem(MenuItem menuItem) {
    int qty = getQuantity(menuItem.id);
    if (qty <= 0) return;

    setState(() {
      

     
        pickedItems.add(
          OrderItem(
            id: _uuid.v4(),
            menuItemId: menuItem.id,
            nameSnapshot: menuItem.name,
            priceSnapshot: menuItem.price,
            quantity: qty,
          ),
        );
      

      quantities[menuItem.id] = 1;
    });

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text('Added ${qty}x ${menuItem.name}'),
          duration: const Duration(seconds: 1),
        ),
      );
  }

  void onSave() {
    Navigator.pop(context, pickedItems);
  }

  void onCancel() {
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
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
                    'Add item',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF111827),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              Expanded(
                child: widget.menuItems.isEmpty
                    ? const Center(
                        child: Text(
                          'No menu items yet.',
                          style: TextStyle(
                            fontSize: 14,
                            color: Color(0xFF6B7280),
                          ),
                        ),
                      )
                    : ListView.builder(
                        itemCount: widget.menuItems.length,
                        itemBuilder: (context, index) {
                          MenuItem menuItem = widget.menuItems[index];

                          return ManuTileForPick(
                            menuItem: menuItem,
                            quantity: getQuantity(menuItem.id),
                            onDecrease: () => decreaseQuantity(menuItem.id),
                            onIncrease: () => increaseQuantity(menuItem.id),
                            onAdd: () => onAddItem(menuItem),
                          );
                        },
                      ),
              ),
              const SizedBox(height: 16),

              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: pickedItems.isNotEmpty ? onSave : null,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF5B3DF5),
                        minimumSize: const Size(0, 50),
                       
                        
                      ),
                      child: const Text(
                        'Save',
                        style: TextStyle(
                          fontSize: 15,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: OutlinedButton(
                      onPressed: onCancel,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color.fromARGB(255, 255, 255, 255),
                        minimumSize: const Size(0, 50),
                      ),
                      child: const Text(
                        'Cancel',
                        style: TextStyle(
                          fontSize: 15,
                          color: Color.fromARGB(255, 121, 120, 120)
                          
                        ),
                      ),
                    ),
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
