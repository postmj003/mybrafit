class ReviewModel {
  final String userType;
  final String size;
  final String text;
  final List<String> tags;

  ReviewModel({
    required this.userType,
    required this.size,
    required this.text,
    required this.tags,
  });
}
