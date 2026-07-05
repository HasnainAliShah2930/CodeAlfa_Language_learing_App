import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../data/models/progress_model.dart';
import '../../../domain/repositories/progress_repository.dart';

abstract class ProgressEvent extends Equatable {
  const ProgressEvent();
  @override
  List<Object?> get props => [];
}

class LoadProgress extends ProgressEvent {
  final int userId;
  const LoadProgress(this.userId);
  @override
  List<Object?> get props => [userId];
}

abstract class ProgressState extends Equatable {
  const ProgressState();
  @override
  List<Object?> get props => [];
}

class ProgressInitial extends ProgressState {}
class ProgressLoading extends ProgressState {}
class ProgressLoaded extends ProgressState {
  final ProgressModel progress;
  const ProgressLoaded(this.progress);
  @override
  List<Object?> get props => [progress];
}

class ProgressError extends ProgressState {
  final String message;
  const ProgressError(this.message);
  @override
  List<Object?> get props => [message];
}

class ProgressBloc extends Bloc<ProgressEvent, ProgressState> {
  final ProgressRepository repository;

  ProgressBloc(this.repository) : super(ProgressInitial()) {
    on<LoadProgress>((event, emit) async {
      emit(ProgressLoading());
      try {
        final stats = await repository.getDashboardStats(event.userId);
        emit(ProgressLoaded(ProgressModel.fromJson(stats)));
      } catch (e) {
        emit(ProgressError(e.toString()));
      }
    });
  }
}
