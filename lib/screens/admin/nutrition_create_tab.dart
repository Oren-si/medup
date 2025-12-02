import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../providers/content_provider.dart';

class AddNutritionTab extends StatefulWidget {
  const AddNutritionTab({super.key});

  @override
  State<AddNutritionTab> createState() => _AddNutritionTabState();
}

class _AddNutritionTabState extends State<AddNutritionTab> {
  final _formKey = GlobalKey<FormState>();
  String foodName = "";
  String description = "";

  void _save() {
    if (!_formKey.currentState!.validate()) return;
    _formKey.currentState!.save();

    Provider.of<ContentProvider>(context, listen: false).addNutrition(
      foodName: foodName,
      description: description,
    );

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        title: const Text("Add Nutrition Tip"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                style: const TextStyle(color: Colors.white),
                decoration: const InputDecoration(labelText: "Food Name"),
                validator: (v) => v!.isEmpty ? "Required" : null,
                onSaved: (v) => foodName = v!,
              ),
              const SizedBox(height: 10),
              TextFormField(
                style: const TextStyle(color: Colors.white),
                decoration: const InputDecoration(labelText: "Description"),
                maxLines: 3,
                validator: (v) => v!.isEmpty ? "Required" : null,
                onSaved: (v) => description = v!,
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _save,
                child: const Text("Save"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
