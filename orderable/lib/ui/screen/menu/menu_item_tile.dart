

import 'package:flutter/material.dart';
import '../../../models/menu_item.dart';

class MenuItemTile extends StatelessWidget {
  const MenuItemTile({super.key, required this.menuItem});
  final MenuItem menuItem;

  @override
  Widget build(BuildContext context) {
    return  Padding(
      padding: EdgeInsets.all(12),
      
        child: ListTile(
          shape: RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(12),
    side: const BorderSide(color: Color(0xFF2A2A2A), width: 0.5),
  ),
            title: Text("Item ${menuItem.id}",),
            subtitle: Text("${menuItem.price} "),
            trailing:Text(
                menuItem.isAvailable ? "Available" : "Unavailable",
              ),
        ),
    );
  }
}
