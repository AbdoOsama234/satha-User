import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/constants/app_colors.dart';
import '../logic/auth_cubit.dart';
import '../logic/auth_state.dart';

class LoginView extends StatelessWidget {
  LoginView({super.key});

  final TextEditingController phoneController =
  TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: BlocConsumer<AuthCubit, AuthState>(
        listener: (context, state) {
          if (state is OtpSentState) {
            Navigator.pushNamed(context, "/otp");
          }

          if (state is AuthError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: Colors.redAccent,
              ),
            );
          }
        },
        builder: (context, state) {
          return SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    "أدخل رقم هاتفك",
                    style: TextStyle(fontSize: 20),
                  ),
                  const SizedBox(height: 20),
                  TextField(
                    controller: phoneController,
                    keyboardType: TextInputType.phone,
                    decoration: const InputDecoration(
                      hintText: "10xxxxxxxx",
                    ),
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: state is AuthLoading
                        ? null
                        : () {
                      final phone =
                      phoneController.text.trim();

                      if (phone.length < 10) {
                        ScaffoldMessenger.of(context)
                            .showSnackBar(
                          const SnackBar(
                            content: Text(
                                "رقم الهاتف غير صحيح"),
                          ),
                        );
                        return;
                      }

                      context
                          .read<AuthCubit>()
                          .sendOtp(phone);
                    },
                    child: state is AuthLoading
                        ? const CircularProgressIndicator(
                      color: Colors.white,
                    )
                        : const Text("إرسال الكود"),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
