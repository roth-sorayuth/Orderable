

import 'package:flutter/material.dart';
import 'package:orderly/models/restaurant_table.dart';

class MyWidget extends StatelessWidget {
  const new({super.key, required this.restaurantTable});

  final RestaurantTable restaurantTable;

  @override
  Widget build(BuildContext context) {
    return  GestureDetector(
        child: ListTile(
            leading: Container(width: 20,height: 20,color: Colors.amber),
            title: Text("Table ${restaurantTable.id}" ),
        ),
    );
  }
}