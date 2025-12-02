import 'package:flutter/material.dart';

class NutritionListScreen extends StatelessWidget {
  const NutritionListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Nutrition Records"),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.pushNamed(context, '/add-nutrition');
        },
        child: const Icon(Icons.add),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: 10, // later connect to provider
        itemBuilder: (ctx, i) {
          return Card(
            child: ListTile(
              title: Text("Record #$i"),
              subtitle: const Text("Calories • Meal Type • Notes"),
              trailing: IconButton(
                icon: const Icon(Icons.edit),
                onPressed: () {
                  Navigator.pushNamed(
                    context,
                    '/edit-nutrition',
                    arguments: i,
                  );
                },
              ),
            ),
          );
        },
      ),
    );
  }
}
