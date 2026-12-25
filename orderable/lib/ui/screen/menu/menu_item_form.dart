
import 'package:flutter/material.dart';
import 'package:orderly/models/menu_item.dart';

class MenuItemForm extends StatefulWidget {
  const MenuItemForm({super.key});

  @override
  State<MenuItemForm> createState() => _MenuItemFormState();
}

class _MenuItemFormState extends State<MenuItemForm> {
  final _formKey = GlobalKey<FormState>();

  final menuIdController = TextEditingController();
  final menuNameController = TextEditingController();
  final menuPriceController = TextEditingController();

  MenuItemCategory? selectedCategory;

  // Validate ID
  String? validateMenuId(String? value) {
    if (value == null || value.isEmpty) {
      return "Enter menu ID";
    }

    if (!value.startsWith("#")) {
      return "Menu ID must start with #";
    }

    return null;
  }

  // Validate Name
  String? validateMenuName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Enter menu name";
    }

    return null;
  }

  // Validate Category
  String? validateMenuCategory(MenuItemCategory? value) {
    if (value == null) {
      return "Select menu category";
    }

    return null;
  }

  // Validate Price
  String? validateMenuPrice(String? value) {
    if (value == null || value.isEmpty) {
      return "Enter menu price";
    }

    double? price = double.tryParse(value);

    if (price == null) {
      return "Price must be a number";
    }

    if (price <= 0) {
      return "Price must be greater than 0";
    }

    return null;
  }

  // Save Menu
  void onSave() {
    if (_formKey.currentState!.validate()) {
      final menu = MenuItem(
        id: menuIdController.text,
        name: menuNameController.text,
        category: selectedCategory!,
        price: double.parse(menuPriceController.text),
      );

      Navigator.pop(context, menu);
    }
  }

  @override
  void dispose() {
    menuIdController.dispose();
    menuNameController.dispose();
    menuPriceController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("New Menu"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                "Add a new Menu",
                style: TextStyle(fontSize: 20),
              ),

              // ID
              TextFormField(
                controller: menuIdController,
                decoration: const InputDecoration(
                  labelText: "ID",
                ),
                validator: validateMenuId,
              ),

              // Name
              TextFormField(
                controller: menuNameController,
                decoration: const InputDecoration(
                  labelText: "Name",
                ),
                validator: validateMenuName,
              ),

              // Category Dropdown
              DropdownButtonFormField<MenuItemCategory>(
                decoration: const InputDecoration(
                  labelText: "Category",
                ),
                items: MenuItemCategory.values.map((category) {
                  return DropdownMenuItem(
                    value: category,
                    child: Text(category.label),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    selectedCategory = value;
                  });
                },
                validator: validateMenuCategory,
              ),

              // Price
              TextFormField(
                controller: menuPriceController,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: const InputDecoration(
                  labelText: "Price",
                ),
                validator: validateMenuPrice,
              ),

              const SizedBox(height: 20),

              // Buttons
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: const Text("Cancel"),
                  ),

                  const SizedBox(width: 10),

                  ElevatedButton(
                    onPressed: onSave,
                    child: const Text("Save"),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
