abstract class AppStates{}

class AppInitialState extends AppStates{}

class TranslateLoadingState extends AppStates{}

class TranslateSuccessState extends AppStates{


}
class TranslatErrorState extends AppStates {
  final String error;

  TranslatErrorState(this.error);

}


class ChangeLanguageState extends AppStates{}

// --- حالات جلب بيانات المستخدم (Get User Data) ---
class GetUserDataLoadingState extends AppStates {}

class GetUserDataSuccessState extends AppStates {
  // يمكنك تمرير البيانات هنا أو الاعتماد على المتغير الموجود في الكوبيت
}

class GetUserDataErrorState extends AppStates {
  final String error;
  GetUserDataErrorState(this.error);
}

// --- حالات تسجيل الخروج (Logout) ---
class LogoutLoadingState extends AppStates {}

class LogoutSuccessState extends AppStates {}

class LogoutErrorState extends AppStates {
  final String error;

  // يجب أن يكون الاسم هنا LogoutErrorState وليس GetUserDataErrorState
  LogoutErrorState(this.error);
}