class ScheduleModel {
  final String className;
  final String subjectId;
  final int period;

  ScheduleModel({
    required this.className,
    required this.subjectId,
    required this.period,
  });

  Map<String, dynamic> toMap() {
    return {
      "class": className,
      "subjectId": subjectId,
      "period": period,
    };
  }

  factory ScheduleModel.fromMap(Map<String, dynamic> map) {
    return ScheduleModel(
      className: map["class"],
      subjectId: map["subjectId"],
      period: map["period"],
    );
  }
}