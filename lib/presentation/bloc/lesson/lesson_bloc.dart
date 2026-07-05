import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../domain/repositories/lesson_repository.dart';
import '../../../data/models/lesson_model.dart';

abstract class LessonEvent extends Equatable {
  const LessonEvent();
  @override
  List<Object?> get props => [];
}

class LoadLessons extends LessonEvent {
  final int languageId;
  const LoadLessons(this.languageId);
  @override
  List<Object?> get props => [languageId];
}

abstract class LessonState extends Equatable {
  const LessonState();
  @override
  List<Object?> get props => [];
}

class LessonInitial extends LessonState {}
class LessonLoading extends LessonState {}
class LessonsLoaded extends LessonState {
  final List<LessonModel> lessons;
  const LessonsLoaded(this.lessons);
  @override
  List<Object?> get props => [lessons];
}

class LessonError extends LessonState {
  final String message;
  const LessonError(this.message);
  @override
  List<Object?> get props => [message];
}

class LessonBloc extends Bloc<LessonEvent, LessonState> {
  final LessonRepository repository;

  LessonBloc(this.repository) : super(LessonInitial()) {
    on<LoadLessons>((event, emit) async {
      emit(LessonLoading());
      try {
        final lessons = await repository.getLessons(event.languageId);
        emit(LessonsLoaded(lessons));
      } catch (e) {
        emit(LessonError(e.toString()));
      }
    });
  }
}
