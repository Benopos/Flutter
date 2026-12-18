import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'cubit/photos_cubit.dart';
import 'cubit/photos_state.dart';

class PhotosScreen extends StatelessWidget {
  const PhotosScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Котики (The Cat API)'),
        backgroundColor: Colors.blue,
      ),
      body: BlocProvider(
        create: (context) => PhotosCubit()..loadPhotos(),
        child: BlocBuilder<PhotosCubit, PhotosState>(
          builder: (context, state) {
            if (state is PhotosLoading) {
              return const Center(child: CircularProgressIndicator());
            }
            if (state is PhotosError) {
              return Center(child: Text('Ошибка: ${state.message}'));
            }
            if (state is PhotosLoaded) {
              if (state.photos.isEmpty) {
                return const Center(child: Text('Нет данных'));
              }
              return ListView.builder(
                itemCount: state.photos.length,
                itemBuilder: (context, index) {
                  final cat = state.photos[index];
                  return Card(
                    margin: const EdgeInsets.all(8),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Image.network(
                          cat.url ?? '',
                          height: 200,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => const SizedBox(
                            height: 200,
                            child: Center(child: Text('Не удалось загрузить')),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8),
                          child: Text(
                            'ID: ${cat.id ?? '—'} (${cat.width}×${cat.height})',
                            style: const TextStyle(fontSize: 12),
                          ),
                        ),
                      ],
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