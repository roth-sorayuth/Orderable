import 'package:flutter/material.dart';
import 'package:orderly/UI/menu/menu_screen.dart';
import 'package:orderly/UI/tables/tables_screen.dart';
import 'package:orderly/services/menu_service.dart';
import 'package:orderly/services/table_service.dart';
import './UI/tables/tables_screen.dart';

void main() {
  TableService tableService = TableService();
  MenuService menuService = MenuService();
  runApp( 
    MaterialApp(
      title: 'Table',
      home: MenuScreen(menuService: menuService)
    )
    
    );
}

// class MyApp extends StatelessWidget {
//    MyApp({super.key, });
//   TableService tableService = TableService();
//   // This widget is the root of your application.
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//      home: TablesScreen(tableService: tableService),
//     );
//   }
// }

