import 'package:fithigh/repositories/auth_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';


final signupControllerProvider =
    StateNotifierProvider<SignupController, AsyncValue>(
      (ref) => SignupController(ref),
    );

class SignupController extends StateNotifier<AsyncValue> {
  SignupController(this.ref) : super(AsyncValue.data(null));
  Ref ref;
  Future<void> signup({
    required String email,
    required String password,
    required String firstName,
    required String lastName,
    required String gender,
    required String dateOfBirth,
    required int height,
    required int weight,
    required int targetWeightLoss,
    required double targetLossPerWeek,
    required double weightLossFactor,
  }) async {
    state = AsyncLoading();
    try {
      await ref
          .read(authRepositoryProvider)
          .signup(
            email: email,
            password: password,
            firstName: firstName,
            lastName: lastName,
            gender: gender,
            dateOfBirth: dateOfBirth,
            height: height,
            weight: weight,
            targetWeightLoss: targetWeightLoss,
            targetLossPerWeek: targetLossPerWeek,
            weightLossFactor: weightLossFactor,
          );
      state = AsyncData(null);
    } catch (e) {
      state = AsyncError(e, StackTrace.current);
    }
  }
}

