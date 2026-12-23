import 'package:flutter/material.dart';

class MenuItemForm extends StatefulWidget {
  const MenuItemForm({super.key});

  @override
  State<MenuItemForm> createState() => _MenuItemFormState();
}

class _MenuItemFormState extends State<MenuItemForm> {
  final _formKey = GlobalKey<FormState>();

  final menuIdController = TextEditingController();
  final menuNameController = TextEditingController();
  final menuCategoryController = TextEditingController();
  final menuPriceController = TextEditingController();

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
  String? validateMenuCategory(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Enter menu category";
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

  void onSave() {
    if (_formKey.currentState!.validate()) {
      print(menuIdController.text);
      print(menuNameController.text);
      print(menuCategoryController.text);
      print(menuPriceController.text);
    }
  }

  @override
  void dispose() {
    menuIdController.dispose();
    menuNameController.dispose();
    menuCategoryController.dispose();
    menuPriceController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("New Menu")),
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

              TextFormField(
                controller: menuIdController,
                decoration: const InputDecoration(
                  labelText: "ID",
                ),
                validator: validateMenuId,
              ),

              TextFormField(
                controller: menuNameController,
                decoration: const InputDecoration(
                  labelText: "Name",
                ),
                validator: validateMenuName,
              ),

              TextFormField(
                controller: menuCategoryController,
                decoration: const InputDecoration(
                  labelText: "Category",
                ),
                validator: validateMenuCategory,
              ),

              TextFormField(
                controller: menuPriceController,
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                decoration: const InputDecoration(
                  labelText: "Price",
                ),
                validator: validateMenuPrice,
              ),

              const SizedBox(height: 20),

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
