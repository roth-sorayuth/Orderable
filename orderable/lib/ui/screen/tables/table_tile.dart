

import 'package:flutter/material.dart';
import 'package:orderly/models/restaurant_table.dart';

class TableTile extends StatelessWidget {
  const TableTile({super.key, required this.restaurantTable, required this.onEdit, required this.onRemove,});

  final RestaurantTable restaurantTable;
  final VoidCallback onEdit;
  final VoidCallback onRemove;


  Widget get statusBadge {
  final isAvailable = restaurantTable.status == TableStatus.available;

  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
    decoration: BoxDecoration(
      color: isAvailable ? const Color(0xFF169C52) : const Color(0xFFDC3232),
      borderRadius: BorderRadius.circular(20),
    ),
    child: Text(
      isAvailable ? 'Available' : 'Occupied',
      style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
    ),
  );
}
  

  @override
  Widget build(BuildContext context) {
    return  Padding(
      padding: EdgeInsets.all(12),
        child: ListTile(
          shape: RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(12),
    side: const BorderSide(color: Color(0xFF2A2A2A), width: 0.5),
  ),
            title: Text("Table ${restaurantTable.id}",),
            subtitle: Text("${restaurantTable.capacity} seats"),
            trailing:Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                statusBadge,
                SizedBox(width: 8),
                OutlinedButton(
                  onPressed: onEdit,
                style: OutlinedButton.styleFrom(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
                 child: Text("Edit")),

                 IconButton(onPressed: onRemove, icon: Icon(Icons.close, color: Colors.red,))
              ],
            ),
        ),
    );
  }
}