import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../modules/login_screen/login_screen.dart';
import '../shared/local.dart';
import 'app_states.dart';

class AppCubit extends Cubit<AppStates> {
  AppCubit() : super(AppInitialState());

  static AppCubit get(context) => BlocProvider.of(context);

  Map<String,String>getEnglsih={
    "Low Risk": "Low Risk",
    "Medium Risk": "Medium Risk",
    "High Risk": "High",
    "Not Found": "Not Found",
    "Unverified": "Unverified",
    "Community data": "Community data",
    "READ REVIEWS": "READ REVIEWS",
    "Add": "Add",
    "Report a fraudulent activity": "Report a fraudulent activity",
    "Welcome Back":"Welcome Back",
    "Sign in to continue your secure journey":"Sign in to continue your secure journey",
    "Email Address":"Email Address",
    "Password":"Password",
    "Forgot Password?": "Forgot Password?",
    "SIGN IN": "SIGN IN",
    "New member? ":"New member? ",
    "Join Ta'akad": "Join Ta'akad",
    "TA'AKAD":  "TA'AKAD",
    "Analyze Store":   "Analyze Store",
    "Enter the URL to verify authenticity":  "Enter the URL to verify authenticity",
    "START SCAN":  "START SCAN",
    "Maroof":"Maroof",
    "Reports":"Reports",
    "SSL":"SSL",
    "Create Account": "Create Account",
    "Join our community for a safer\nshopping experience":"Join our community for a safer\nshopping experience",
    "Full Name":"Full Name",
    "Confirm Password":"Confirm Password",
    "GET STARTED": "GET STARTED",
    "Already have an account? ":"Already have an account? ",
    "Sign In":"Sign In",
    "About Us": "About Us",
    "Our Mission": "Our Mission",
    "AboutContent": "Ta'akad app aims to protect consumers from online fraud by checking stores and verifying their reliability before purchasing.",
    "Why Ta'akad?": "Why Ta'akad?",
    "WhyContent": "We rely on official databases and real user reports to provide a safe shopping environment for everyone.",
    "Version": "Version",
    "Settings": "Settings",
    "Account": "Account",
    "Preferences": "Preferences",
    "System": "System",
    "Language": "Language",
    "Select Language": "Select Language",
    "About Us": "About Us",
    "Logout": "Logout",
    "Full Name": "Full Name",
    // أي نصوص إضافية قد تحتاجيها
    "Edit Profile": "Edit Profile",
    "Notifications": "Notifications",
    "User Reviews": "User Reviews",
    "out of 5": "out of 5",
    "Based on": "Based on",
    "reviews": "reviews",
    "ReviewComment1": "The store is very reliable and the delivery was fast. I highly recommend it!",
    "ReviewComment2": "Great experience, the product is authentic and the support team is helpful.",
    "ReviewComment3": "Fast scanning and accurate results. Thank you Ta'akad!",
    "File a Complaint": "File a Complaint",
    "ComplaintAlert": "Please provide accurate information to help us take the necessary actions.",
    "What's the issue?": "What's the issue?",
    "Select issue type": "Select issue type",
    "Fraud / Scam": "Fraud / Scam",
    "Did not receive product": "Did not receive product",
    "Poor product quality": "Poor product quality",
    "Customer service issues": "Customer service issues",
    "Other": "Other",
    "Description": "Description",
    "DescriptionHint": "Describe what happened in detail...",
    "Evidence (Optional)": "Evidence (Optional)",
    "Upload photos or screenshots": "Upload photos or screenshots",
    "SUBMIT COMPLAINT": "SUBMIT COMPLAINT",
    "Analysis Report": "Analysis Report",
    "Safety Score": "Safety Score",
    "Risk Level": "Risk Level",
    "Low": "Low",
    "Maroof Status": "Maroof Status",
    "Registered": "Registered ✅",
    "Complaints": "Complaints",
    "Reports": "Reports",
    "Last 30 days": "Last 30 days",
    "SHOW USER REVIEWS": "SHOW USER REVIEWS",
    "Report a fraudulent activity": "Report a fraudulent activity",
    "Loading...":"Loading...",
    "Rate Your Experience": "Rate Your Experience",
    "How would you rate it?": "How would you rate it?",
    "Your Name": "Your Name",
    "Write your comment": "Write your comment",
    "Post Review": "Post Review",
    "Thanks for your feedback!": "Thanks for your feedback!",
    "This field is required": "This field is required",
    "Excellent! 😍": "Excellent! 😍",
    "Great! 😊": "Great! 😊",
    "Good 🙂": "Good 🙂",
    "Poor 😕": "Poor 😕",
    "Very Bad 😡": "Very Bad 😡",
    // --- Forget Password Page ---
    "Reset Password": "Reset Password",
    "Enter the email associated with your account and we'll send an email with instructions.": "Enter the email associated with your account and we'll send an email with instructions.",
    "Email Address": "Email Address",
    "Send Instructions": "Send Instructions",
    "Check your mail": "Check your mail",
    "We have sent password recovery instructions to your email.": "We have sent password recovery instructions to your email.",
    "Back to Login": "Back to Login",
    "Required": "Required",
  };
  Map<String,String>getArabic={
    // --- صفحة نسيان كلمة المرور ---
    "Reset Password": "إعادة تعيين كلمة المرور",
    "Enter the email associated with your account and we'll send an email with instructions.": "أدخل البريد الإلكتروني المرتبط بحسابك وسنرسل لك تعليمات إعادة التعيين.",
    "Email Address": "البريد الإلكتروني",
    "Send Instructions": "إرسال التعليمات",
    "Check your mail": "افحص بريدك الإلكتروني",
    "We have sent password recovery instructions to your email.": "لقد أرسلنا تعليمات استعادة كلمة المرور إلى بريدك الإلكتروني.",
    "Back to Login": "العودة لتسجيل الدخول",
    "Required": "مطلوب",
    "Rate Your Experience": "قيم تجربتك",
    "How would you rate it?": "ما هو تقييمك للمتجر؟",
    "Your Name": "اسمك",
    "Write your comment": "اكتب تعليقك",
    "Post Review": "نشر التقييم",
    "Thanks for your feedback!": "شكراً لمشاركتنا رأيك!",
    "This field is required": "هذا الحقل مطلوب",
    "Excellent! 😍": "ممتاز! 😍",
    "Great! 😊": "رائع! 😊",
    "Good 🙂": "جيد 🙂",
    "Poor 😕": "سيء 😕",
    "Very Bad 😡": "سيء جداً 😡",
    "Trust Score": "مؤشر الثقة",
    "Low Risk": "مخاطر منخفضة",
    "Medium Risk": "مخاطر متوسطة",
    "High Risk": "مخاطر عالية",
    "Registered": "مسجل",
    "Not Found": "غير موجود",
    "Unverified": "غير موثق",
    "Community data": "بيانات المجتمع",
    "READ REVIEWS": "قراءة التقييمات",
    "Add": "إضافة",
    "Report a fraudulent activity": "الإبلاغ عن نشاط احتيالي",
    "Welcome Back":"مرحبًا بعودتك",
    "Sign in to continue your secure journey":"سجّل الدخول لمواصلة رحلتك الآمنة",
    "Email Address":"عنوان البريد الإلكتروني",
    "Password":"كلمة المرور",
    "Forgot Password?":"هل نسيت كلمة المرور؟",
    "SIGN IN":"تسجيل الدخول",
    "Sign In":"تسجيل الدخول",
    "New member? ":"هل انت عضو جديد؟",
    "Join Ta'akad":"انضم إلى تأكد",
    "TA'AKAD":"تأكد",
    "Analyze Store":"تحليل المتجر",
    "Enter the URL to verify authenticity":"أدخل الرابط للتحقق من المصداقية",
    "START SCAN":"ابدأ الفحص",
    "Maroof":"منصة معروف",
    "Reports":"التقارير",
    "SSL":"طبقة المقابس الآمنة",
    "Create Account":"انشاء حساب",
    "Join our community for a safer\nshopping experience":"انضم إلى مجتمعنا لتجربة تسوق أكثر أمانًا",
    "Full Name":"الاسم بالكامل",
    "Confirm Password":"تأكيد كلمة المرور",
    "GET STARTED":"هيا نبدأ",
   "Already have an account? ":"لديك حساب بالفعل؟ ",
    "About Us": "من نحن",
    "Our Mission": "مهمتنا",
    "AboutContent": "تطبيق تأكد يهدف إلى حماية المستهلكين من عمليات الاحتيال الإلكتروني من خلال فحص المتاجر والتأكد من موثوقيتها قبل الشراء.",
    "Why Ta'akad?": "لماذا تأكد؟",
    "WhyContent": "نحن نعتمد على قواعد بيانات رسمية وتقارير مستخدمين حقيقية لتوفير بيئة تسوق آمنة للجميع.",
    "Version": "الإصدار",
    "Settings": "الإعدادات",
    "Account": "الحساب",
    "Preferences": "التفضيلات",
    "System": "النظام",
    "Language": "اللغة",
    "Select Language": "اختر اللغة",
    "About Us": "من نحن",
    "Logout": "تسجيل الخروج",
    "Full Name": "الاسم بالكامل",
    // أي نصوص إضافية قد تحتاجيها
    "Edit Profile": "تعديل الملف الشخصي",
    "Notifications": "الإشعارات",
    "User Reviews": "تقييمات المستخدمين",
    "out of 5": "من 5",
    "Based on": "بناءً على",
    "reviews": "تقييم",
    "ReviewComment1": "المتجر موثوق جداً والتوصيل كان سريعاً. أنصح الجميع بالتعامل معهم!",
    "ReviewComment2": "تجربة رائعة، المنتج أصلي وفريق الدعم متعاون جداً.",
    "ReviewComment3": "فحص سريع ونتائج دقيقة. شكراً فريق تأكد!",
    "File a Complaint": "تقديم شكوى",
    "ComplaintAlert": "يرجى تقديم معلومات دقيقة لمساعدتنا في اتخاذ الإجراءات اللازمة.",
    "What's the issue?": "ما هي المشكلة؟",
    "Select issue type": "اختر نوع المشكلة",
    "Fraud / Scam": "احتيال / نصب",
    "Did not receive product": "لم أستلم المنتج",
    "Poor product quality": "جودة المنتج سيئة",
    "Customer service issues": "مشاكل في خدمة العملاء",
    "Other": "أخرى",
    "Description": "الوصف",
    "DescriptionHint": "اشرح ما حدث بالتفصيل...",
    "Evidence (Optional)": "دليل (اختياري)",
    "Upload photos or screenshots": "رفع صور أو لقطات شاشة",
    "SUBMIT COMPLAINT": "إرسال الشكوى",
    "Analysis Report": "تقرير التحليل",
    "Safety Score": "مؤشر الأمان",
    "Risk Level": "مستوى الخطورة",
    "Low": "منخفض",
    "Maroof Status": "حالة معروف",
    "Registered": "مسجل بنجاح ✅",
    "Complaints": "الشكاوى",
    "Reports": "بلاغات",
    "Last 30 days": "آخر 30 يوم",
    "SHOW USER REVIEWS": "عرض تقييمات المستخدمين",
    "Report a fraudulent activity": "الإبلاغ عن نشاط احتيالي",
    "Loading...":"جاري التحميل...."
  };
bool isEnglish=true;
  changeLanguage({required bool language, required var context}) {
    isEnglish = language;
    log("is Eng" + isEnglish.toString());
    CacheHelper.saveData(key: "isEnglish", value: isEnglish);
    isEnglish = CacheHelper.getData(key: "isEnglish");
    emit(ChangeLanguageState());

  }
  // داخل AppCubit
  String getText(String key) {
    return isEnglish ? (getEnglsih[key] ?? key) : (getArabic[key] ?? key);
  }
// داخل AppCubit
  Map<String, dynamic>? userData;

  void getUserData() {
    var uId = FirebaseAuth.instance.currentUser?.uid;
    if (uId != null) {
      FirebaseFirestore.instance.collection('users').doc(uId).get().then((value) {
        userData = value.data();
        emit(GetUserDataSuccessState());
      }).catchError((error) {
        emit(GetUserDataErrorState(error.toString()));
      });
    }
  }

  void logout(context) {
    FirebaseAuth.instance.signOut().then((value) {
      // الانتقال لشاشة اللوجن وحذف كل اللي فات من الـ Stack
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => LoginScreen()),
            (route) => false,
      );
    });
  }
}