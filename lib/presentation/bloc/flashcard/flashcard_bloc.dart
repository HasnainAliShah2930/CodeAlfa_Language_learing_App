import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../data/models/flashcard_model.dart';
import '../../../data/repositories/flashcard_repository_impl.dart';

abstract class FlashcardEvent extends Equatable {
  const FlashcardEvent();
  @override
  List<Object?> get props => [];
}

class LoadFlashcards extends FlashcardEvent {
  final String lessonId;
  const LoadFlashcards(this.lessonId);
  @override
  List<Object?> get props => [lessonId];
}

class AddFlashcard extends FlashcardEvent {
  final FlashcardModel flashcard;
  const AddFlashcard(this.flashcard);
  @override
  List<Object?> get props => [flashcard];
}

abstract class FlashcardState extends Equatable {
  const FlashcardState();
  @override
  List<Object?> get props => [];
}

class FlashcardInitial extends FlashcardState {}
class FlashcardLoading extends FlashcardState {}
class FlashcardsLoaded extends FlashcardState {
  final List<FlashcardModel> flashcards;
  const FlashcardsLoaded(this.flashcards);
  @override
  List<Object?> get props => [flashcards];
}

class FlashcardBloc extends Bloc<FlashcardEvent, FlashcardState> {
  final FlashcardRepository repository;

  FlashcardBloc(this.repository) : super(FlashcardInitial()) {
    on<LoadFlashcards>((event, emit) async {
      emit(FlashcardLoading());
      final flashcards = await repository.getFlashcards(event.lessonId);
      emit(FlashcardsLoaded(flashcards));
    });

    on<AddFlashcard>((event, emit) async {
      await repository.addFlashcard(event.flashcard);
      // Reload flashcards for the lesson
      final flashcards = await repository.getFlashcards(event.flashcard.lessonId);
      emit(FlashcardsLoaded(flashcards));
    });
  }
}
