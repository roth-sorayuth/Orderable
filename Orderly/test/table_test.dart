import 'package:orderly/models/restaurant_table.dart';
import 'package:orderly/services/table_service.dart';
import 'package:test/test.dart';

void main() {

  test('create table', () {
    final tableService = TableService();
    tableService.addTable(id: '01', capacity: 4);

    expect(tableService.tables.length, 1);
    expect(tableService.getTable(tableId: '01')?.capacity, 4);
  });


  test('create table that already exists throws exception', () {
    final tableService = TableService();
    tableService.addTable(id: '01', capacity: 4);

    expect(() => tableService.addTable(id: '01', capacity: 4), throwsException);
  });


  test('remove table', () {
    final tableService = TableService();
    tableService.addTable(id: '01', capacity: 4);
    tableService.removeTable(tableId: '01');

    expect(tableService.tables.length, 0);
  });

  test('remove non-existing table throws exception', () {
    final tableService = TableService();
    tableService.addTable(id: '01', capacity: 4);
    tableService.removeTable(tableId: '01');

    expect(() => tableService.removeTable(tableId: '02'), throwsException);
  });

  test('cannot remove occupied table', () {
    final tableService = TableService();
    tableService.addTable(id: '01', capacity: 4, status: TableStatus.occupied);

    expect(() => tableService.removeTable(tableId: '01'), throwsException);
  });

}
