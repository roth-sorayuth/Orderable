import 'package:flutter/material.dart';
import 'services/menu_service.dart';
import 'services/order_service.dart';
import 'services/payment_service.dart';
import 'services/table_service.dart';
import 'ui/screen/orderable_app.dart';

void main() {
  TableService tableService = TableService();
  MenuService menuService = MenuService();
  PaymentService paymentService = PaymentService();
  OrderService orderService = OrderService(
    tableService: tableService,
    menuService: menuService,
    paymentService: paymentService,
  );

  runApp(
    OrderableApp(
      tableService: tableService,
      menuService: menuService,
      paymentService: paymentService,
      orderService: orderService,
    ),
  );
}