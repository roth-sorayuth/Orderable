

import 'package:flutter/material.dart';
import 'package:orderly/models/restaurant_table.dart';

class TableTile extends StatelessWidget {
  const TableTile({super.key, required this.restaurantTable,});

  final RestaurantTable restaurantTable;
  // final VoidCallback onEdit;
  // final VoidCallback onRemove;
  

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
            trailing:Text(restaurantTable.status.name),
        ),
    );
  }
}