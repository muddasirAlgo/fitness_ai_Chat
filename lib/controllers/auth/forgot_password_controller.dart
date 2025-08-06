import 'dart:async';
import 'package:fitness_chat_application/services/network/api_list.dart';
import 'package:fitness_chat_application/services/network/api_service.dart';
import 'package:get/get.dart';
import '../../components/app_snackbar.dart';

class ForgotPasswordController extends GetxController {
  // Email step
  final RxString email = ''.obs;

  // OTP step
  RxString otpCode = ''.obs;
  final RxInt minutes = 4.obs;
  final RxInt seconds = 59.obs;
  final RxBool canResend = false.obs;

  // Set new password step
  final RxString newPassword = ''.obs;
  final RxString confirmPassword = ''.obs;
  final RxBool isNewPasswordVisible = false.obs;
  final RxBool isConfirmPasswordVisible = false.obs;

  // Timer for OTP countdown
  Timer? _timer;

  @override
  void onInit() {
    super.onInit();
    startTimer();
  }

  @override
  void onClose() {
    _timer?.cancel();
    super.onClose();
  }

  // Start countdown timer
  void startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (seconds.value > 0) {
        seconds.value--;
      } else if (minutes.value > 0) {
        minutes.value--;
        seconds.value = 59;
      } else {
        timer.cancel();
        canResend.value = true;
      }
    });
  }

  // Reset timer
  void resetTimer() {
    minutes.value = 4;
    seconds.value = 59;
    canResend.value = false;
    startTimer();
  }

  // Send email for password reset
  void sendResetEmail() async {
    if (email.value.isEmpty) {
      AppSnackbar.showError(
        title: 'Error',
        message: 'Please enter your email',
      );
      return;
    }

    if (!_isValidEmail(email.value)) {
      AppSnackbar.showError(
        title: 'Validation Error',
        message: 'Invalid email format',
      );
      return;
    }

    await forgetPassViaEmail();
  }

  // Verify OTP code
  void verifyOTP({required String email, required String otp}) async {
    if (otpCode.value.length != 6) {
      AppSnackbar.showError(
        title: 'Error',
        message: 'Please enter the 6-digit code',
      );
      return;
    }

    var formData = {'email': email, 'otp': otp};
    var response = await Api().post(formData, verifyOtp);
    if (response.statusCode == 200) {
      // Simulate OTP verification
      Api().localStorage.write("resetToken", response.data['resetToken']);
      otpCode.value = '';
      AppSnackbar.showSuccess(
        title: 'Success',
        message: 'Code verified successfully!',
      );
      Get.toNamed('/set-new-password');
    } else {
      var responseBody = response.data;
      String errorMessage = responseBody['message'];
      AppSnackbar.showError(
        title: 'Error',
        message: errorMessage,
      );
    }
  }

  // Resend OTP code
  void resendOTP() async {
    if (!canResend.value) return;

    var formData = {'email': email.value.trim()};
    var response = await Api().post(formData, resendUserOtp);
    if (response.statusCode == 200) {
      AppSnackbar.showSuccess(
        title: 'Success',
        message: "OTP is sent to your registered email!",
      );
      otpCode.value = '';
      resetTimer();
    } else {
      var responseBody = response.data;
      String errorMessage = responseBody['message'];
      AppSnackbar.showError(
        title: 'Error',
        message: errorMessage,
      );
    }
  }

  // Update new password
  void updatePassword() async {
    if (newPassword.value.isEmpty || confirmPassword.value.isEmpty) {
      AppSnackbar.showError(
        title: 'Error',
        message: 'Please fill in all fields',
      );
      return;
    }

    if (newPassword.value != confirmPassword.value) {
      AppSnackbar.showError(
        title: 'Error',
        message: 'Passwords do not match',
      );
      return;
    }

    if (newPassword.value.length < 8) {
      AppSnackbar.showError(
        title: 'Error',
        message: 'Password must be at least 8 characters long',
      );
      return;
    }

    var formData = {
      "email": email.value,
      "resetToken": Api().localStorage.read('resetToken'),
      "newPassword": newPassword.value.trim(),
      "confirmPassword": confirmPassword.value.trim()
    };
    var response = await Api().post(formData, userResetPass);
    if (response.statusCode == 200) {
      // Simulate password update
      AppSnackbar.showSuccess(
        title: 'Success',
        message: 'Password updated successfully!',
      );

      // Navigate back to login
      Get.offAllNamed('/login');
    } else {
      var responseBody = response.data;
      String errorMessage = responseBody['message'];
      AppSnackbar.showError(
        title: 'Error',
        message: errorMessage,
      );
    }
  }

  // Toggle password visibility
  void toggleNewPasswordVisibility() {
    isNewPasswordVisible.value = !isNewPasswordVisible.value;
  }

  void toggleConfirmPasswordVisibility() {
    isConfirmPasswordVisible.value = !isConfirmPasswordVisible.value;
  }

  // Update OTP code
  void updateOTPCode(String code) {
    otpCode.value = code;
  }

  //XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX FORGET PASSWORD FUNCTION XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
  forgetPassViaEmail() async {
    var formData = {"email": email.value};
    var response = await Api().post(formData, userForgotPass);
    if (response.statusCode == 200) {
      AppSnackbar.showSuccess(
        title: 'Success',
        message: 'Verification code sent to your email!',
      );

      Get.toNamed('/otp-verification', arguments: email.value);
    } else if (response.statusCode == 404) {
      AppSnackbar.showError(
        title: 'Error',
        message: 'User with this email does not exist, Please register first',
      );
    } else {
      var responseBody = response.data;
      String errorMessage = responseBody['message'];
      AppSnackbar.showError(
        title: 'Error',
        message: errorMessage,
      );
    }
    update();
  }

  bool _isValidEmail(String email) {
    String pattern = r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$';
    RegExp regex = RegExp(pattern);
    return regex.hasMatch(email);
  }
}
