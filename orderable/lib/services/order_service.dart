import 'package:orderly/models/menu_item.dart';
import 'package:orderly/models/order.dart';
import 'package:orderly/models/order_item.dart';
import 'package:orderly/models/payment.dart';
import 'package:orderly/models/restaurant_table.dart';
import 'package:orderly/services/menu_service.dart';
import 'package:orderly/services/payment_service.dart';
import 'package:orderly/services/table_service.dart';
import 'package:orderly/utils/money.dart';
import 'package:uuid/uuid.dart';
const _uuid = Uuid();

class OrderService {
  final List<Order> orders = [
  Order( tableId: '1')
    ..items.addAll([
      OrderItem(
        id: '#1',
        menuItemId: 'M-001',
        nameSnapshot: 'Fried Rice',
        priceSnapshot: 5.00,
        quantity: 2,
      ),
      OrderItem(
        id: '#2',
        menuItemId: 'M-002',
        nameSnapshot: 'Beef Burger',
        priceSnapshot: 9.00,
        quantity: 1,
      ),
      OrderItem(
        id: '#3',
        menuItemId: 'M-005',
        nameSnapshot: 'French Fries',
        priceSnapshot: 4.50,
        quantity: 1,
      ),
    ]),

  
  Order(
  
    tableId: '#11',
    status: OrderStatus.paid,
    paymentId: 'P-001',
    closedAt: DateTime.now(),
  )..items.addAll([
      OrderItem(
        id: '#4',
        menuItemId: 'M-002',
        nameSnapshot: 'Beef Burger',
        priceSnapshot: 9.00,
        quantity: 2,
      ),
      OrderItem(
        id: '#5',
        menuItemId: 'M-003',
        nameSnapshot: 'Iced Latte',
        priceSnapshot: 3.50,
        quantity: 2,
      ),
    ]),

  
  Order(
   
    tableId: '#12',
    status: OrderStatus.cancelled,
    closedAt: DateTime.now(),
  )..items.addAll([
      OrderItem(
        id: '#6',
        menuItemId: 'M-004',
        nameSnapshot: 'Mango Smoothie',
        priceSnapshot: 4.00,
        quantity: 1,
      ),
    ]),
];
  final TableService tableService;
  final MenuService menuService;
  final PaymentService paymentService;

  OrderService({
    required this.tableService,
    required this.menuService,
    required this.paymentService,
  });


  

  Order createOrder({
    required String tableId,
    required List<OrderItem> items,
  }) {
    RestaurantTable? table = tableService.getTable(tableId: tableId);
    if (table == null) {
      throw Exception('Table with id $tableId does not exist.');
    }
    if (table.status != TableStatus.available ||
        getOpenOrderForTable(tableId: tableId) != null) {
      throw Exception('Table $tableId is not available.');
    }
    if (items.isEmpty) {
      throw Exception('Order must have at least 1 item.');
    }

    for (OrderItem item in items) {
      if (item.quantity <= 0) {
        throw Exception('Quantity must be greater than 0.');
      }
      MenuItem? menuItem = menuService.getMenuItem(id: item.menuItemId);
      if (menuItem == null) {
        throw Exception('Menu item with id ${item.menuItemId} does not exist.');
      }
      if (!menuItem.isAvailable) {
        throw Exception('Item ${menuItem.name} is not available.');
      }
    }

    Order order = Order(tableId: tableId);
    orders.add(order);
    tableService.updateStatus(tableId: tableId, status: TableStatus.occupied);

    for (OrderItem item in items) {
      addItemToOrder(
        orderId: order.id,
        menuItemId: item.menuItemId,
        quantity: item.quantity,
      );
    }
    return order;
  }

  void cancelOrder({required String orderId}) {
    Order? order = _findOrderOrNull(orderId: orderId);
    if (order == null) {
      throw Exception('Order with id $orderId does not exist.');
    }
    if (order.status != OrderStatus.open) {
      throw Exception('Only open orders can be cancelled.');
    }

    order.status = OrderStatus.cancelled;
    order.closedAt = DateTime.now();
    tableService.updateStatus(
      tableId: order.tableId,
      status: TableStatus.available,
    );
  }

  void addItemToOrder({
    required String orderId,
    required String menuItemId,
    int quantity = 1,
  }) {
    Order? order = _findOrderOrNull(orderId: orderId);
    if (order == null) {
      throw Exception('Order with id $orderId does not exist.');
    }
    if (order.status != OrderStatus.open) {
      throw Exception('Items can only be added to open orders.');
    }
    if (quantity <= 0) {
      throw Exception('Quantity must be greater than 0.');
    }

    MenuItem? menuItem = menuService.getMenuItem(id: menuItemId);
    if (menuItem == null) {
      throw Exception('Menu item with id $menuItemId does not exist.');
    }
    if (!menuItem.isAvailable) {
      throw Exception('Item ${menuItem.name} is not available.');
    }

    for (OrderItem item in order.items) {
      if (item.menuItemId == menuItem.id &&
          item.nameSnapshot == menuItem.name &&
          roundMoney(item.priceSnapshot) == roundMoney(menuItem.price)) {
        item.quantity += quantity;
        return;
      }
    }

    OrderItem newItem = OrderItem(
      id: _uuid.v4(),
      menuItemId: menuItem.id,
      nameSnapshot: menuItem.name,
      priceSnapshot: menuItem.price,
      quantity: quantity,
    );
    order.items.add(newItem);
  }

  void updateItemQuantity({
    required String orderId,
    required String orderItemId,
    required int quantity,
  }) {
    Order? order = _findOrderOrNull(orderId: orderId);
    if (order == null) {
      throw Exception('Order with id $orderId does not exist.');
    }
    if (order.status != OrderStatus.open) {
      throw Exception('Items can only be updated in open orders.');
    }
    if (quantity < 0) {
      throw Exception('Quantity cannot be negative.');
    }

    OrderItem? item = _findOrderItemOrNull(order, orderItemId);
    if (item == null) {
      throw Exception('Order item with id $orderItemId does not exist.');
    }

    if (quantity == 0) {
      order.items.remove(item);
    } else {
      item.quantity = quantity;
    }
  }

  void removeItemFromOrder({
    required String orderId,
    required String orderItemId,
  }) {
    Order? order = _findOrderOrNull(orderId: orderId);
    if (order == null) {
      throw Exception('Order with id $orderId does not exist.');
    }
    if (order.status != OrderStatus.open) {
      throw Exception('Items can only be removed from open orders.');
    }

    OrderItem? item = _findOrderItemOrNull(order, orderItemId);
    if (item == null) {
      throw Exception('Order item with id $orderItemId does not exist.');
    }

    order.items.remove(item);
  }

  void payOrder({
    required String orderId,
    String? paymentId,
    required double amountPaid,
  }) {
    Order? order = _findOrderOrNull(orderId: orderId);
    if (order == null) {
      throw Exception('Order with id $orderId does not exist.');
    }
    if (order.status != OrderStatus.open) {
      throw Exception('Only open orders can be paid.');
    }
    if (order.items.isEmpty) {
      throw Exception('Cannot pay an empty order.');
    }
    if (tableService.getTable(tableId: order.tableId) == null) {
      throw Exception('Table with id ${order.tableId} does not exist.');
    }

    Payment payment = paymentService.processPayment(
      paymentId: paymentId,
      orderId: order.id,
      amountPaid: amountPaid,
      totalOrderPrice: order.totalAmount,
    );

    order.paymentId = payment.id;
    order.status = OrderStatus.paid;
    order.closedAt = DateTime.now();
    tableService.updateStatus(
      tableId: order.tableId,
      status: TableStatus.available,
    );
  }

  Order? getOrder({required String orderId}) {
    return _findOrderOrNull(orderId: orderId);
  }

  Order? getOpenOrderForTable({required String tableId}) {
    for (Order order in orders) {
      if (order.tableId == tableId && order.status == OrderStatus.open) {
        return order;
      }
    }
    return null;
  }

  List<Order> getActiveOrders() {
    List<Order> result = [];
    for (Order order in orders) {
      if (order.status == OrderStatus.open) {
        result.add(order);
      }
    }
    return result;
  }

  List<Order> getOrderHistory() {
    List<Order> result = [];
    for (Order order in orders) {
      if (order.status != OrderStatus.open) {
        result.add(order);
      }
    }
    return result;
  }

  Order? _findOrderOrNull({required String orderId}) {
    for (Order order in orders) {
      if (order.id == orderId) {
        return order;
      }
    }
    return null;
  }

  OrderItem? _findOrderItemOrNull(Order order, String orderItemId) {
    for (OrderItem item in order.items) {
      if (item.id == orderItemId) {
        return item;
      }
    }
    return null;
  }
}
