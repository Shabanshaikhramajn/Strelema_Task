class QuestionnaireModel {
  String id;
  String title;
  String description;
  List<QuestionModel> questions;

  QuestionnaireModel({
    required this.id,
    required this.title,
    required this.description,
    required this.questions,
  });

  factory QuestionnaireModel.fromJson(Map<String, dynamic> json) {
    return QuestionnaireModel(
      id: json["id"],
      title: json["title"],
      description: json["description"],
      questions: (json["questions"] as List)
          .map((e) => QuestionModel.fromJson(e))
          .toList(),
    );
  }
}

class QuestionModel {
  String question;
  List<String> options;
  String selectedAnswer;

  QuestionModel({
    required this.question,
    required this.options,
    this.selectedAnswer = "",
  });

  factory QuestionModel.fromJson(Map<String, dynamic> json) {
    return QuestionModel(
      question: json["question"],
      options: List<String>.from(json["options"]),
      selectedAnswer: "",
    );
  }
}