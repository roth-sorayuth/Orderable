import 'package:flutter/material.dart';
import 'package:orderly/models/restaurant_table.dart';

class TableForm extends StatefulWidget {
  const TableForm({super.key,  this.restaurantTable});

  final RestaurantTable? restaurantTable;

  @override
  State<TableForm> createState() => _TableFormState();
}

class _TableFormState extends State<TableForm> {
  final _formKey = GlobalKey<FormState>();

  final tableController = TextEditingController();
  final capacityController = TextEditingController();

  @override
  void initState() {
    super.initState();

    if (widget.restaurantTable != null) {
      tableController.text = widget.restaurantTable!.id;
      capacityController.text = widget.restaurantTable!.capacity.toString();
      
    }
  }

  String? validateTable(String? value) {
  if (value == null || value.isEmpty) {
    return "Enter table ID";
  }

  if (!value.startsWith("#")) {
    return "Table ID must start with #";
  }

  return null;
}

  String? validateCapacity(String? value) {
  if (value == null || value.isEmpty) {
    return "Enter capacity";
  }

  int? capacity = int.tryParse(value);

  if (capacity == null) {
    return "Please enter a number";
  }

  if (capacity <= 0) {
    return "Capacity must be greater than 0";
  }

  if (capacity > 10) {
    return "Capacity cannot be bigger than 10";
  }

  return null;
}

  void onSave() {
  if (_formKey.currentState!.validate()) {
    final old = widget.restaurantTable;
    final table = RestaurantTable(
      id: tableController.text,
      capacity: int.parse(capacityController.text),
      status: old?.status ?? TableStatus.available,
    );
    Navigator.pop(context, table);
  }
}

  void onCancelPressed() {
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title:Text(widget.restaurantTable==null? "New Table": "Edit table") ,),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              

              TextFormField(
                controller: tableController,
                readOnly: widget.restaurantTable != null,
                decoration: const InputDecoration(
                  labelText: "Table ID",
                ),
                validator: validateTable,
              ),

              TextFormField(
                controller: capacityController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: "Seats",
                ),
                validator: validateCapacity,
              ),

              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: onCancelPressed,
                    child: const Text('Cancel'),
                  ),
                  const SizedBox(width: 10),
                  ElevatedButton(
                    onPressed: onSave,
                    child: const Text('Save'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    tableController.dispose();
    capacityController.dispose();
    super.dispose();
  }
}