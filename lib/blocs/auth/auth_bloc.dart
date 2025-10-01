import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:formz/formz.dart';
import '../../models/auth_request.dart';
import '../../services/auth_service.dart';
import 'auth_event.dart';
import 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthService _authService;

  AuthBloc({AuthService? authService})
      : _authService = authService ?? AuthService(),
        super(const AuthState()) {
    on<AuthEmailChanged>(_onEmailChanged);
    on<AuthPasswordChanged>(_onPasswordChanged);
    on<AuthSignInSubmitted>(_onSignInSubmitted);
    on<AuthSignUpSubmitted>(_onSignUpSubmitted);
    on<AuthSignOutRequested>(_onSignOutRequested);
    on<AuthStatusChanged>(_onStatusChanged);
    on<AuthCheckRequested>(_onAuthCheckRequested);
  }

  void _onEmailChanged(AuthEmailChanged event, Emitter<AuthState> emit) {
    final email = Email.dirty(event.email);
    emit(state.copyWith(
      email: email,
      formStatus: FormzSubmissionStatus.initial,
      errorMessage: null,
    ));
  }

  void _onPasswordChanged(AuthPasswordChanged event, Emitter<AuthState> emit) {
    final password = Password.dirty(event.password);
    emit(state.copyWith(
      password: password,
      formStatus: FormzSubmissionStatus.initial,
      errorMessage: null,
    ));
  }

  Future<void> _onSignInSubmitted(
    AuthSignInSubmitted event,
    Emitter<AuthState> emit,
  ) async {
    if (!state.isValid) return;

    emit(state.copyWith(formStatus: FormzSubmissionStatus.inProgress));

    try {
      final request = SignInRequest(
        email: state.email.value,
        password: state.password.value,
      );

      final user = await _authService.signIn(request);

      emit(state.copyWith(
        status: AuthStatus.authenticated,
        user: user,
        formStatus: FormzSubmissionStatus.success,
        errorMessage: null,
      ));
    } catch (error) {
      emit(state.copyWith(
        status: AuthStatus.unauthenticated,
        formStatus: FormzSubmissionStatus.failure,
        errorMessage: error.toString().replaceFirst('Exception: ', ''),
      ));
    }
  }

  Future<void> _onSignUpSubmitted(
    AuthSignUpSubmitted event,
    Emitter<AuthState> emit,
  ) async {
    if (!state.isValid) return;

    emit(state.copyWith(formStatus: FormzSubmissionStatus.inProgress));

    try {
      final request = SignUpRequest(
        name: 'User', // You might want to add a name field to the form
        email: state.email.value,
        password: state.password.value,
      );

      final user = await _authService.signUp(request);

      emit(state.copyWith(
        status: AuthStatus.authenticated,
        user: user,
        formStatus: FormzSubmissionStatus.success,
        errorMessage: null,
      ));
    } catch (error) {
      emit(state.copyWith(
        status: AuthStatus.unauthenticated,
        formStatus: FormzSubmissionStatus.failure,
        errorMessage: error.toString().replaceFirst('Exception: ', ''),
      ));
    }
  }

  Future<void> _onSignOutRequested(
    AuthSignOutRequested event,
    Emitter<AuthState> emit,
  ) async {
    await _authService.signOut();
    emit(state.copyWith(
      status: AuthStatus.unauthenticated,
      user: null,
      errorMessage: null,
    ));
  }

  void _onStatusChanged(AuthStatusChanged event, Emitter<AuthState> emit) {
    emit(state.copyWith(
      status: event.isAuthenticated
          ? AuthStatus.authenticated
          : AuthStatus.unauthenticated,
    ));
  }

  Future<void> _onAuthCheckRequested(
    AuthCheckRequested event,
    Emitter<AuthState> emit,
  ) async {
    try {
      final user = await _authService.getCurrentUser();
      if (user != null) {
        emit(state.copyWith(
          status: AuthStatus.authenticated,
          user: user,
          errorMessage: null,
        ));
      } else {
        emit(state.copyWith(
          status: AuthStatus.unauthenticated,
          user: null,
          errorMessage: null,
        ));
      }
    } catch (error) {
      emit(state.copyWith(
        status: AuthStatus.unauthenticated,
        user: null,
        errorMessage: null,
      ));
    }
  }
}
