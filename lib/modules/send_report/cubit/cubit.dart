import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:takad/modules/send_report/cubit/states.dart';

class ReportCubit extends Cubit<ReportStates> {
  ReportCubit() : super(ReportInitialState());

  static ReportCubit get(context) => BlocProvider.of(context);

  void submitComplaint({
    required String issueType,
    required String description,
    required String uId,
    required String storeId,
  }) {
    if (storeId.isEmpty) {
      emit(ReportErrorState("Store ID not found"));
      return;
    }

    emit(ReportLoadingState());

    // 1. إضافة البلاغ لمجموعة reports
    FirebaseFirestore.instance.collection('reports').add({
      'issueType': issueType,
      'description': description,
      'uId': uId,
      'storeId': storeId,
      'dateTime': FieldValue.serverTimestamp(),
      'status': 'pending',
    }).then((value) async {
      // 2. زيادة العداد في مجموعة stores
      // ملاحظة: الصورة (Screenshot (51).png) توضح المسار: complaints_stats -> total
      await FirebaseFirestore.instance
          .collection('stores')
          .doc(storeId)
          .update({
        'complaints_stats.total': FieldValue.increment(1),
      });

      emit(ReportSuccessState());
    }).catchError((error) {
      emit(ReportErrorState(error.toString()));
    });
  }
}