// ignore_for_file: must_be_immutable, unused_field, file_names, library_private_types_in_public_api
import 'package:fitness_chat_application/controllers/auth/auth_controller.dart';
import 'package:fitness_chat_application/theme/app_colors.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pinput/pinput.dart';

import '../../components/app_text.dart';
import '../../components/app_button.dart';

showVerifyOtpModalSheet({email}) {
  showModalBottomSheet(
    backgroundColor: AppColors.background,
    shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
      topLeft: Radius.circular(20),
      topRight: Radius.circular(20),
    )),
    context: Get.context!,
    isScrollControlled: true,
    builder: (_) => Padding(
      padding: EdgeInsets.only(
          bottom: MediaQuery.of(Get.context!).viewInsets.bottom),
      child: GestureDetector(
          onTap: () {
            FocusScope.of(Get.context!).unfocus();
          },
          child: MyBottomSheet(email: email)),
    ),
  );
}

class MyBottomSheet extends StatefulWidget {
  MyBottomSheet({super.key, this.email});
  String? email;

  @override
  _MyBottomSheetState createState() => _MyBottomSheetState();
}

class _MyBottomSheetState extends State<MyBottomSheet> {
  bool flag = false;
  AuthController controller = Get.put(AuthController());
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: GetBuilder<AuthController>(initState: (v) {
        controller.startTimer();
      }, builder: (cont) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          child: SizedBox(
            height: Get.height * 0.856,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 16, bottom: 5),
                  child: Row(
                    children: [
                      AppText.bodyLarge(
                        text: 'Verification',
                        color: AppColors.textSecondary,
                      ),
                      const Spacer(),
                      InkWell(
                        onTap: () {
                          controller.timer!.cancel();
                          Get.back();
                        },
                        child: const Icon(
                          Icons.cancel,
                          color: AppColors.white,
                        ),
                      ),
                    ],
                  ),
                ),
                const Divider(
                  thickness: 2,
                ),
                const SizedBox(
                  height: 15,
                ),
                AppText.bodyMedium(
                  text: 'Verification Code',
                  color: AppColors.textSecondary,
                ),

                Padding(
                  padding: const EdgeInsets.only(top: 4, bottom: 14),
                  child: AppText.bodyMedium(
                    text:
                        'We have sent a verification code to your provided email',
                    color: AppColors.textSecondary,
                  ),
                ),

                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    AppText.bodyMedium(
                      text: '${widget.email}',
                      color: AppColors.textSecondary,
                    ),
                  ],
                ),
                const SizedBox(
                  height: 28,
                ),
                AppText.bodyMedium(
                  text: 'Enter Verification Code',
                  color: AppColors.textSecondary,
                ),
                const SizedBox(
                  height: 10,
                ),
                Center(
                  child: Pinput(
                    length: 6,
                    controller: controller.pinCodeController,
                    mainAxisAlignment: MainAxisAlignment.center,
                    defaultPinTheme: PinTheme(
                      width: 50,
                      height: 50,
                      textStyle: const TextStyle(
                          fontSize: 20,
                          color: AppColors.white,
                          fontWeight: FontWeight.w600),
                      decoration: BoxDecoration(
                        border: Border.all(
                            color: const Color.fromARGB(255, 132, 132, 133)),
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    onCompleted: (pin) {
                      controller.otpValue.value = pin;
                    },
                  ),
                ),
                const SizedBox(
                  height: 28,
                ),
                Text.rich(TextSpan(children: <InlineSpan>[
                  TextSpan(
                    recognizer: TapGestureRecognizer()
                      ..onTap = () {
                        if (controller.start == 0) {
                          controller.resendOtp(context);
                        }
                      },
                    text: ' Resend Code In: ',
                    style: const TextStyle(
                      color: AppColors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      height: 0,
                    ),
                  ),
                  TextSpan(
                    text: ' 00:${controller.start}',
                    style: const TextStyle(
                      color: Color(0xFFBBBBBB),
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      height: 0,
                    ),
                  ),
                ])),
                //resend
                const SizedBox(height: 20),
                Text.rich(TextSpan(children: <InlineSpan>[
                  TextSpan(
                    recognizer: TapGestureRecognizer()
                      ..onTap = () {
                        if (controller.start == 0) {
                          controller.resendOtp(context);
                        }
                      },
                    text: ' Didn’t Receive Code? ',
                    style: const TextStyle(
                      color: AppColors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  TextSpan(
                    recognizer: TapGestureRecognizer()
                      ..onTap = () {
                        if (controller.start == 0) {
                          controller.resendOtp(context);
                        }
                      },
                    text: ' Resend Code',
                    style: const TextStyle(
                      color: AppColors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      height: 0,
                    ),
                  ),
                ])),
                const Spacer(),

                AppButton.primary(
                  text: "Verify Now",
                  onPressed: () async {
                    await controller
                        .verifyOtpForSignUp(controller.otpValue.value);
                  },
                  height: 46,
                ),
                const SizedBox(
                  height: 10,
                )
              ],
            ),
          ),
        );
      }),
    );
  }
}
