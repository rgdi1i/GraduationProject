abstract class AddReviewStates {}

class AddReviewInitialState extends AddReviewStates {}

class AddReviewLoadingState extends AddReviewStates {}

class AddReviewSuccessState extends AddReviewStates {}

class AddReviewErrorState extends AddReviewStates {
  final String error;
  AddReviewErrorState(this.error);
}

class ChangeRatingState extends AddReviewStates {} // لتغيير لون النجوم في الواجهة