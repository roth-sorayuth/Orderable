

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
  bool canDelete(RestaurantTable table) {
  if (table.status != TableStatus.occupied) return true;

  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(content: Text('Table ${table.id}  Cannot delete.')),
  );
  return false;
}

Widget get content {
  final tables = widget.tableService.tables;

  if (tables.isEmpty) {
    return const Center(child: Text('No tables added yet.'));
  }

  return ListView.builder(
    itemCount: tables.length,
    itemBuilder: (context, index) {
      final table = tables[index];

      return Dismissible(
        key: ValueKey(table.id),
        direction: DismissDirection.endToStart, // swipe right to left
        confirmDismiss: (direction) async => canDelete(table),
        onDismissed: (direction) => onRemove(table),
        background: Container(
          color: Colors.red,
          alignment: Alignment.centerRight,
          padding: const EdgeInsets.only(right: 20),
          child: const Icon(Icons.delete, color: Colors.white),
        ),
        child: TableTile(
          restaurantTable: table,
          onEdit: () => onEditTable(table),
          onRemove: () {
            if (canDelete(table)) onRemove(table);
          },
        ),
      );
    },
  );
}
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        
        actions: [
          ElevatedButton(onPressed: onCreateTable, child: Text("Add Table"),)
        ],
        title: Text("My Table"),
        backgroundColor: Colors.lightBlue,

      ),
      body: content,
    );
  }
}