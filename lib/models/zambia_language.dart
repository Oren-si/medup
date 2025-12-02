enum ZambiaLanguage {
  english,
  bemba,
  nyanja,
  tonga,
  lozi,
}

extension ZambiaLanguageExtension on ZambiaLanguage {
  String get label {
    switch (this) {
      case ZambiaLanguage.english:
        return "English";
      case ZambiaLanguage.bemba:
        return "Bemba";
      case ZambiaLanguage.nyanja:
        return "Nyanja";
      case ZambiaLanguage.tonga:
        return "Tonga";
      case ZambiaLanguage.lozi:
        return "Lozi";
    }
  }
}
