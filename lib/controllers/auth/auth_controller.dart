import 'dart:async';
import 'dart:developer';

import 'package:fitness_chat_application/helper/check_connectivity_controller.dart';
import 'package:fitness_chat_application/services/network/api_list.dart';
import 'package:fitness_chat_application/services/network/api_service.dart';
import 'package:fitness_chat_application/views/otp/otpVerificationModal.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../components/app_snackbar.dart';

class AuthController extends GetxController {
  @override
  void onInit() {
    super.onInit();
    _calculateProfileCompletion();
  }

  // Observable variables
  final RxBool isPasswordVisible = false.obs;
  final RxBool isConfirmPasswordVisible = false.obs;
  final ConnectivityController connectivityController =
      Get.find<ConnectivityController>();

  // Form data
  final RxString email = ''.obs;
  final RxString password = ''.obs;
  final RxString confirmPassword = ''.obs;
  final RxString fullName = ''.obs;
  final RxString username = ''.obs;

  // Profile fields
  final RxString name = ''.obs;
  final RxString phoneNumber = ''.obs;
  final RxString location = ''.obs;
  final RxString purposeOfJoining = ''.obs;

  // Profile data
  final RxDouble height = 150.0.obs;
  final RxDouble weight = 50.0.obs;
  final RxDouble proteinIntake = 100.0.obs;
  final RxDouble calorieIntake = 1000.0.obs;
  final RxDouble fatIntake = 50.0.obs;
  final Rx<DateTime> selectedDate = DateTime.now().obs;
  final RxDouble profileCompletionPercentage = 0.0.obs;

  // Purpose of joining options
  final List<String> purposeOptions = [
    'Weight Loss',
    'Muscle Building',
    'General Fitness',
    'Athletic Performance',
    'Health Maintenance',
    'Rehabilitation',
    'Stress Relief',
  ];

  final pinCodeController = TextEditingController();

  // Toggle password visibility
  void togglePasswordVisibility() {
    isPasswordVisible.value = !isPasswordVisible.value;
  }

  // Toggle confirm password visibility
  void toggleConfirmPasswordVisibility() {
    isConfirmPasswordVisible.value = !isConfirmPasswordVisible.value;
  }

  // Login functionality
  void login() async {
    if (email.value.isEmpty || password.value.isEmpty) {
      AppSnackbar.showError(
        title: 'Error',
        message: 'Please fill in all fields',
      );
      return;
    }
    // Navigate to home or profile creation
    await userLoginFunc();
  }

  // Sign up functionality
  void signUp() async {
    if (fullName.value.isEmpty ||
        email.value.isEmpty ||
        username.value.isEmpty ||
        password.value.isEmpty ||
        confirmPassword.value.isEmpty) {
      AppSnackbar.showError(
        title: 'Error',
        message: 'Please fill in all fields',
      );
      return;
    }

    if (password.value != confirmPassword.value) {
      AppSnackbar.showError(
        title: 'Error',
        message: 'Passwords do not match',
      );
      return;
    }

    await userRegister();
  }

  // Forgot password functionality
  void forgotPassword() {
    if (email.value.isEmpty) {
      AppSnackbar.showError(
        title: 'Error',
        message: 'Please enter your email',
      );
      return;
    }

    // Simulate password reset
    AppSnackbar.showSuccess(
      title: 'Success',
      message: 'Password reset email sent!',
    );

    Get.back();
  }

  // Save profile functionality
  void saveProfile() async {
    // Validate required fields
    if (name.value.isEmpty) {
      AppSnackbar.showError(
        title: 'Error',
        message: 'Please enter your name',
      );
      return;
    }

    if (phoneNumber.value.isEmpty) {
      AppSnackbar.showError(
        title: 'Error',
        message: 'Please enter your phone number',
      );
      return;
    }

    if (location.value.isEmpty) {
      AppSnackbar.showError(
        title: 'Error',
        message: 'Please enter your location',
      );
      return;
    }

    if (purposeOfJoining.value.isEmpty) {
      AppSnackbar.showError(
        title: 'Error',
        message: 'Please enter your purpose of joining',
      );
      return;
    }

    await createProfile();
  }

  // Update profile values
  void updateHeight(double value) {
    height.value = value;
    _calculateProfileCompletion();
  }

  void updateWeight(double value) {
    weight.value = value;
    _calculateProfileCompletion();
  }

  void updateProteinIntake(double value) {
    proteinIntake.value = value;
    _calculateProfileCompletion();
  }

  void updateCalorieIntake(double value) {
    calorieIntake.value = value;
    _calculateProfileCompletion();
  }

  void updateFatIntake(double value) {
    fatIntake.value = value;
    _calculateProfileCompletion();
  }

  void updateSelectedDate(DateTime date) => selectedDate.value = date;

  // Update profile fields
  void updateName(String value) {
    name.value = value;
    _calculateProfileCompletion();
  }

  void updatePhoneNumber(String value) {
    phoneNumber.value = value;
    _calculateProfileCompletion();
  }

  void updateLocation(String value) {
    location.value = value;
    _calculateProfileCompletion();
  }

  void updatePurposeOfJoining(String value) {
    purposeOfJoining.value = value;
    _calculateProfileCompletion();
  }

  // Calculate profile completion percentage
  void _calculateProfileCompletion() {
    int completedFields = 0;
    int totalFields = 9; // Total number of profile fields

    // Check text fields
    if (name.value.isNotEmpty) completedFields++;
    if (phoneNumber.value.isNotEmpty) completedFields++;
    if (location.value.isNotEmpty) completedFields++;
    if (purposeOfJoining.value.isNotEmpty) completedFields++;

    // Check sliders - only count if they're not at minimum values
    if (height.value > 70.0) completedFields++; // Height
    if (weight.value > 40.0) completedFields++; // Weight
    if (proteinIntake.value > 50.0) completedFields++; // Protein Intake
    if (calorieIntake.value > 800.0) completedFields++; // Calorie Intake
    if (fatIntake.value > 5.0) completedFields++; // Fat Intake

    // Calculate percentage
    double percentage = (completedFields / totalFields) * 100;
    profileCompletionPercentage.value = percentage;
  }

  //<<<<<<<<<<<<<<<<<<< USER REGISTER >>>>>>>>>>>>>>>>>>>>>>>>>>
  RxBool passwordShow = false.obs;
  userRegister() async {
    try {
      bool hasConnection =
          await connectivityController.checkInternetConnectivity();
      if (!hasConnection) {
        AppSnackbar.showError(
          title: 'Network Error',
          message: 'Please check your internet connection!',
        );
        return;
      }
      final RegExp nameRegExp = RegExp(r'^[a-zA-Z\s]+$');
      final RegExp emailRegExp =
          RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$');

      if (!nameRegExp.hasMatch(fullName.value.trim())) {
        AppSnackbar.showError(
          title: 'Validation Error',
          message: 'Full name cannot contain special characters or numbers',
        );
        return;
      }

      if (!emailRegExp.hasMatch(email.value.trim())) {
        AppSnackbar.showError(
          title: 'Validation Error',
          message: 'Invalid email format',
        );
        return;
      }

      if (!isPasswordStrong(password.value)) {
        AppSnackbar.showError(
          title: 'Validation Error',
          message:
              'Password should contain one number, one uppercase, one lowercase, one special character and be at least 8 characters long',
        );
        return;
      }

      if (confirmPassword.value != password.value) {
        AppSnackbar.showError(
          title: 'Validation Error',
          message: 'Passwords do not match',
        );
        return;
      }

      var formData = {
        "name": fullName.value.trim(),
        "email": email.value.trim(),
        "password": password.value.trim(),
        "confirmPassword": confirmPassword.value.trim(),
        "username": username.value.trim()
      };
      debugPrint("FormData : $formData");
      var response = await Api().post(formData, userRegisterApi);
      if (response.statusCode == 201) {
        debugPrint("REGISTER: $response");
        Api().localStorage.write("userEmail", response.data['user']['email']);
        // Api().localStorage.write("fullName", fullNameController.text);
        AppSnackbar.showSuccess(
          title: 'Success',
          message: '${response.data['message']}',
        );
        showVerifyOtpModalSheet(email: email.value.trim());
      } else {
        AppSnackbar.showInfo(
          title: 'Verify Email',
          message: '${response.data['message']}',
        );
        showVerifyOtpModalSheet(email: email.value.trim());
      }
      debugPrint("REGISTER: $response");
      debugPrint("REGISTER: ${response.statusCode}");
      update();
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  // <------------------- IS STRONG PASSWORD FUNCTION  ------------------->

  bool isPasswordStrong(String password) {
    final hasUpperCase = password.contains(RegExp(r'[A-Z]'));
    final hasLowerCase = password.contains(RegExp(r'[a-z]'));
    final hasDigits = password.contains(RegExp(r'[0-9]'));
    final hasSpecialCharacters = password.contains(RegExp(r'[^A-Za-z0-9]'));
    final isLongEnough = password.length >= 8;

    return hasUpperCase &&
        hasLowerCase &&
        hasDigits &&
        hasSpecialCharacters &&
        isLongEnough;
  }

  //XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX TIMER XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX

  Timer? timer;
  int start = 120;

  startTimer() {
    start = 59;

    timer = Timer.periodic(
      const Duration(seconds: 1),
      (Timer timer) {
        if (start == 0) {
          timer.cancel();
          update();
        } else {
          start--;
          update();
        }
      },
    );
  }

  //XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX RESEND OTP  FUNCTION XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
  RxString otpValue = "".obs;
  resendOtp(context) async {
    var formData = {
      'email': Api().localStorage.read('userEmail'),
    };
    var response = await Api().post(formData, userSignUpResendOTP);
    if (response.statusCode == 200) {
      pinCodeController.clear();
      AppSnackbar.showSuccess(
        title: 'Success',
        message: 'OTP is sent to your registered email',
      );
      otpValue.value = '';
      pinCodeController.clear();
      startTimer();
    }
  }

  //XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX VERIFY OTP  FUNCTION XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
  verifyOtpForSignUp(codes) async {
    var formData = {
      'email': Api().localStorage.read('userEmail'),
      'otp': codes,
    };
    var response = await Api().post(formData, userEmailVerifyOtp);
    if (response.statusCode == 200) {
      Api().localStorage.write("userUid", response.data['user']['_id']);
      Api().localStorage.write("token", response.data['token']);
      AppSnackbar.showSuccess(
        title: 'Success',
        message: '${response.data['message']}',
      );
      pinCodeController.clear();
      Get.offAllNamed('/home');
    } else {
      var responseBody = response.data;
      String errorMessage = responseBody['message'];
      AppSnackbar.showError(
        title: "Error",
        message: errorMessage,
      );
    }
  }

  // <------------------- USER LOGIN FUNCTION  ------------------->
  userLoginFunc() async {
    try {
      bool hasConnection =
          await connectivityController.checkInternetConnectivity();
      if (!hasConnection) {
        AppSnackbar.showError(
          title: 'Network Error',
          message: 'Please check your internet connection!',
        );
        return;
      }
      if (email.value.isEmpty || password.value.isEmpty) {
        AppSnackbar.showError(
          title: 'Error',
          message: 'Please filled all required fields',
        );

        return;
      }
      var formData = {
        "email": email.value.trim(),
        "password": password.value.trim(),
      };

      debugPrint("Login-FormData: $formData");
      var response = await Api().post(formData, userLoginApi);
      if (response.statusCode == 200) {
        // <------------------- STORING USER CREDENTIALS  ------------------->
        Api().localStorage.write("token", response.data['token']);
        Api().localStorage.write("userUid", response.data['user']['_id']);
        Api().localStorage.write("userEmail", response.data['user']['email']);

        bool accStatus = response.data['user']['isEmailVerified'];
        AppSnackbar.showSuccess(
          title: 'Success',
          message: 'Login successful!',
        );
        if (accStatus == true) {
          Get.offAllNamed('/create-profile');
          email.value = '';
          password.value = '';
        } else {
          AppSnackbar.showInfo(
            title: 'Not Active',
            message: "User Is Not Active",
          );
        }
      } else if (response.statusCode == 601) {
        AppSnackbar.showInfo(
          title: 'Error',
          message:
              "Please verify your email address before logging in. A new verification code has been sent to your registered email",
        );
        showVerifyOtpModalSheet(email: email.value.trim());
        email.value = '';
        password.value = '';
        update();
      } else if (response.statusCode == 602) {
        AppSnackbar.showInfo(
          title: 'Warning',
          message: response.data['suggestion'],
        );
      } else {
        debugPrint(response.data['message']);
        var errorMessage = response.data['message'] ?? 'Something went wrong';
        AppSnackbar.showError(
          title: 'Error',
          message: errorMessage,
        );
      }
    } catch (e) {
      debugPrint("Catch Exception Auth: $e");
    }
  }

  //XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX CREATE PROFILE FUNCTION XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
  createProfile() async {
    try {
      bool hasConnection =
          await connectivityController.checkInternetConnectivity();
      if (!hasConnection) {
        AppSnackbar.showError(
          title: 'Network Error',
          message: 'Please check your internet connection!',
        );
        return;
      }

      var formData = {
        "name": name.value.trim(),
        "phoneNumber": "+92${phoneNumber.value.trim()}",
        "address": location.value.trim(),
        "location": location.value.trim(),
        "purposeOfJoining": purposeOfJoining.value.trim(),
        "height": height.value.toStringAsFixed(2),
        "weight": weight.value.toStringAsFixed(2),
        "dailyIntakeProteins": proteinIntake.value.toStringAsFixed(2),
        "dailyIntakeCalories": calorieIntake.value.toStringAsFixed(2),
        "fat": fatIntake.value.toStringAsFixed(2),
        "dob": selectedDate.value.toString(),
      };

      log("Login-FormData: $formData");
      var response = await Api().post(formData, userCreateProfile);
      if (response.statusCode == 201) {
        print("Create Profile Response: $response");
        AppSnackbar.showSuccess(
          title: 'Success',
          message: 'Profile saved successfully!',
        );

        Get.offAllNamed('/home');
      } else {
        debugPrint(response.data['message']);
        var errorMessage = response.data['message'] ?? 'Something went wrong';
        AppSnackbar.showError(
          title: 'Error',
          message: errorMessage,
        );
      }
    } catch (e) {
      debugPrint("Catch Exception Auth: $e");
    }
  }

  userLogout() async {
    var formData = {};
    var response = await Api().post(formData, userLogoutApi);
    if (response.statusCode == 200) {
      Api().localStorage.remove("token");
      Api().localStorage.remove("userUid");
      Api().localStorage.remove("userEmail");
      Get.offAllNamed('/login');
    } else {
      AppSnackbar.showError(
        title: 'Error',
        message: 'Something went wrong',
      );
    }
  }
}
