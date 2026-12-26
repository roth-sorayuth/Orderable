

import 'package:flutter/material.dart';
import 'package:orderly/ui/screen/menu/menu_item_form.dart';
import 'table_tile.dart';
import 'package:orderly/models/restaurant_table.dart';
import 'table_form.dart';
import '../../../services/table_service.dart';

class TablesScreen extends StatefulWidget {
  const TablesScreen({super.key, required this.tableService});
  final TableService tableService;

  @override
  State<TablesScreen> createState() => _TablesScreenState();
}

class _TablesScreenState extends State<TablesScreen> {

  Future<void> onCreateTable() async {
    final newTable = await showModalBottomSheet<RestaurantTable>(context: context, isScrollControlled: true,builder: (context){return const TableForm();});

    if(newTable==null) return;

    setState(() {
      widget.tableService.addTable(capacity: newTable.capacity,id: newTable.id);
    });
  }

  Future<void> onEditTable(RestaurantTable restaurantTable) async {
  final updatedTable = await showModalBottomSheet<RestaurantTable>(
    context: context,
    isScrollControlled: true,
    builder: (context) => TableForm(restaurantTable: restaurantTable),
  );
  if (updatedTable == null || !mounted) return;

  setState(() {
    widget.tableService.updateTable(restaurantTable.id, updatedTable);
  });
}

  void onRemove(RestaurantTable restaurantTable){
    setState(() {
      widget.tableService.removeTable(tableId: restaurantTable.id);
    });
  }
  Widget get content{
    Widget content = const Center(child: Text('No items added yet.'));

    List<RestaurantTable> allTable = widget.tableService.tables;
    if(allTable.isNotEmpty){
      content =
       ListView.builder(
        itemCount: allTable.length,
        itemBuilder: (context,item){
        RestaurantTable restaurantTable = widget.tableService.tables[item];
        return TableTile(
          restaurantTable: restaurantTable,
          onEdit: ()=> onEditTable(restaurantTable),
          onRemove:()=>onRemove(restaurantTable),
          );
      });
    }

    return content;

  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(onPressed: onCreateTable, icon: Icon(Icons.add))
        ],
        title: Text("My Table"),

      ),
      body: content,
    );
  }
}