import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../domain/repositories/quiz_repository.dart';
import '../../../data/models/quiz_model.dart';

// Events
abstract class QuizEvent extends Equatable {
  const QuizEvent();
  @override
  List<Object?> get props => [];
}

class LoadAllQuizzes extends QuizEvent {
  const LoadAllQuizzes();
}

class LoadQuizByLesson extends QuizEvent {
  final int lessonId;
  const LoadQuizByLesson(this.lessonId);
  @override
  List<Object?> get props => [lessonId];
}

class SubmitAnswer extends QuizEvent {
  final int answerIndex;
  const SubmitAnswer(this.answerIndex);
  @override
  List<Object?> get props => [answerIndex];
}

// States
abstract class QuizState extends Equatable {
  const QuizState();
  @override
  List<Object?> get props => [];
}

class QuizInitial extends QuizState {}
class QuizLoading extends QuizState {}

class QuizzesLoaded extends QuizState {
  final List<QuizModel> quizzes;
  const QuizzesLoaded(this.quizzes);
  @override
  List<Object?> get props => [quizzes];
}

class QuizLoaded extends QuizState {
  final QuizModel quiz;
  final List<QuestionModel> questions;
  final int currentQuestionIndex;
  final int score;
  final bool isFinished;

  const QuizLoaded({
    required this.quiz,
    required this.questions,
    this.currentQuestionIndex = 0,
    this.score = 0,
    this.isFinished = false,
  });

  @override
  List<Object?> get props => [quiz, questions, currentQuestionIndex, score, isFinished];
}

class QuizError extends QuizState {
  final String message;
  const QuizError(this.message);
  @override
  List<Object?> get props => [message];
}

// Bloc
class QuizBloc extends Bloc<QuizEvent, QuizState> {
  final QuizRepository repository;

  QuizBloc(this.repository) : super(QuizInitial()) {
    on<LoadAllQuizzes>((event, emit) async {
      emit(QuizLoading());
      try {
        final quizzes = await repository.getAllQuizzes();
        emit(QuizzesLoaded(quizzes));
      } catch (e) {
        emit(QuizError(e.toString()));
      }
    });

    on<LoadQuizByLesson>((event, emit) async {
      emit(QuizLoading());
      try {
        final quizzes = await repository.getQuizByLesson(event.lessonId);
        if (quizzes.isNotEmpty) {
          final quiz = quizzes.first;
          final questions = await repository.getQuizQuestions(quiz.id);
          emit(QuizLoaded(quiz: quiz, questions: questions));
        } else {
          emit(const QuizError("No quiz found for this lesson"));
        }
      } catch (e) {
        emit(QuizError(e.toString()));
      }
    });

    on<SubmitAnswer>((event, emit) async {
      if (state is QuizLoaded) {
        final s = state as QuizLoaded;
        if (s.currentQuestionIndex >= s.questions.length) return;
        
        final currentQuestion = s.questions[s.currentQuestionIndex];
        final isMatch = event.answerIndex == (currentQuestion.correctAnswer - 1);
        
        final newScore = isMatch ? s.score + 1 : s.score;
        final nextIndex = s.currentQuestionIndex + 1;
        final finished = nextIndex >= s.questions.length;

        if (finished) {
          try {
            await repository.submitQuizResult(s.quiz.id, newScore, s.questions.length);
          } catch (_) {}
        }

        emit(QuizLoaded(
          quiz: s.quiz,
          questions: s.questions,
          currentQuestionIndex: finished ? s.currentQuestionIndex : nextIndex,
          score: newScore,
          isFinished: finished,
        ));
      }
    });
  }
}
