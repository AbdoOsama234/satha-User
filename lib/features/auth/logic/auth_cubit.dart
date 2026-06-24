import 'package:flutter_bloc/flutter_bloc.dart';
import '../repository/auth_repository.dart';
import '../model/user_model.dart';
import 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final AuthRepository repository;

  AuthCubit(this.repository) : super(AuthInitial());

  String? _verificationId;

  void sendOtp(String phone) async {
    emit(AuthLoading());

    await repository.sendOtp(
      phone: phone,
      codeSent: (verificationId) {
        _verificationId = verificationId;
        emit(OtpSentState(verificationId));
      },
      onError: (error) {
        emit(AuthError(error));
      },
    );
  }

  void verifyOtp(String otp) async {
    if (_verificationId == null) {
      emit(AuthError("جلسة التحقق غير صالحة"));
      return;
    }

    emit(AuthLoading());

    try {
      final UserModel user =
      await repository.verifyOtp(
        verificationId: _verificationId!,
        smsCode: otp,
      );

      emit(AuthSuccess(user));
    } catch (e) {
      emit(AuthError("فشل التحقق من الكود"));
    }
  }

  void checkCurrentUser() {
    final user = repository.getCurrentUser();
    if (user != null) {
      emit(AuthSuccess(user));
    }
  }

  void logout() async {
    await repository.logout();
    emit(AuthInitial());
  }
}
