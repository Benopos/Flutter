import '../../models/cat_model.dart';

abstract class PhotosState {}

class PhotosLoading extends PhotosState {}

class PhotosLoaded extends PhotosState {
  final List<CatImage> photos;
  PhotosLoaded(this.photos);
}

class PhotosError extends PhotosState {
  final String message;
  PhotosError(this.message);
}