import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../data/models/achievement_model.dart';
import '../../../domain/repositories/achievement_repository.dart';

abstract class AchievementEvent extends Equatable {
  const AchievementEvent();
  @override
  List<Object?> get props => [];
}

class LoadAchievements extends AchievementEvent {
  final int userId;
  const LoadAchievements(this.userId);
  @override
  List<Object?> get props => [userId];
}

abstract class AchievementState extends Equatable {
  const AchievementState();
  @override
  List<Object?> get props => [];
}

class AchievementInitial extends AchievementState {}
class AchievementLoading extends AchievementState {}
class AchievementsLoaded extends AchievementState {
  final List<AchievementModel> allAchievements;
  final List<AchievementModel> userAchievements;
  const AchievementsLoaded(this.allAchievements, this.userAchievements);
  @override
  List<Object?> get props => [allAchievements, userAchievements];
}
class AchievementError extends AchievementState {
  final String message;
  const AchievementError(this.message);
  @override
  List<Object?> get props => [message];
}

class AchievementBloc extends Bloc<AchievementEvent, AchievementState> {
  final AchievementRepository repository;

  AchievementBloc(this.repository) : super(AchievementInitial()) {
    on<LoadAchievements>((event, emit) async {
      emit(AchievementLoading());
      try {
        final all = await repository.getAllAchievements();
        final user = await repository.getUserAchievements(event.userId);
        emit(AchievementsLoaded(all, user));
      } catch (e) {
        emit(AchievementError(e.toString()));
      }
    });
  }
}
