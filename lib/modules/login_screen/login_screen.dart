import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../appcubit/app_cubit.dart';
import '../../shared/style/Style Manager.dart';
import '../check_url_screen/check_url_screen.dart';
import '../forget_password/forget_password.dart';
import '../register_screen/register_screen.dart';
import 'cubit/cubit.dart';
import 'cubit/states.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});

  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => LoginCubit(),
      child: BlocConsumer<LoginCubit, LoginStates>(
        listener: (context, state) {
          if (state is LoginSuccessState) {
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (context) => StoreCheckScreen()),
                  (route) => false,
            );
          }
          if (state is LoginErrorState) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text("Login Failed: Check your credentials"),
                backgroundColor: Colors.red,
              ),
            );
          }
        },
        builder: (context, state) {
          var cubit = LoginCubit.get(context);
          var appCubit = AppCubit.get(context);
          bool isEng = appCubit.isEnglish;

          return Directionality(
            textDirection: isEng ? TextDirection.ltr : TextDirection.rtl,
            child: Scaffold(
              backgroundColor: StyleManager.lightBg,
              body: Form(
                key: formKey,
                child: Stack(
                  children: [
                    Positioned(
                      top: -100,
                      right: isEng ? -100 : null,
                      left: isEng ? null : -100,
                      child: CircleAvatar(
                        radius: 150,
                        backgroundColor: StyleManager.primaryGreen.withOpacity(0.05),
                      ),
                    ),
                    SafeArea(
                      child: Center(
                        child: SingleChildScrollView(
                          padding: const EdgeInsets.symmetric(horizontal: 40),
                          child: Column(
                            children: [
                              _buildLogo(),
                              const SizedBox(height: 50),
                              Text(
                                appCubit.getText("Welcome Back"),
                                style: StyleManager.getTextStyle(
                                  context: context,
                                  fontSize: 28,
                                  fontWeight: FontWeight.w700,
                                  color: StyleManager.darkGreen,
                                ),
                              ),
                              const SizedBox(height: 10),
                              Text(
                                appCubit.getText("Sign in to continue your secure journey"),
                                textAlign: TextAlign.center,
                                style: StyleManager.getTextStyle(
                                  context: context,
                                  fontSize: 14,
                                  color: Colors.grey,
                                ),
                              ),
                              const SizedBox(height: 50),

                              // حقل البريد
                              _buildPremiumInput(
                                context: context,
                                controller: emailController,
                                hint: appCubit.getText("Email Address"),
                                icon: Icons.alternate_email_rounded,
                              ),
                              const SizedBox(height: 25),

                              // حقل الباسورد
                              _buildPremiumInput(
                                context: context,
                                controller: passwordController,
                                hint: appCubit.getText("Password"),
                                icon: Icons.lock_outline_rounded,
                                isPassword: cubit.isPassword,
                                suffix: cubit.suffix,
                                suffixPressed: () => cubit.changePasswordVisibility(),
                              ),

                              // --- زر نسيان كلمة المرور الجديد ---
                              Align(
                                alignment: isEng ? Alignment.centerRight : Alignment.centerLeft,
                                child: TextButton(
                                  onPressed: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(builder: (context) => ForgetPasswordScreen()),
                                    );
                                  },
                                  child: Text(
                                    appCubit.getText("Forgot Password?"),
                                    style: const TextStyle(
                                      color: StyleManager.primaryGreen,
                                      fontWeight: FontWeight.w600,
                                      fontSize: 13,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 20),

                              // زر الدخول
                              state is LoginLoadingState
                                  ? const CircularProgressIndicator(color: StyleManager.primaryGreen)
                                  : GestureDetector(
                                onTap: () {
                                  if (formKey.currentState!.validate()) {
                                    cubit.userLogin(
                                      email: emailController.text,
                                      password: passwordController.text,
                                    );
                                  }
                                },
                                child: _buildLoginButton(appCubit.getText("SIGN IN")),
                              ),
                              const SizedBox(height: 40),

                              _buildFooter(context, appCubit),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  // --- Helper Widgets ---

  Widget _buildLogo() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: StyleManager.lightBg,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 20, offset: const Offset(5, 5)),
          const BoxShadow(color: Colors.white, blurRadius: 20, offset: Offset(-5, -5)),
        ],
      ),
      child: Image.asset('assets/logoo.png', height: 80),
    );
  }

  Widget _buildPremiumInput({
    required BuildContext context,
    required TextEditingController controller,
    required String hint,
    required IconData icon,
    bool isPassword = false,
    IconData? suffix,
    VoidCallback? suffixPressed,
  }) {
    bool isEng = AppCubit.get(context).isEnglish;
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 15, offset: const Offset(0, 10)),
        ],
      ),
      child: TextFormField(
        controller: controller,
        obscureText: isPassword,
        textAlign: isEng ? TextAlign.left : TextAlign.right,
        validator: (value) => value!.isEmpty ? "Required" : null,
        decoration: InputDecoration(
          hintText: hint,
          prefixIcon: Icon(icon, color: StyleManager.primaryGreen, size: 22),
          suffixIcon: suffix != null ? IconButton(icon: Icon(suffix, color: Colors.grey), onPressed: suffixPressed) : null,
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
        ),
      ),
    );
  }

  Widget _buildLoginButton(String text) {
    return Container(
      height: 60,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: const LinearGradient(colors: [Color(0xFF81C784), StyleManager.primaryGreen]),
        boxShadow: [
          BoxShadow(color: StyleManager.primaryGreen.withOpacity(0.3), blurRadius: 15, offset: const Offset(0, 8)),
        ],
      ),
      child: Center(
        child: Text(
          text,
          style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }

  Widget _buildFooter(BuildContext context, AppCubit appCubit) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(appCubit.getText("New member? "), style: const TextStyle(color: Colors.grey)),
        GestureDetector(
          onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => SignUpScreen())),
          child: Text(
            appCubit.getText("Join Ta'akad"),
            style: const TextStyle(color: StyleManager.darkGreen, fontWeight: FontWeight.bold),
          ),
        ),
      ],
    );
  }
}