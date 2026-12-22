import 'package:orderly/models/menu_item.dart';
import 'package:orderly/services/menu_service.dart';
import 'package:test/test.dart';

void main() {

  test('add item', () {
    final menuService = MenuService();
    menuService.addMenuItem(
      id: '1',
      name: 'Pizza',
      price: 10.0,
      category: 'Food',
    );

    expect(menuService.menuItems.length, 1);
    expect(menuService.menuItems[0].id, '1');
    expect(menuService.menuItems[0].name, 'Pizza');
    expect(menuService.menuItems[0].price, 10.0);
    expect(menuService.menuItems[0].category, 'Food');
    expect(menuService.getMenuItem(id: '1')?.name, 'Pizza');
  });


  test('add existing item throws exception', () {
    final menuService = MenuService();
    menuService.addMenuItem(
      id: '1',
      name: 'Pizza',
      price: 10.0,
      category: 'Food',
    );

    expect(
      () => menuService.addMenuItem(
        id: '1',
        name: 'Pizza',
        price: 10.0,
        category: 'Food',
      ),
      throwsException,
    );
  });

  test('remove item', () {
    final menuService = MenuService();
    menuService.addMenuItem(
      id: '1',
      name: 'Pizza',
      price: 10.0,
      category: 'Food',
    );

    menuService.removeMenuItem(id: '1');

    expect(menuService.menuItems.length, 0);
  });

  test('remove non-existing item throws exception', () {
    final menuService = MenuService();
    menuService.addMenuItem(
      id: '1',
      name: 'Pizza',
      price: 10.0,
      category: 'Food',
    );

    expect(() => menuService.removeMenuItem(id: '2'), throwsException);
  });

  test('update availability, price, name, and category', () {
    final menuService = MenuService();
    menuService.addMenuItem(
      id: '1',
      name: 'Pizza',
      price: 10.0,
      category: 'Food',
    );

    menuService.updateAvailability(id: '1', isAvailable: false);
    menuService.updatePrice(id: '1', price: 12.5);
    menuService.updateMenuItem(
      id: '1',
      name: 'Cheese Pizza',
      category: 'Mains',
    );

    MenuItem item = menuService.getMenuItem(id: '1')!;
    expect(item.isAvailable, false);
    expect(item.price, 12.5);
    expect(item.name, 'Cheese Pizza');
    expect(item.category, 'Mains');
  });


}
