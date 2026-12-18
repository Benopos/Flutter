import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'main_screen_state.dart';

class MainScreenCubit extends Cubit<MainScreenState> {
  MainScreenCubit() : super(MainScreenInitial());

  void calculateBmi(double weight, double height) {
    double heightInMeters = height / 100;
    double bmi = weight / (heightInMeters * heightInMeters);
    
    String verdict;
    Color color;

    if (bmi < 18.5) {
      verdict = 'Недостаточная масса тела';
      color = Colors.orange;
    } else if (bmi >= 18.5 && bmi < 25) {
      verdict = 'Норма';
      color = Colors.green;
    } else if (bmi >= 25 && bmi < 30) {
      verdict = 'Избыточная масса тела';
      color = Colors.orange;
    } else {
      verdict = 'Ожирение';
      color = Colors.red;
    }

    emit(MainScreenCalculated(bmi: bmi, verdict: verdict, color: color));
  }

  void reset() {
    emit(MainScreenInitial());
  }
}