import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../data/repositories/settings_repository_impl.dart';
import '../../../domain/repositories/auth_repository.dart';

abstract class SplashEvent extends Equatable {
  const SplashEvent();
  @override
  List<Object?> get props => [];
}

class InitializeApp extends SplashEvent {}

abstract class SplashState extends Equatable {
  const SplashState();
  @override
  List<Object?> get props => [];
}

class SplashInitial extends SplashState {}
class NavigateToOnboarding extends SplashState {}
class NavigateToLogin extends SplashState {}
class NavigateToHome extends SplashState {}

class SplashBloc extends Bloc<SplashEvent, SplashState> {
  final SettingsRepository settingsRepository;
  final AuthRepository authRepository;

  SplashBloc({
    required this.settingsRepository,
    required this.authRepository,
  }) : super(SplashInitial()) {
    on<InitializeApp>((event, emit) async {
      await Future.delayed(const Duration(seconds: 3));
      
      if (!settingsRepository.isOnboardingCompleted()) {
        emit(NavigateToOnboarding());
        return;
      }

      final loggedIn = await authRepository.isLoggedIn();
      if (loggedIn) {
        try {
          // Verify session by fetching profile
          await authRepository.getProfile();
          emit(NavigateToHome());
        } catch (e) {
          // If profile fetch fails (e.g. 401), go to login
          await authRepository.logout();
          emit(NavigateToLogin());
        }
      } else {
        emit(NavigateToLogin());
      }
    });
  }
}
