import 'package:medup_art_app/models/zambia_language.dart';

class EducationContent {
  final String id;
  final ZambiaLanguage language;
  final String title;
  final String body;

  EducationContent({
    required this.id,
    required this.language,
    required this.title,
    required this.body,
  });

  EducationContent copyWith({
    String? id,
    ZambiaLanguage? language,
    String? title,
    String? body,
  }) {
    return EducationContent(
      id: id ?? this.id,
      language: language ?? this.language,
      title: title ?? this.title,
      body: body ?? this.body,
    );
  }
}
