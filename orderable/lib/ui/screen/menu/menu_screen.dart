
import 'package:flutter/material.dart';
import'menu_item_form.dart';
import'menu_item_tile.dart';
import 'package:orderly/models/menu_item.dart';
import 'package:orderly/services/menu_service.dart';

class MenuScreen extends StatefulWidget {
  const MenuScreen({super.key, required this.menuService});
  final MenuService menuService;

  @override
  State<MenuScreen> createState() => _MenuScreenState();
}

class _MenuScreenState extends State<MenuScreen> {


  Future<void> onCreated() async {
  final newMenu = await showModalBottomSheet<MenuItem>(
    context: context,
    isScrollControlled: true,
    builder: (context) {
      return const MenuItemForm();
    },
  );

  if (newMenu != null) {
    setState(() {
      widget.menuService.addMenuItem(id: newMenu.id,name: newMenu.name, price: newMenu.price, category: newMenu.category,isAvailable: newMenu.isAvailable);
    });
  }
}

  Widget get content{
    Widget content = const Center(child: Text("No Menu yet"),);
    List<MenuItem> allMenu = widget.menuService.menuItems;
    if(allMenu.isNotEmpty){
      content = ListView.builder(
        itemCount: allMenu.length,
        itemBuilder: (context, index) {
          MenuItem menuItem = widget.menuService.menuItems[index];
          return MenuItemTile(menuItem: menuItem);
        },
        );
    }

    return content;
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(onPressed: onCreated, icon: Icon(Icons.add))
        ],
        title: Text("Menu"),
      ),
      body:  content,
    );
  }
}
