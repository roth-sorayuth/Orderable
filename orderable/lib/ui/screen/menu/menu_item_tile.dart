import 'package:flutter/material.dart';
import 'package:orderly/models/menu_item.dart';
import 'package:flutter/cupertino.dart';

class MenuItemTile extends StatelessWidget {
  const MenuItemTile({
    super.key,
    required this.menuItem,
    required this.onEdit,
    required this.onRemove,
    required this.onAvailableChaned
  });

  final MenuItem menuItem;
  final VoidCallback onEdit;
  final VoidCallback onRemove;
  final ValueChanged<bool> onAvailableChaned;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(20),
      child: ListTile(
        shape: RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(12),
    side: const BorderSide(color: Color(0xFF2A2A2A), width: 0.5),
  ),
        title: Text(menuItem.name),
        subtitle: Text(
          "${menuItem.category.label} - \$${menuItem.price}",
        ),

        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            CupertinoSwitch(
              value: menuItem.isAvailable,
              activeTrackColor: Colors.green,
              onChanged: onAvailableChaned,
            ),
            SizedBox(width: 8,),
            OutlinedButton(
              onPressed: onEdit,
              style: OutlinedButton.styleFrom(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
              child: const Text("Edit"),
            ),

            IconButton(
              onPressed: onRemove,
              icon: const Icon(Icons.close, color: Colors.red),
            ),
            
          ],
        ),
      ),
    );
  }
}