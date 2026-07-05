import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../domain/repositories/vocabulary_repository.dart';
import '../../../data/models/vocabulary_model.dart';

abstract class VocabularyEvent extends Equatable {
  const VocabularyEvent();
  @override
  List<Object?> get props => [];
}

class LoadVocabulary extends VocabularyEvent {
  final int lessonId;
  final String category;
  const LoadVocabulary({required this.lessonId, this.category = 'All'});
  @override
  List<Object?> get props => [lessonId, category];
}

class SearchVocabulary extends VocabularyEvent {
  final String query;
  const SearchVocabulary(this.query);
  @override
  List<Object?> get props => [query];
}

class AddVocabularyItem extends VocabularyEvent {
  final int lessonId;
  final String word;
  final String meaning;
  const AddVocabularyItem({required this.lessonId, required this.word, required this.meaning});
  @override
  List<Object?> get props => [lessonId, word, meaning];
}

abstract class VocabularyState extends Equatable {
  const VocabularyState();
  @override
  List<Object?> get props => [];
}

class VocabularyInitial extends VocabularyState {}
class VocabularyLoading extends VocabularyState {}
class VocabularyLoaded extends VocabularyState {
  final List<VocabularyModel> vocabulary;
  final List<VocabularyModel> filteredVocabulary;
  final String selectedCategory;

  const VocabularyLoaded(this.vocabulary, {List<VocabularyModel>? filtered, this.selectedCategory = 'All'})
      : filteredVocabulary = filtered ?? vocabulary;

  @override
  List<Object?> get props => [vocabulary, filteredVocabulary, selectedCategory];
}

class VocabularyBloc extends Bloc<VocabularyEvent, VocabularyState> {
  final VocabularyRepository repository;

  VocabularyBloc(this.repository) : super(VocabularyInitial()) {
    on<LoadVocabulary>((event, emit) async {
      emit(VocabularyLoading());
      try {
        final vocabulary = await repository.getVocabByLesson(event.lessonId);
        emit(VocabularyLoaded(vocabulary, selectedCategory: event.category));
      } catch (_) {}
    });

    on<SearchVocabulary>((event, emit) {
      if (state is VocabularyLoaded) {
        final currentState = state as VocabularyLoaded;
        final filtered = currentState.vocabulary.where((v) {
          final query = event.query.toLowerCase();
          return v.word.toLowerCase().contains(query) || v.meaning.toLowerCase().contains(query);
        }).toList();
        emit(VocabularyLoaded(currentState.vocabulary, filtered: filtered, selectedCategory: currentState.selectedCategory));
      }
    });

    on<AddVocabularyItem>((event, emit) async {
      try {
        await repository.addVocab(event.lessonId, event.word, event.meaning);
        add(LoadVocabulary(lessonId: event.lessonId)); // Refresh
      } catch (_) {}
    });
  }
}
