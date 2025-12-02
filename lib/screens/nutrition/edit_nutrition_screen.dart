import 'package:flutter/material.dart';

class EditNutritionScreen extends StatefulWidget {
  const EditNutritionScreen({super.key});

  @override
  State<EditNutritionScreen> createState() => _EditNutritionScreenState();
}

class _EditNutritionScreenState extends State<EditNutritionScreen> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController caloriesController = TextEditingController();
  final TextEditingController mealTypeController = TextEditingController();
  final TextEditingController notesController = TextEditingController();

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    // Passed argument: record ID
    final recordId = ModalRoute.of(context)!.settings.arguments as int?;

    // TODO: Load nutrition record from Provider using recordId
    caloriesController.text = "250";
    mealTypeController.text = "Lunch";
    notesController.text = "Sample record";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Edit Nutrition")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: caloriesController,
                decoration: const InputDecoration(labelText: "Calories"),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: mealTypeController,
                decoration: const InputDecoration(labelText: "Meal Type"),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: notesController,
                decoration: const InputDecoration(labelText: "Notes"),
                maxLines: 3,
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  // TODO: Update provider
                  Navigator.pop(context);
                },
                child: const Text("Update"),
              )
            ],
          ),
        ),
      ),
    );
  }
}
