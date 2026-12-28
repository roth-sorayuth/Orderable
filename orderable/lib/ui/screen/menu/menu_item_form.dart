import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:orderly/models/menu_item.dart';

class MenuItemForm extends StatefulWidget {
  const MenuItemForm({super.key, this.menuItem});

  final MenuItem? menuItem;

  @override
  State<MenuItemForm> createState() => _MenuItemFormState();
}

class _MenuItemFormState extends State<MenuItemForm> {
  final _formKey = GlobalKey<FormState>();

  final menuIdController = TextEditingController();
  final menuNameController = TextEditingController();
  final menuPriceController = TextEditingController();

  MenuItemCategory selectedCategory = MenuItemCategory.vegetables;

  @override
  void initState() {
    super.initState();

    if (widget.menuItem != null) {
      menuIdController.text = widget.menuItem!.id;
      menuNameController.text = widget.menuItem!.name;
      menuPriceController.text = widget.menuItem!.price.toString();
      selectedCategory = widget.menuItem!.category;
    }
  }

  String? validateMenuId(String? value) {
    if (value == null || value.isEmpty) {
      return "Enter menu ID";
    }

    if (!value.startsWith("#")) {
      return "Menu ID must start with #";
    }

    return null;
  }

  String? validateMenuName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Enter menu name";
    }

    return null;
  }

  String? validateMenuPrice(String? value) {
    if (value == null || value.isEmpty) {
      return "Enter menu price";
    }

    double? price = double.tryParse(value);

    if (price == null || price <= 0) {
      return "Enter a valid price";
    }

    return null;
  }

  void onSave() {
    if (_formKey.currentState!.validate()) {
      final menu = MenuItem(
        id: menuIdController.text,
        name: menuNameController.text,
        category: selectedCategory!,
        price: double.parse(menuPriceController.text),
        isAvailable: widget.menuItem?.isAvailable ?? true,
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
        title: Text(
          widget.menuItem == null ? "New Menu" : "Edit Menu",
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                controller: menuIdController,
                decoration: const InputDecoration(labelText: "ID"),
                validator: validateMenuId,
                readOnly: widget.menuItem != null,
              ),

              TextFormField(
                controller: menuNameController,
                decoration: const InputDecoration(labelText: "Name"),
                validator: validateMenuName,
              ),

              DropdownButtonFormField<MenuItemCategory>(
                value: selectedCategory,
                decoration: const InputDecoration(labelText: "Category"),
                items: MenuItemCategory.values.map((category) {
                  return DropdownMenuItem(
                    value: category,
                    child: Text(category.label),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    selectedCategory = value!;
                  });
                },
                validator: (value) {
                  if (value == null) {
                    return "Select category";
                  }
                  return null;
                },
              ),

              TextFormField(
                controller: menuPriceController,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: const InputDecoration(labelText: "Price"),
                validator: validateMenuPrice,
              ),

              const SizedBox(height: 20),

              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text("Cancel"),
                  ),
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