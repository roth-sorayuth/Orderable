

import 'package:flutter/material.dart';
import 'package:orderly/models/restaurant_table.dart';

class TableTile extends StatelessWidget {
  const TableTile({super.key, required this.restaurantTable});

  final RestaurantTable restaurantTable;

  @override
  Widget build(BuildContext context) {
    return  GestureDetector(
        child: ListTile(
            title: Text("Table ${restaurantTable.id}",),
            subtitle: Text("${restaurantTable.capacity} seats"),
            trailing:Text(restaurantTable.status.name),
        ),
    );
  }
}