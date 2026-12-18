import 'package:flutter/material.dart';
class MainScreenInitial extends MainScreenState {}
class MainScreenCalculated extends MainScreenState {
  final double bmi;
  final String verdict;
  final Color color;

  MainScreenCalculated({
    required this.bmi,
    required this.verdict,
    required this.color,
  });
}

abstract class MainScreenState {}