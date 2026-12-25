import 'package:flutter/material.dart';
import 'menu_item_form.dart';
import 'menu_item_tile.dart';
import 'package:orderly/models/menu_item.dart';
import 'package:orderly/services/menu_service.dart';

class MenuScreen extends StatefulWidget {
  const MenuScreen({super.key, required this.menuService});

  final MenuService menuService;

  @override
  State<MenuScreen> createState() => _MenuScreenState();
}

class _MenuScreenState extends State<MenuScreen> {

  // CREATE
  Future<void> onCreated() async {
    final newMenu = await showModalBottomSheet<MenuItem>(
      context: context,
      isScrollControlled: true,
      builder: (context) {
        return const MenuItemForm();
      },
    );

    if (newMenu == null) return;

    setState(() {
      widget.menuService.addMenuItem(
        id: newMenu.id,
        name: newMenu.name,
        price: newMenu.price,
        category: newMenu.category,
        isAvailable: newMenu.isAvailable,
      );
    });
  }

  // EDIT
  Future<void> onEditMenu(MenuItem menuItem) async {
    final updateMenu = await showModalBottomSheet<MenuItem>(
      context: context,
      isScrollControlled: true,
      builder: (context) {
        return MenuItemForm(menuItem: menuItem);
      },
    );

    if (updateMenu == null) return;

    setState(() {
      widget.menuService.updateMenuItem(
        id: menuItem.id,
        name: updateMenu.name,
        price: updateMenu.price,
        category: updateMenu.category,
        isAvailable: updateMenu.isAvailable,
      );
    });
  }

  // DELETE
  void onRemoveMenu(MenuItem menuItem) {
    setState(() {
      widget.menuService.removeMenuItem(id: menuItem.id);
    });
  }

  // DISPLAY MENU
  Widget get content {
    Widget content = const Center(
      child: Text("No Menu yet"),
    );

    List<MenuItem> allMenu = widget.menuService.menuItems;

    if (allMenu.isNotEmpty) {
      content = ListView.builder(
        itemCount: allMenu.length,
        itemBuilder: (context, index) {
          MenuItem menuItem = allMenu[index];

          return Dismissible(
          key: ValueKey(menuItem.id),

          direction: DismissDirection.endToStart,

          background: Container(
            color: Colors.red,
            alignment: Alignment.centerRight,
            padding: const EdgeInsets.only(right: 20),
            child: const Icon(
              Icons.delete,
              color: Colors.white,
            ),
          ),

          onDismissed: (direction) {
            onRemoveMenu(menuItem);
          },

          child: MenuItemTile(
            menuItem: menuItem,
            onAvailableChaned: (value) {
              setState(() {
                menuItem.isAvailable = value;
              });
            },
            onEdit: () {
              onEditMenu(menuItem);
            },
            onRemove: () {
              onRemoveMenu(menuItem);
            },
          ),
        );
                },
      );
    }

    return content;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      
      appBar: AppBar(
        
        title: const Text("Menu"),
        actions: [
          
          ElevatedButton(
            onPressed: onCreated,

            child: Text("Add"),
          ),
        ],
      ),
      body: content,
    );
  }
}