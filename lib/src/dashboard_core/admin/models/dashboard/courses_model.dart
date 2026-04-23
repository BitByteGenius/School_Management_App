 
 import 'package:flutter/material.dart';

class DashboardCoursesModel {
  final String title;
  final String heading;
  final String subHeading;
  final VoidCallback? onPress;

  DashboardCoursesModel({
    required this.title,
    required this.heading,
    required this.subHeading,
    this.onPress,
  });

  static List<DashboardCoursesModel> list = [
    DashboardCoursesModel(
      title: "Flutter Programing",
      heading:"3 Section",
      subHeading: "Programing Language",
    ),
    DashboardCoursesModel(
      title: "HTML Programing",
      heading: "5 Section",
      subHeading: "Programing Language",
    ),
    DashboardCoursesModel(
      title: "Kotlin Programing",
      heading: "9 Section",
      subHeading: "Programing Language",
    ),
    DashboardCoursesModel(
      title: "C++ Programing",
      heading: "8 Section",
      subHeading: "Programing Language",
    ),
    DashboardCoursesModel(
      title: "Python Programing",
      heading: "12 Section",
      subHeading: "Machine Language",
    ),
  ];
}