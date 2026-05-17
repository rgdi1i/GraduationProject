import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:takad/modules/register_screen/cubit/states.dart';

class RegisterCubit extends Cubit<RegisterStates> {
  RegisterCubit() : super(RegisterInitialState());

  static RegisterCubit get(context) => BlocProvider.of(context);

  // دالة التسجيل الأساسية
  void userRegister({
    required String name,
    required String email,
    required String password,
  }) {
    emit(RegisterLoadingState());

    FirebaseAuth.instance
        .createUserWithEmailAndPassword(email: email, password: password)
        .then((value) {
      // بعد نجاح الـ Auth، ننشئ المستخدم في الـ Database
      createUser(
        uId: value.user!.uid,
        email: email,
        name: name,
      );
    }).catchError((error) {
      emit(RegisterErrorState(error.toString()));
    });
  }

  // دالة حفظ بيانات المستخدم في Firestore
  void createUser({
    required String name,
    required String email,
    required String uId,
  }) {
    FirebaseFirestore.instance.collection('users').doc(uId).set({
      'name': name,
      'email': email,
      'uId': uId,
      'created_at': DateTime.now().toString(),
    }).then((value) {

      emit(RegisterSuccessState(uId));
    }).catchError((error) {
      emit(RegisterErrorState(error.toString()));
    });
  }

  // التحكم في إظهار الباسورد
  bool isPassword = true;
  IconData suffix = Icons.visibility_outlined;

  void changePasswordVisibility() {
    isPassword = !isPassword;
    suffix = isPassword ? Icons.visibility_outlined : Icons.visibility_off_outlined;
    emit(RegisterChangePasswordVisibilityState());
  }
}