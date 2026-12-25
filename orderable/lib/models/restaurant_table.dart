enum TableStatus { available, occupied }

class RestaurantTable {
   String id;
   int capacity;
  TableStatus status;

  RestaurantTable({
    required this.id,
    required this.capacity,
    this.status = TableStatus.available,
  });
}
