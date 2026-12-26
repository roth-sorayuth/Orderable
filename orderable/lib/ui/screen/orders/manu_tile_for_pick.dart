import 'package:flutter/material.dart';

import '../../../models/menu_item.dart';

class ManuTileForPick extends StatelessWidget {
  const ManuTileForPick({
    super.key,
    required this.menuItem,
    required this.quantity,
    required this.onDecrease,
    required this.onIncrease,
    required this.onAdd,
    this.existingQuantity = 0
  });
  final int existingQuantity;
  final MenuItem menuItem;
  final int quantity;
  final VoidCallback onDecrease;
  final VoidCallback onIncrease;
  final VoidCallback onAdd;

  @override
  Widget build(BuildContext context) {
    final bool available = menuItem.isAvailable;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: const Color.fromARGB(255, 88, 87, 87)),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  menuItem.name,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: available
                        ? const Color(0xFF111827)
                        : const Color(0xFF9CA3AF),
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  '\$${menuItem.price.toStringAsFixed(2)}',
                  style: TextStyle(
                    fontSize: 13,
                    color: available
                        ? const Color(0xFF6B7280)
                        : const Color(0xFF9CA3AF),
                  ),
                ),
              if(existingQuantity > 0)
               Text('X${existingQuantity.toStringAsFixed(0)}'),
              ],
            ),
          ),

          if (available) ...[
            Container(
              decoration: BoxDecoration(
                border: Border.all(color: const Color.fromARGB(255, 33, 33, 34)),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    onPressed: onDecrease,
                     constraints: const BoxConstraints(
                      minWidth: 30,
                      minHeight: 32,
                    ),
                      icon:  Icon(Icons.remove, size: 16),
                      padding: EdgeInsets.zero,
                    
                  ),
                  SizedBox(
                    width: 24,
                    child: Text(
                      '$quantity',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 14,
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: onIncrease,
                    icon: const Icon(Icons.add, size: 16),
                    constraints: const BoxConstraints(
                      minWidth: 30,
                      minHeight: 32,
                    ),
                    padding: EdgeInsets.zero,
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            ElevatedButton(
              onPressed: onAdd,
              style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
              child: const Text(
                'Add',
                style: TextStyle(fontSize: 13, color: Colors.white),
              ),
            ),
          ] else
            Container(
              padding: EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 188, 187, 187),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Text(
                'Unavailable',
                style: TextStyle(fontSize: 12, color: Colors.white),
              ),
            ),
        ],
      ),
    );
  }
}
