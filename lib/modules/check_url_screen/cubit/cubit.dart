import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'states.dart';

class CheckUrlCubit extends Cubit<CheckUrlStates> {
  CheckUrlCubit() : super(CheckUrlInitialState());

  static CheckUrlCubit get(context) => BlocProvider.of(context);

  void verifyStore(String url) {
    emit(CheckUrlLoadingState());

    String cleanUrl = url.replaceAll('https://', '').replaceAll('http://', '').replaceAll('www.', '').split('/').first;

    FirebaseFirestore.instance
        .collection('stores')
        .where('url', isEqualTo: cleanUrl.toLowerCase())
        .get()
        .then((value) {
      if (value.docs.isNotEmpty) {
        var doc = value.docs.first;
        Map<String, dynamic> storeData = doc.data();
        storeData['id'] = doc.id;
print(storeData['name']);
        emit(CheckUrlSuccessState(storeData));
      } else {
        emit(CheckUrlNotFoundState());
      }
    }).catchError((error) {
      emit(CheckUrlErrorState(error.toString()));
    });
  }
}