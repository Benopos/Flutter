import 'package:flutter_bloc/flutter_bloc.dart';
import '../../db/db_provider.dart';
import 'history_state.dart';

class HistoryCubit extends Cubit<HistoryState> {
  HistoryCubit() : super(HistoryLoading());

  Future<void> loadHistory() async {
    emit(HistoryLoading());
    final data = await DBProvider.db.getAllBmi();
    emit(HistoryLoaded(data));
  }
}