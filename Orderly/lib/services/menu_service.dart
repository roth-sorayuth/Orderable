import 'package:orderly/models/menu_item.dart';
import 'package:orderly/utils/money.dart';
import 'package:uuid/uuid.dart';

class MenuService {
  final List<MenuItem> menuItems = [];
  final Uuid _uuid = Uuid();

  MenuItem addMenuItem({
    String? id,
    required String name,
    required double price,
    required String category,
    bool isAvailable = true,
  }) {
    String itemId = (id ?? _uuid.v4()).trim();

    MenuItem? existing = _findMenuItemOrNull(id: itemId);
    if (existing != null) {
      throw Exception('Menu item with id $itemId already exists.');
    }

    MenuItem item = MenuItem(
      id: itemId,
      name: name.trim(),
      price: roundMoney(price),
      category: category.trim(),
      isAvailable: isAvailable,
    );
    menuItems.add(item);
    return item;
  }

  void removeMenuItem({required String id}) {
    MenuItem? menuItem = _findMenuItemOrNull(id: id);
    if (menuItem == null) {
      throw Exception('Menu item with id $id does not exist.');
    }

    menuItems.remove(menuItem);
  }

  void updateAvailability({required String id, required bool isAvailable}) {
    MenuItem? menuItem = _findMenuItemOrNull(id: id);
    if (menuItem == null) {
      throw Exception('Menu item with id $id does not exist.');
    }

    menuItem.isAvailable = isAvailable;
  }

  void updatePrice({required String id, required double price}) {
    MenuItem? menuItem = _findMenuItemOrNull(id: id);
    if (menuItem == null) {
      throw Exception('Menu item with id $id does not exist.');
    }
    if (price.isNaN || price.isInfinite || price < 0) {
      throw Exception('Price must be a valid non-negative number.');
    }

    menuItem.price = roundMoney(price);
  }

  void updateMenuItem({
    required String id,
    String? name,
    String? category,
    double? price,
    bool? isAvailable,
  }) {
    MenuItem? menuItem = _findMenuItemOrNull(id: id);
    if (menuItem == null) {
      throw Exception('Menu item with id $id does not exist.');
    }
    if (name != null) {
      if (name.trim().isEmpty) {
        throw Exception('Menu item name cannot be empty.');
      }
      menuItem.name = name.trim();
    }
    if (category != null) {
      if (category.trim().isEmpty) {
        throw Exception('Category cannot be empty.');
      }
      menuItem.category = category.trim();
    }
    if (price != null) {
      if (price.isNaN || price < 0) {
        throw Exception('Price must be a valid non-negative number.');
      }
      menuItem.price = roundMoney(price);
    }
    if (isAvailable != null) {
      menuItem.isAvailable = isAvailable;
    }
  }

  MenuItem? getMenuItem({required String id}) {
    return _findMenuItemOrNull(id: id);
  }

  List<MenuItem> getAvailableItems() {
    List<MenuItem> result = [];
    for (MenuItem item in menuItems) {
      if (item.isAvailable) {
        result.add(item);
      }
    }
    return result;
  }

  List<String> getCategories() {
    List<String> result = [];
    for (MenuItem item in menuItems) {
      if (!result.contains(item.category)) {
        result.add(item.category);
      }
    }
    return result;
  }

  List<MenuItem> getByCategory(String category) {
    if (category.trim().isEmpty) {
      throw Exception('Category cannot be empty.');
    }
    String target = category.trim().toLowerCase();
    List<MenuItem> result = [];
    for (MenuItem item in menuItems) {
      if (item.category.toLowerCase() == target) {
        result.add(item);
      }
    }
    return result;
  }

  MenuItem? _findMenuItemOrNull({required String id}) {
    for (MenuItem item in menuItems) {
      if (item.id == id) {
        return item;
      }
    }
    return null;
  }
}
