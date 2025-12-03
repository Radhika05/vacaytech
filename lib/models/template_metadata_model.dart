class TemplateMetadataResponse {
  final List<TemplateItem> templates;

  TemplateMetadataResponse({required this.templates});

  factory TemplateMetadataResponse.fromJson(Map<String, dynamic> json) {
    return TemplateMetadataResponse(
      templates: (json['templates'] as List)
          .map((e) => TemplateItem.fromJson(e))
          .toList(),
    );
  }
}

class TemplateItem {
  final String templateName;
  final String templateQualifier;
  final String templateType;
  final String theme;
  final List<TemplateInner> templates;

  TemplateItem({
    required this.templateName,
    required this.templateQualifier,
    required this.templateType,
    required this.theme,
    required this.templates,
  });

  factory TemplateItem.fromJson(Map<String, dynamic> json) {
    return TemplateItem(
      templateName: json['templateName'],
      templateQualifier: json['templateQualifier'],
      templateType: json['templateType'],
      theme: json['theme'],
      templates: (json['templates'] as List)
          .map((e) => TemplateInner.fromJson(e))
          .toList(),
    );
  }
}

class TemplateInner {
  final String creationDate;
  final String itineraryId;

  TemplateInner({
    required this.creationDate,
    required this.itineraryId,
  });

  factory TemplateInner.fromJson(Map<String, dynamic> json) {
    return TemplateInner(
      creationDate: json['creationDate'],
      itineraryId: json['itineraryId'],
    );
  }
}
