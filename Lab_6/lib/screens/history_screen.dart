import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../db/db_provider.dart';
import 'cubit/history_cubit.dart';
import 'cubit/history_state.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('История расчётов'),
        backgroundColor: Colors.blue,
      ),
      body: BlocProvider(
        create: (context) => HistoryCubit()..loadHistory(),
        child: BlocBuilder<HistoryCubit, HistoryState>(
          builder: (context, state) {
            if (state is HistoryLoading) {
              return const Center(child: CircularProgressIndicator());
            }
            if (state is HistoryLoaded) {
              if (state.records.isEmpty) {
                return const Center(child: Text('Пока нет записей'));
              }
              return ListView.builder(
                itemCount: state.records.length,
                itemBuilder: (context, index) {
                  final r = state.records[index];
                  return ListTile(
                    title: Text('ИМТ: ${(r['bmi'] as num).toStringAsFixed(2)}'),
                    subtitle: Text(
                      'Вес: ${r['weight']} кг, Рост: ${r['height']} см\n'
                      '${r['verdict']}',
                    ),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () async {
                        await DBProvider.db.deleteBmi(r['id'] as int);
                        if (context.mounted) {
                          context.read<HistoryCubit>().loadHistory();
                        }
                      },
                    ),
                  );
                },
              );
            }
            return const SizedBox();
          },
        ),
      ),
    );
  }
}