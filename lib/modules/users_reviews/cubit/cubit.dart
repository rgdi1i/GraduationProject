import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:takad/modules/users_reviews/cubit/states.dart';

class ReviewsCubit extends Cubit<ReviewsStates> {
  ReviewsCubit() : super(ReviewsInitialState());

  static ReviewsCubit get(context) => BlocProvider.of(context);

  List<Map<String, dynamic>> storeReviews = [];

  void getStoreReviews(String storeId) {
    emit(GetReviewsLoadingState());
    storeReviews = [];

    FirebaseFirestore.instance
        .collection('stores')
        .doc(storeId)
        .collection('reviews')
        .orderBy('date', descending: true)
        .get()
        .then((value) {
      for (var doc in value.docs) {
        storeReviews.add(doc.data());
      }
      emit(GetReviewsSuccessState());
    }).catchError((error) {
      emit(GetReviewsErrorState(error.toString()));
    });
  }
}