import 'package:orderly/models/order.dart';
import 'package:orderly/models/restaurant_table.dart';
import 'package:orderly/services/menu_service.dart';
import 'package:orderly/services/order_service.dart';
import 'package:orderly/services/payment_service.dart';
import 'package:orderly/services/table_service.dart';
import 'package:test/test.dart';

void main() {

  OrderService createOrderService(
    TableService tableService,
    MenuService menuService,
    PaymentService paymentService,
  ) {
    return OrderService(
      tableService: tableService,
      menuService: menuService,
      paymentService: paymentService,
    );
  }

  test('creates a new order and occupies table', () {
    final tableService = TableService();
    final menuService = MenuService();
    final paymentService = PaymentService();
    final orderService = createOrderService(
      tableService,
      menuService,
      paymentService,
    );

    tableService.addTable(id: '1', capacity: 4);
    orderService.createOrder(orderId: 'order1', tableId: '1');

    expect(orderService.orders.length, 1);
    expect(orderService.orders[0].id, 'order1');
    expect(orderService.orders[0].tableId, '1');
    expect(tableService.getTable(tableId: '1')!.status, TableStatus.occupied);
    expect(orderService.getOpenOrderForTable(tableId: '1')?.id, 'order1');
  });

  test('createOrder throws if table missing, occupied, or order exists', () {
    final tableService = TableService();
    final menuService = MenuService();
    final paymentService = PaymentService();
    final orderService = createOrderService(
      tableService,
      menuService,
      paymentService,
    );

    expect(() => orderService.createOrder(tableId: 'missing'), throwsException);

    tableService.addTable(id: '1', capacity: 4);
    tableService.addTable(id: '2', capacity: 4);
    orderService.createOrder(orderId: 'order1', tableId: '1');

    expect(
      () => orderService.createOrder(orderId: 'order2', tableId: '1'),
      throwsException,
    );
    expect(
      () => orderService.createOrder(orderId: 'order1', tableId: '2'),
      throwsException,
    );
  });

  test('cancelOrder updates order status, table status, and history', () {
    final tableService = TableService();
    final menuService = MenuService();
    final paymentService = PaymentService();
    final orderService = createOrderService(
      tableService,
      menuService,
      paymentService,
    );

    tableService.addTable(id: '1', capacity: 4);
    orderService.createOrder(orderId: 'order1', tableId: '1');
    orderService.cancelOrder(orderId: 'order1');

    expect(orderService.orders[0].status, OrderStatus.cancelled);
    expect(orderService.orders[0].closedAt, isNotNull);
    expect(tableService.getTable(tableId: '1')!.status, TableStatus.available);
    expect(orderService.getActiveOrders().length, 0);
    expect(orderService.getOrderHistory().length, 1);
    expect(() => orderService.cancelOrder(orderId: 'order1'), throwsException);
  });

  test('update item quantity and remove item from order', () {
    final tableService = TableService();
    final menuService = MenuService();
    final paymentService = PaymentService();
    final orderService = createOrderService(
      tableService,
      menuService,
      paymentService,
    );

    tableService.addTable(id: '1', capacity: 4);
    menuService.addMenuItem(
      id: 'item1',
      name: 'Pizza',
      price: 10.0,
      category: 'Food',
    );
    orderService.createOrder(orderId: 'order1', tableId: '1');
    orderService.addItemToOrder(orderId: 'order1', menuItemId: 'item1');

    final order = orderService.getOrder(orderId: 'order1')!;
    final lineId = order.items[0].id;

    orderService.updateItemQuantity(
      orderId: 'order1',
      orderItemId: lineId,
      quantity: 3,
    );
    expect(order.items[0].quantity, 3);
    expect(order.totalAmount, 30.0);

    expect(
      () => orderService.updateItemQuantity(
        orderId: 'order1',
        orderItemId: lineId,
        quantity: -1,
      ),
      throwsException,
    );

    orderService.updateItemQuantity(
      orderId: 'order1',
      orderItemId: lineId,
      quantity: 0,
    );
    expect(order.items.length, 0);

    expect(
      () => orderService.removeItemFromOrder(
        orderId: 'order1',
        orderItemId: lineId,
      ),
      throwsException,
    );
  });

  test('add unavailable or invalid item throws exception', () {
    final tableService = TableService();
    final menuService = MenuService();
    final paymentService = PaymentService();
    final orderService = createOrderService(
      tableService,
      menuService,
      paymentService,
    );

    tableService.addTable(id: '1', capacity: 4);
    menuService.addMenuItem(
      id: 'item1',
      name: 'Pizza',
      price: 10.0,
      category: 'Food',
      isAvailable: false,
    );
    orderService.createOrder(orderId: 'order1', tableId: '1');

    expect(
      () =>
          orderService.addItemToOrder(orderId: 'order1', menuItemId: 'missing'),
      throwsException,
    );
    expect(
      () => orderService.addItemToOrder(orderId: 'order1', menuItemId: 'item1'),
      throwsException,
    );
    expect(
      () => orderService.addItemToOrder(
        orderId: 'order1',
        menuItemId: 'item1',
        quantity: 0,
      ),
      throwsException,
    );
  });

  test('pay order, underpaid, or closed orders', () {
    final tableService = TableService();
    final menuService = MenuService();
    final paymentService = PaymentService();
    final orderService = createOrderService(
      tableService,
      menuService,
      paymentService,
    );

    tableService.addTable(id: '1', capacity: 4);
    menuService.addMenuItem(
      id: 'item1',
      name: 'Pizza',
      price: 10.0,
      category: 'Food',
    );
    orderService.createOrder(orderId: 'order1', tableId: '1');


    expect(
      () => orderService.payOrder(orderId: 'order1', amountPaid: 10.0),
      throwsException,
    );

    orderService.addItemToOrder(
      orderId: 'order1',
      menuItemId: 'item1',
      quantity: 2,
    );

    expect(
      () => orderService.payOrder(orderId: 'order1', amountPaid: 5.0),
      throwsException,
    );
    expect(orderService.orders[0].status, OrderStatus.open);
    expect(tableService.getTable(tableId: '1')!.status, TableStatus.occupied);
    expect(paymentService.payments.length, 0);

   
    orderService.payOrder(
      orderId: 'order1',
      paymentId: 'P1',
      amountPaid: 30.0,
    );

    final order = orderService.orders[0];
    final payment = paymentService.getPayment(paymentId: order.paymentId!)!;
    expect(order.totalAmount, 20.0);
    expect(order.status, OrderStatus.paid);
    expect(order.closedAt, isNotNull);
    expect(payment.orderId, 'order1');
    expect(payment.amountPaid, 30.0);
    expect(payment.change, 10.0);
    expect(tableService.getTable(tableId: '1')!.status, TableStatus.available);

    expect(
      () => orderService.payOrder(orderId: 'order1', amountPaid: 20.0),
      throwsException,
    );
    expect(() => orderService.cancelOrder(orderId: 'order1'), throwsException);
    expect(
      () => orderService.addItemToOrder(orderId: 'order1', menuItemId: 'item1'),
      throwsException,
    );
  });
}
