import 'package:fithigh/repositories/auth_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class SigninController extends StateNotifier<AsyncValue> {
  SigninController(this.ref) : super(AsyncValue.data(null));
  Ref ref;
  Future<void> signin({required String email, required String password}) async {
    state = AsyncLoading();
    try {
      await ref
          .read(authRepositoryProvider)
          .signin(email: email, password: password);
      state = AsyncData(null);
    } catch (e) {
      state = AsyncError(e, StackTrace.current);
    }
  }
}

final signinControllerProvider =
    StateNotifierProvider<SigninController, AsyncValue>(
      (ref) => SigninController(ref),
    );
