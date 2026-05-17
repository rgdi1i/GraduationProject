abstract class ReviewsStates {}

class ReviewsInitialState extends ReviewsStates {}

class GetReviewsLoadingState extends ReviewsStates {}

class GetReviewsSuccessState extends ReviewsStates {}

class GetReviewsErrorState extends ReviewsStates {
  final String error;
  GetReviewsErrorState(this.error);
}