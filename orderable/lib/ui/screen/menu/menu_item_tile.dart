

import 'package:flutter/material.dart';
import '../../../models/menu_item.dart';

class MenuItemTile extends StatelessWidget {
  const MenuItemTile({super.key, required this.menuItem});
  final MenuItem menuItem;

  @override
  Widget build(BuildContext context) {
    return  GestureDetector(
        child: ListTile(
            title: Text("Item ${menuItem.id}",),
            subtitle: Text("${menuItem.price} "),
            trailing:Text(
                menuItem.isAvailable ? "Available" : "Unavailable",
              ),
        ),
    );
  }
}
