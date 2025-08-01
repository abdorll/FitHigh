import 'dart:io';

import 'package:fithigh/controllers/app_controllers/supabase_provider.dart';
import 'package:fithigh/utils/app_exception.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';


class AuthService {
  static Future<AuthResponse> service(
    Ref ref, {
    required Future<AuthResponse> authFunction,
  }) async {
    try {
      final res = await authFunction;
      ref
          .watch(userSessionProvider.notifier)
          .updateUserSession(res.user, res.session);
      return res;
    } on SocketException {
      throw Exception("No internet connection. Please check your network.");
    } on AuthApiException catch (e) {
      throw AppException(message: e.message, statusCode: e.statusCode!);
    } catch (e) {
      throw AppException(message: 'Some errors occured, try again!');
    }
  }
}
