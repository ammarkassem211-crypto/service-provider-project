class PageModel {
  final int id;
  final String title;
  final String content;

  PageModel({
    required this.id,
    required this.title,
    required this.content,
  });

  factory PageModel.fromJson(Map<String, dynamic> json) {
    return PageModel(
      id: json['id'],
      title: json['title'],
      content: json['content'] ?? '',
    );
  }

  List<String> get links {
    final regExp = RegExp(r'href="([^"]+)"');
    return regExp
        .allMatches(content)
        .map((e) => e.group(1)!)
        .toList();
  }

  List<String> get phones {
    final regExp = RegExp(r'\+?\d[\d\s]{6,}');
    return regExp
        .allMatches(content)
        .map((e) => e.group(0)!)
        .toList();
  }
  
  String get plainText {
    return content.replaceAll(RegExp(r'<[^>]*>'), '');
  }
}
