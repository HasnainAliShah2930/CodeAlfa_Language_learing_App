import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:dio/dio.dart';
import '../../../domain/repositories/auth_repository.dart';
import 'auth_event.dart';
import 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthRepository authRepository;

  AuthBloc({required this.authRepository}) : super(AuthInitial()) {
    on<AuthCheckStatus>((event, emit) async {
      try {
        final isLoggedIn = await authRepository.isLoggedIn();
        if (isLoggedIn) {
          final user = await authRepository.getProfile();
          emit(AuthAuthenticated(user));
        } else {
          emit(AuthUnauthenticated());
        }
      } catch (e) {
        if (e is DioException && e.response?.statusCode == 401) {
          await authRepository.logout();
        }
        emit(AuthUnauthenticated());
      }
    });

    on<AuthLoginRequested>((event, emit) async {
      emit(AuthLoading());
      try {
        await authRepository.login(event.email, event.password);
        final user = await authRepository.getProfile();
        emit(AuthAuthenticated(user));
      } catch (e) {
        String errorMessage = _handleDioError(e);
        emit(AuthError(errorMessage));
      }
    });

    on<AuthRegisterRequested>((event, emit) async {
      emit(AuthLoading());
      try {
        await authRepository.register(event.name, event.email, event.password);
        emit(AuthUnauthenticated()); // Go to login after register
      } catch (e) {
        String errorMessage = _handleDioError(e);
        emit(AuthError(errorMessage));
      }
    });

    on<AuthUpdateProfileRequested>((event, emit) async {
      final currentState = state;
      if (currentState is AuthAuthenticated) {
        emit(AuthLoading());
        try {
          final updatedUser = await authRepository.updateProfile(
            name: event.name,
            email: event.email,
            password: event.password,
            profileImage: event.profileImage,
          );
          emit(AuthAuthenticated(updatedUser));
        } catch (e) {
          // Revert to current user on error
          emit(AuthAuthenticated(currentState.user));
        }
      }
    });

    on<AuthLogoutRequested>((event, emit) async {
      await authRepository.logout();
      emit(AuthUnauthenticated());
    });
  }

  String _handleDioError(dynamic e) {
    if (e is DioException) {
      switch (e.type) {
        case DioExceptionType.connectionTimeout:
        case DioExceptionType.sendTimeout:
        case DioExceptionType.receiveTimeout:
          return "Connection timed out. Please check your Server IP in AppConstants.";
        case DioExceptionType.badResponse:
          final responseData = e.response?.data;
          String msg = "Server Error: ${e.response?.statusCode}";
          if (responseData is Map) {
            msg += ". ${responseData['message'] ?? responseData['error'] ?? ''}";
          } else if (responseData is String) {
            msg += ". $responseData";
          }
          return msg;
        case DioExceptionType.connectionError:
          return "Connection Error. Is your backend server running and reachable?";
        default:
          return "Network Error. Please check your Wi-Fi and Server settings.";
      }
    }
    if (e is Exception) {
      return e.toString().replaceAll("Exception: ", "");
    }
    return e.toString();
  }
}
