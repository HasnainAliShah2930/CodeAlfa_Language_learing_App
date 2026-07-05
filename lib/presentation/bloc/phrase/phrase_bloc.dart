import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../data/models/phrase_model.dart';
import '../../../domain/repositories/phrase_repository.dart';

abstract class PhraseEvent extends Equatable {
  const PhraseEvent();
  @override
  List<Object?> get props => [];
}

class LoadPhrases extends PhraseEvent {
  final int languageId;
  const LoadPhrases(this.languageId);
  @override
  List<Object?> get props => [languageId];
}

abstract class PhraseState extends Equatable {
  const PhraseState();
  @override
  List<Object?> get props => [];
}

class PhraseInitial extends PhraseState {}
class PhraseLoading extends PhraseState {}
class PhrasesLoaded extends PhraseState {
  final List<PhraseModel> phrases;
  const PhrasesLoaded(this.phrases);
  @override
  List<Object?> get props => [phrases];
}
class PhraseError extends PhraseState {
  final String message;
  const PhraseError(this.message);
  @override
  List<Object?> get props => [message];
}

class PhraseBloc extends Bloc<PhraseEvent, PhraseState> {
  final PhraseRepository repository;

  PhraseBloc(this.repository) : super(PhraseInitial()) {
    on<LoadPhrases>((event, emit) async {
      emit(PhraseLoading());
      try {
        final phrases = await repository.getPhrases(event.languageId);
        if (phrases.isNotEmpty) {
          emit(PhrasesLoaded(phrases));
        } else {
          emit(const PhraseError("No phrases found for this language"));
        }
      } catch (e) {
        emit(PhraseError(e.toString()));
      }
    });
  }
}
