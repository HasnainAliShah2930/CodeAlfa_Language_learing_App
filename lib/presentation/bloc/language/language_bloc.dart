import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../domain/repositories/language_repository.dart';
import '../../../data/models/language_model.dart';
import '../../../data/repositories/settings_repository_impl.dart';

abstract class LanguageEvent extends Equatable {
  const LanguageEvent();
  @override
  List<Object?> get props => [];
}

class LoadLanguages extends LanguageEvent {}
class SelectLanguage extends LanguageEvent {
  final int id;
  const SelectLanguage(this.id);
  @override
  List<Object?> get props => [id];
}

abstract class LanguageState extends Equatable {
  const LanguageState();
  @override
  List<Object?> get props => [];
}

class LanguageInitial extends LanguageState {}
class LanguageLoading extends LanguageState {}
class LanguagesLoaded extends LanguageState {
  final List<LanguageModel> languages;
  final int selectedId;
  const LanguagesLoaded(this.languages, {required this.selectedId});
  @override
  List<Object?> get props => [languages, selectedId];
}
class LanguageError extends LanguageState {
  final String message;
  const LanguageError(this.message);
  @override
  List<Object?> get props => [message];
}

class LanguageBloc extends Bloc<LanguageEvent, LanguageState> {
  final LanguageRepository repository;
  final SettingsRepository settingsRepository;

  LanguageBloc({required this.repository, required this.settingsRepository}) : super(LanguageInitial()) {
    on<LoadLanguages>((event, emit) async {
      emit(LanguageLoading());
      try {
        final languages = await repository.getLanguages();
        final selectedId = settingsRepository.getSelectedLanguageId();
        emit(LanguagesLoaded(languages, selectedId: selectedId));
      } catch (e) {
        emit(LanguageError(e.toString()));
      }
    });

    on<SelectLanguage>((event, emit) async {
      await settingsRepository.setSelectedLanguageId(event.id);
      if (state is LanguagesLoaded) {
        final current = state as LanguagesLoaded;
        emit(LanguagesLoaded(current.languages, selectedId: event.id));
      }
    });
  }
}
