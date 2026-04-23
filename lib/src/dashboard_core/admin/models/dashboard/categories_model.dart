import 'package:flutter/material.dart';

class DashboardCategoriesModel {
  final String title;
  final String heading;
  final String subHeading;
  final VoidCallback? onPress;

  DashboardCategoriesModel({
    required this.title,
    required this.heading,
    required this.subHeading,
    this.onPress,
  });

  static List<DashboardCategoriesModel> list = [
    DashboardCategoriesModel(
      title: "JS",
      heading: "JavaScript",
      subHeading: "10 Lessons",
    ),
    DashboardCategoriesModel(
      title: "F",
      heading: "Flutter",
      subHeading: "11 Lessons",
    ),
    DashboardCategoriesModel(
      title: "K",
      heading: "Kotlin",
      subHeading: "8 Lessons",
    ),
    DashboardCategoriesModel(
      title: "H",
      heading: "HTML",
      subHeading: "8 Lessons",
    ),
    DashboardCategoriesModel(
      title: "P",
      heading: "Python",
      subHeading: "100 Lessons",
    ),
  ];
}