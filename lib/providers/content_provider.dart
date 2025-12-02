import 'package:flutter/foundation.dart';
import 'package:uuid/uuid.dart';

import '../models/content.dart';
import '../models/nutrition_tip.dart';
import '../models/zambia_language.dart';

class ContentProvider with ChangeNotifier {
  // -------------------------
  // EDUCATION CONTENT
  // -------------------------
  final List<EducationContent> _education = [];

  List<EducationContent> educationByLanguage(ZambiaLanguage lang) {
    return _education.where((e) => e.language == lang).toList();
  }

  void addEducation({
    required ZambiaLanguage language,
    required String title,
    required String body,
  }) {
    _education.add(EducationContent(
      id: const Uuid().v4(),
      language: language,
      title: title,
      body: body,
    ));
    notifyListeners();
  }

  void updateEducation({
    required String id,
    String? title,
    String? body,
  }) {
    final index = _education.indexWhere((e) => e.id == id);
    if (index == -1) return;

    final old = _education[index];

    _education[index] = old.copyWith(
      title: title ?? old.title,
      body: body ?? old.body,
    );
    notifyListeners();
  }

  void deleteEducation(String id) {
    _education.removeWhere((e) => e.id == id);
    notifyListeners();
  }

  // -------------------------
  // NUTRITION TIPS
  // -------------------------
  final List<NutritionTip> _nutrition = [];

  List<NutritionTip> get nutritionTips => [..._nutrition];

  void addNutrition({
    required String foodName,
    required String description,
  }) {
    _nutrition.add(
      NutritionTip(
        id: const Uuid().v4(),
        foodName: foodName,
        description: description,
      ),
    );
    notifyListeners();
  }

  void updateNutrition({
    required String id,
    String? foodName,
    String? description,
  }) {
    final index = _nutrition.indexWhere((n) => n.id == id);
    if (index == -1) return;

    final old = _nutrition[index];

    _nutrition[index] = old.copyWith(
      foodName: foodName ?? old.foodName,
      description: description ?? old.description,
    );

    notifyListeners();
  }

  void deleteNutrition(String id) {
    _nutrition.removeWhere((n) => n.id == id);
    notifyListeners();
  }
}
