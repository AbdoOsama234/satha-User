import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/constants/app_colors.dart';
import '../logic/auth_cubit.dart';
import '../logic/auth_state.dart';

class OtpView extends StatelessWidget {
  OtpView({super.key});

  final TextEditingController otpController =
  TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: AppBar(
        title: const Text("التحقق من الرمز"),
      ),
      body: BlocConsumer<AuthCubit, AuthState>(
        listener: (context, state) {
          if (state is AuthSuccess) {
            Navigator.pushReplacementNamed(context, "/home");
          }

          if (state is AuthError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
              ),
            );
          }
        },
        builder: (context, state) {
          return Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                TextField(
                  controller: otpController,
                  keyboardType: TextInputType.number,
                  textAlign: TextAlign.center,
                  decoration: const InputDecoration(
                    hintText: "------",
                  ),
                ),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: state is AuthLoading
                      ? null
                      : () {
                    final otp =
                    otpController.text.trim();

                    if (otp.length < 6) {
                      ScaffoldMessenger.of(context)
                          .showSnackBar(
                        const SnackBar(
                          content: Text(
                              "كود غير صحيح"),
                        ),
                      );
                      return;
                    }

                    context
                        .read<AuthCubit>()
                        .verifyOtp(otp);
                  },
                  child: state is AuthLoading
                      ? const CircularProgressIndicator(
                    color: Colors.white,
                  )
                      : const Text("تحقق الآن"),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
