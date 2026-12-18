import 'package:flutter_bloc/flutter_bloc.dart';
import '../../services/nasa_service.dart';
import 'photos_state.dart';

class PhotosCubit extends Cubit<PhotosState> {
  PhotosCubit() : super(PhotosLoading());

  Future<void> loadPhotos() async {
    emit(PhotosLoading());
    try {
      final photos = await NasaService().fetchPhotos();
      emit(PhotosLoaded(photos));
    } catch (e) {
      emit(PhotosError(e.toString()));
    }
  }
}