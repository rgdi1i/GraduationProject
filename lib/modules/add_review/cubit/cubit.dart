import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:takad/modules/add_review/cubit/states.dart';

class AddReviewCubit extends Cubit<AddReviewStates> {
  AddReviewCubit() : super(AddReviewInitialState());

  static AddReviewCubit get(context) => BlocProvider.of(context);

  double currentRating = 0;

  // تغيير قيمة التقييم في الواجهة
  void updateRating(double rating) {
    currentRating = rating;
    emit(ChangeRatingState());
  }

  void submitReview({
    required String storeId,
    required String userName,
    required String comment,
  }) {
    if (currentRating == 0) {
      emit(AddReviewErrorState("Please select a rating"));
      return;
    }

    emit(AddReviewLoadingState());

    FirebaseFirestore.instance
        .collection('stores')
        .doc(storeId)
        .collection('reviews')
        .add({
      'userName': userName,
      'comment': comment,
      'rating': currentRating,
      'date': FieldValue.serverTimestamp(), // توقيت السيرفر
    }).then((value) {
      emit(AddReviewSuccessState());
    }).catchError((error) {
      emit(AddReviewErrorState(error.toString()));
    });
  }
}