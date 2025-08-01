import 'dart:io';

import 'package:fithigh/controllers/app_controllers/supabase_provider.dart';
import 'package:fithigh/services/auth_service.dart';
import 'package:fithigh/utils/app_exception.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

abstract class AuthRepository {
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
  });

  Future<void> signin({required String email, required String password});

  Future<void> logout();

  Future<void> deleteAccount({required Ref ref});

  Future<void> resendOtp({required String phone});

  Future<void> verifyOtp({required String phone, required String otp});
}

final authRepositoryProvider = Provider<SupabaseAuthRepository>((ref) {
  final supabase = ref.read(supabaseProvider());
  return SupabaseAuthRepository(supabase, ref);
});

class SupabaseAuthRepository implements AuthRepository {
  final SupabaseClient supabase;
  final Ref ref;
  SupabaseAuthRepository(this.supabase, this.ref);
  @override
  Future<void> signin({required String email, required String password}) async {
    try {
      await AuthService.service(
        ref,
        authFunction: supabase.auth.signInWithPassword(
          email: email,
          password: password,
        ),
      );
    } catch (e, _) {
      rethrow;
    }
  }

  @override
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
    try {
      await AuthService.service(
        ref,
        authFunction: supabase.auth.signUp(
          email: email,
          password: password,
          data: {
            'first_name': firstName,
            'last_name': lastName,
            'gender': gender,
            'date_of_birth': dateOfBirth,
            'height': height,
            'weight': weight,
            'target_weight_loss': targetWeightLoss,
            'target_loss_per_week': targetLossPerWeek,
            'weight_loss_factor': weightLossFactor,
          },
        ),
      ).then((value) {
        print(value.user?.toString());
      });
    } catch (e, _) {
      print(e);
      rethrow;
    }
  }

  @override
  Future<void> logout() async {
    try {
      await supabase.auth.signOut();
    } on SocketException {
      throw Exception("No internet connection. Please check your network.");
    } on AuthApiException catch (e) {
      throw AppException(message: e.message, statusCode: e.statusCode!);
    } catch (e) {
      throw AppException(message: e.toString());
    }
  }

  @override
  Future<void> deleteAccount({required Ref ref}) async {
    try {
      await ref
          .read(supabaseProvider(allowAdmin: true))
          .auth
          .admin
          .deleteUser(ref.read(userSessionProvider).user!.id);

      ///[exception will be thrown if {id} is null]
    } on AuthException catch (e) {
      throw AppException(message: e.message, statusCode: e.statusCode!);
    } catch (e) {
      throw AppException(message: e.toString());
    }
  }

  @override
  Future<void> resendOtp({required String phone}) async {
    try {
      await supabase.auth.resend(type: OtpType.sms, phone: phone);
    } on SocketException {
      throw Exception("No internet connection. Please check your network.");
    } on AuthApiException catch (e) {
      throw AppException(message: e.message, statusCode: e.statusCode!);
    } catch (e) {
      throw AppException(message: e.toString());
    }
  }

  @override
  Future<void> verifyOtp({required String phone, required String otp}) async {
    try {
      await AuthService.service(
        ref,
        authFunction: supabase.auth.verifyOTP(
          type: OtpType.sms,
          token: otp,
          phone: phone,
        ),
      );
    } catch (e, _) {
      rethrow;
    }
  }
}
