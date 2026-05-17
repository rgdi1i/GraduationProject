abstract class ReportStates {}

class ReportInitialState extends ReportStates {}

class ReportLoadingState extends ReportStates {}

class ReportSuccessState extends ReportStates {}

class ReportErrorState extends ReportStates {
  final String error;
  ReportErrorState(this.error);
}

class ReportImagePickedState extends ReportStates {}

class AppIncrementErrorState extends ReportStates{}

class AppIncrementSuccessState extends ReportStates{}