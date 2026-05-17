import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../appcubit/app_cubit.dart'; // الكوبيت العام للغات
import 'cubit/cubit.dart';
import '../../shared/style/Style Manager.dart';
import 'cubit/states.dart';

class SignUpScreen extends StatelessWidget {
  SignUpScreen({super.key});

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => RegisterCubit(),
      child: BlocConsumer<RegisterCubit, RegisterStates>(
        listener: (context, state) {
          if (state is RegisterSuccessState) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text("Success! Welcome aboard"), backgroundColor: Colors.green),
            );
            // Navigator.pushNamed(context, '/home'); // انتقل للرئيسية
          }
          if (state is RegisterErrorState) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.error), backgroundColor: Colors.red),
            );
          }
        },
        builder: (context, state) {
          var cubit = RegisterCubit.get(context);
          var appCubit = AppCubit.get(context);
          bool isEng = appCubit.isEnglish;

          return Directionality(
            textDirection: isEng ? TextDirection.ltr : TextDirection.rtl,
            child: Scaffold(
              backgroundColor: StyleManager.lightBg,
              appBar: AppBar(backgroundColor: Colors.transparent, elevation: 0),
              body: SafeArea(
                child: Center(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(horizontal: 40),
                    child: Form(
                      key: formKey,
                      child: Column(
                        children: [
                          Text(
                            appCubit.getText("Create Account"),
                            style: StyleManager.getTextStyle(context: context, fontSize: 30, fontWeight: FontWeight.w800, color: StyleManager.darkGreen),
                          ),
                          const SizedBox(height: 40),

                          // الاسم
                          _buildInput(context, nameController, appCubit.getText("Full Name"), Icons.person_outline),
                          const SizedBox(height: 20),

                          // الايميل
                          _buildInput(context, emailController, appCubit.getText("Email Address"), Icons.alternate_email),
                          const SizedBox(height: 20),

                          // الباسورد
                          _buildInput(
                            context,
                            passwordController,
                            appCubit.getText("Password"),
                            Icons.lock_outline,
                            isPass: cubit.isPassword,
                            suffix: cubit.suffix,
                            suffixPressed: () => cubit.changePasswordVisibility(),
                          ),
                          const SizedBox(height: 20),

                          // التأكيد
                          _buildInput(context, confirmPasswordController, appCubit.getText("Confirm Password"), Icons.verified_user_outlined, isPass: cubit.isPassword),

                          const SizedBox(height: 40),

                          // زر التسجيل
                          state is RegisterLoadingState
                              ? const CircularProgressIndicator()
                              : GestureDetector(
                            onTap: () {
                              if (formKey.currentState!.validate()) {
                                if (passwordController.text == confirmPasswordController.text) {
                                  cubit.userRegister(
                                    name: nameController.text,
                                    email: emailController.text,
                                    password: passwordController.text,
                                  );
                                }
                              }
                            },
                            child: _buildButton(appCubit.getText("GET STARTED")),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  // UI Helper Widgets
  Widget _buildInput(BuildContext context, TextEditingController controller, String hint, IconData icon, {bool isPass = false, IconData? suffix, VoidCallback? suffixPressed}) {
    return Container(
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 15)]),
      child: TextFormField(
        controller: controller,
        obscureText: isPass,
        decoration: InputDecoration(
          hintText: hint,
          prefixIcon: Icon(icon, color: StyleManager.primaryGreen),
          suffixIcon: suffix != null ? IconButton(icon: Icon(suffix), onPressed: suffixPressed) : null,
          border: InputBorder.none,
          contentPadding: const EdgeInsets.all(20),
        ),
      ),
    );
  }

  Widget _buildButton(String text) {
    return Container(
      height: 60, width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: const LinearGradient(colors: [Color(0xFF81C784), StyleManager.primaryGreen]),
      ),
      child: Center(child: Text(text, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold))),
    );
  }
}