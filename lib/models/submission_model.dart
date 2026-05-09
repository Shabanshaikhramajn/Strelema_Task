class SubmissionModel {
  String questionnaireId;
  List<AnswerModel> answers;
  double latitude;
  double longitude;
  String submittedAt;

  SubmissionModel({
    required this.questionnaireId,
    required this.answers,
    required this.latitude,
    required this.longitude,
    required this.submittedAt,
  });

  Map<String, dynamic> toJson() {
    return {
      "questionnaireId": questionnaireId,
      "answers": answers.map((e) => e.toJson()).toList(),
      "latitude": latitude,
      "longitude": longitude,
      "submittedAt": submittedAt,
    };
  }
}

class AnswerModel {
  String question;
  String selected;

  AnswerModel({required this.question, required this.selected});

  Map<String, dynamic> toJson() {
    return {
      "question": question,
      "selected": selected,
    };
  }
}