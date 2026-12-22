import 'package:flutter/material.dart';
import 'package:orderly/UI/tables/tables_screen.dart';
import 'package:orderly/services/table_service.dart';
import './UI/tables/tables_screen.dart';

void main() {
  TableService tableService = TableService();
  runApp( 
    MaterialApp(
      title: 'Table',
      home: TablesScreen(tableService:tableService ),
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

