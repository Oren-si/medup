import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../providers/content_provider.dart';
import '../../../models/nutrition_tip.dart';

class NutritionListTab extends StatelessWidget {
  const NutritionListTab({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ContentProvider>(context);
    final List<NutritionTip> items = provider.nutritionTips;

    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: items.length,
        itemBuilder: (_, i) {
          final n = items[i];

          return Card(
            color: const Color(0xFF1E1E1E),
            child: ListTile(
              title: Text(n.foodName, style: const TextStyle(color: Colors.white)),
              subtitle: Text(n.description, style: const TextStyle(color: Colors.white70)),
              trailing: PopupMenuButton(
                icon: const Icon(Icons.more_vert, color: Colors.white),
                color: Colors.black,
                itemBuilder: (_) => [
                  PopupMenuItem(
                    child: const Text("Edit", style: TextStyle(color: Colors.white)),
                    onTap: () {
                      Future.delayed(
                        Duration.zero,
                        () => Navigator.pushNamed(context, '/edit-nutrition', arguments: n),
                      );
                    },
                  ),
                  PopupMenuItem(
                    child: const Text("Delete", style: TextStyle(color: Colors.redAccent)),
                    onTap: () {
                      provider.deleteNutrition(n.id);
                    },
                  ),
                ],
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.tealAccent,
        onPressed: () => Navigator.pushNamed(context, '/add-nutrition'),
        child: const Icon(Icons.add, color: Colors.black),
      ),
    );
  }
}
