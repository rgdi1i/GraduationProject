abstract class CheckUrlStates {}

class CheckUrlInitialState extends CheckUrlStates {}

class CheckUrlLoadingState extends CheckUrlStates {}

class CheckUrlSuccessState extends CheckUrlStates {
  final Map<String, dynamic> storeData; // لنقل بيانات المتجر المكتشفة لشاشة النتائج
  CheckUrlSuccessState(this.storeData);
}

class CheckUrlNotFoundState extends CheckUrlStates {} // في حال لم يجد الرابط في الداتا بيز

class CheckUrlErrorState extends CheckUrlStates {
  final String error;
  CheckUrlErrorState(this.error);
}