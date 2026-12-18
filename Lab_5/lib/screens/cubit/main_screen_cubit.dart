import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../db/db_provider.dart';
import 'main_screen_state.dart';

class MainScreenCubit extends Cubit<MainScreenState> {
  MainScreenCubit() : super(MainScreenInitial());

  Future<void> calculateBmi(double weight, double height) async {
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

    await DBProvider.db.addBmi({
      'weight': weight,
      'height': height,
      'bmi': bmi,
      'verdict': verdict,
      'date': DateTime.now().toIso8601String(),
    });

    final prefs = await SharedPreferences.getInstance();
    await prefs.setDouble('last_bmi', bmi);
    await prefs.setString('last_verdict', verdict);
    await prefs.setInt('calc_count', (prefs.getInt('calc_count') ?? 0) + 1);

    emit(MainScreenCalculated(bmi: bmi, verdict: verdict, color: color));
  }

  void reset() {
    emit(MainScreenInitial());
  }
}