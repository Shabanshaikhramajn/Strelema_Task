class QuestionModel {
  final String question;
  final List<String> options;
  int? selectedIndex;

  QuestionModel({
    required this.question,
    required this.options,
    this.selectedIndex,
  });
}