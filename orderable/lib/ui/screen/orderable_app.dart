import 'package:flutter/material.dart';
import 'package:orderly/ui/screen/menu/menu_screen.dart';
import 'package:orderly/ui/screen/tables/tables_screen.dart';
import '../../services/menu_service.dart';
import '../../services/order_service.dart';
import '../../services/payment_service.dart';
import '../../services/table_service.dart';
import 'welcome/welcome_screen.dart';
import 'orders/orders_screen.dart';

enum Screens { welcomeScreen, ordersScreen, tablesScreen, menuScreen }

class OrderableApp extends StatefulWidget {
  final TableService tableService;
  final MenuService menuService;
  final PaymentService paymentService;
  final OrderService orderService;

  const OrderableApp({
    super.key,
    required this.tableService,
    required this.menuService,
    required this.paymentService,
    required this.orderService,
  });

  @override
  State<OrderableApp> createState() => _OrderableAppState();
}

class _OrderableAppState extends State<OrderableApp> {
  Screens currentScreen = Screens.welcomeScreen;

  void onStartPressed() {
    setState(() {
      currentScreen = Screens.ordersScreen;
    });
  }

  void onTabSelected(int index) {
    setState(() {
      if (index == 0) {
        currentScreen = Screens.ordersScreen;
      } else if (index == 1) {
        currentScreen = Screens.tablesScreen;
      } else {
        currentScreen = Screens.menuScreen;
      }
    });
  }

  int get currentTabIndex {
    switch (currentScreen) {
      case Screens.tablesScreen:
        return 1;
      case Screens.menuScreen:
        return 2;
      default:
        return 0;
    }
  }

  Widget renderScreen() {
    switch (currentScreen) {
      case Screens.welcomeScreen:
        return WelcomeScreen(onStartPressed: onStartPressed);
      case Screens.ordersScreen:
        return OrderScreen(orderService: widget.orderService);
      case Screens.tablesScreen:
        return TablesScreen(tableService: widget.tableService);
      case Screens.menuScreen:
        return MenuScreen(menuService: widget.menuService);
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool showBottomNav = currentScreen != Screens.welcomeScreen;

    return MaterialApp(
      title: 'Orderable',
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Color.fromARGB(255, 232, 233, 234),
        body: renderScreen(),
        bottomNavigationBar: showBottomNav
            ? BottomNavigationBar(
                currentIndex: currentTabIndex,
                selectedItemColor: const Color.fromARGB(255, 238, 112, 58),
                unselectedItemColor: const Color(0xFF6B7280),
                onTap: onTabSelected,
                items: const [
                  BottomNavigationBarItem(
                    icon: Icon(Icons.receipt_long, ),
                    label: 'Orders',
          
                  ),
                  BottomNavigationBarItem(
                    icon: Icon(Icons.table_restaurant),
                    label: 'Tables',
                  ),
                  BottomNavigationBarItem(
                    icon: Icon(Icons.restaurant_menu),
                    label: 'Menu',
                  ),
                ],
              )
            : null,
      ),
    );
  }
}