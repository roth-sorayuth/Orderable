import 'package:orderly/models/restaurant_table.dart';
import 'package:uuid/uuid.dart';

class TableService {
  final List<RestaurantTable> tables = [
  RestaurantTable(id: '1', capacity: 4, status: TableStatus.occupied), // Order O-001 is open
  RestaurantTable(id: '2', capacity: 2),
  RestaurantTable(id: '3', capacity: 6),
  RestaurantTable(id: '4', capacity: 4),
];
  final Uuid _uuid = Uuid();

  RestaurantTable addTable({
    String? id,
    required int capacity,
    TableStatus status = TableStatus.available,
  }) {
    String tableId = (id ?? _uuid.v4()).trim();

    if (capacity <= 0) {
      throw Exception('Table capacity must bebigger than 0.');
    }

    RestaurantTable? table = _findTableOrNull(id: tableId);
    if (table != null) {
      throw Exception('Table with id $tableId already exists.');
    }

    RestaurantTable newTable = RestaurantTable(
      id: tableId,
      capacity: capacity,
      status: status,
    );
    tables.add(newTable);
    return newTable;
  }

  void removeTable({required String tableId}) {
    RestaurantTable? table = _findTableOrNull(id: tableId);
    if (table == null) {
      throw Exception('Table with id $tableId does not exist.');
    }
    if (table.status == TableStatus.occupied) {
      throw Exception('Cannot remove occupied table $tableId.');
    }
    tables.remove(table);
  }

  void updateStatus({required String tableId, required TableStatus status}) {
    RestaurantTable? table = _findTableOrNull(id: tableId);
    if (table == null) {
      throw Exception('Table with id $tableId does not exist.');
    }
    table.status = status;
  }

  RestaurantTable? getTable({required String tableId}) {
    return _findTableOrNull(id: tableId);
  }

  List<RestaurantTable> getAvailableTables() {
    List<RestaurantTable> result = [];
    for (RestaurantTable table in tables) {
      if (table.status == TableStatus.available) {
        result.add(table);
      }
    }
    return result;
  }

  List<RestaurantTable> getOccupiedTables() {
    List<RestaurantTable> result = [];
    for (RestaurantTable table in tables) {
      if (table.status == TableStatus.occupied) {
        result.add(table);
      }
    }
    return result;
  }

  RestaurantTable? _findTableOrNull({required String id}) {
    for (RestaurantTable table in tables) {
      if (table.id == id) {
        return table;
      }
    }
    return null;
  }
}
