import 'package:maher_test/app.dart';
import 'package:maher_test/core/errors/failures.dart';

import 'messges/custom_snackbar.dart';

void handleFailure(Failure failure) {
  final ctx = App.navigatorKey.currentContext!;
  if (failure is ValidationFailure) {
    CustomSnackBar.showErrorSnackbar(ctx, failure.errors.toString());
  } else {
    CustomSnackBar.showErrorSnackbar(ctx, failure.message);
  }
}

void handleSuccses({String text = "تمت العملية بنجاح"}) {
  final ctx = App.navigatorKey.currentContext!;
  CustomSnackBar.showSuccessSnackbar(ctx, text);
}
