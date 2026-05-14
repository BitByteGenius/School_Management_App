class FeeStructureModel {
  String? id;
  String classId;
  double tuitionFee;
  double examFee;
  double transportFee;
  double hostelFee;
  double libraryFee;
  double admissionFee;
  String planType;

  FeeStructureModel({
    this.id,
    required this.classId,
    required this.tuitionFee,
    required this.examFee,
    required this.transportFee,
    required this.hostelFee,
    required this.libraryFee,
    required this.admissionFee,
    required this.planType,
  });

  Map<String, dynamic> toMap() {
    return {
      "classId": classId,
      "tuitionFee": tuitionFee,
      "examFee": examFee,
      "transportFee": transportFee,
      "hostelFee": hostelFee,
      "libraryFee": libraryFee,
      "admissionFee": admissionFee,
      "planType": planType,
      "createdAt": DateTime.now(),
    };
  }
}