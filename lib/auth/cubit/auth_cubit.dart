import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../../services/firebase_service.dart';
import 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit() : super(const AuthInitial());

  Future<void> checkAuth() async {
    final u = FirebaseService.auth.currentUser;
    if (u != null) {
      emit(Authenticated(u));
    } else {
      emit(const Unauthenticated());
    }
  }

  Future<void> signIn(String email, String password) async {
    emit(const AuthLoading());
    try {
      final cred = await FirebaseService.auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      emit(Authenticated(cred.user!));
    } on FirebaseAuthException catch (e) {
      emit(AuthError(e.message ?? 'Sign in failed'));
      emit(const Unauthenticated());
    } catch (e) {
      emit(AuthError(e.toString()));
      emit(const Unauthenticated());
    }
  }

  Future<void> signUp(String name, String email, String password) async {
    emit(const AuthLoading());
    try {
      final cred = await FirebaseService.auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      final uid = cred.user!.uid;
      await FirebaseService.usersCol().doc(uid).set({
        'name': name,
        'email': email,
        'createdAt': DateTime.now().millisecondsSinceEpoch,
      });
      emit(Authenticated(cred.user!));
    } on FirebaseAuthException catch (e) {
      emit(AuthError(e.message ?? 'Sign up failed'));
      emit(const Unauthenticated());
    } catch (e) {
      emit(AuthError(e.toString()));
      emit(const Unauthenticated());
    }
  }

  Future<void> signOut() async {
    emit(const AuthLoading());
    await FirebaseService.auth.signOut();
    emit(const Unauthenticated());
  }
}
