// ignore_for_file: deprecated_member_use

import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:fitness_chat_application/components/app_snackbar.dart';
import 'package:fitness_chat_application/services/network/api_exception.dart';
import 'package:fitness_chat_application/theme/app_colors.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:http/http.dart' as http;

String baseUrl = 'http://192.168.100.138:3000/api/v1/';
const String noImage = '';

class Api {
  var localStorage = GetStorage();
  Dio dio = Dio(BaseOptions(
    connectTimeout: const Duration(
      milliseconds: 10000,
    ),
    receiveTimeout: const Duration(
      milliseconds: 50000,
    ),
  ));
  
  // Track loader state to prevent multiple loaders
  bool _isLoaderShowing = false;
  Timer? _loaderTimeoutTimer;

  Future get({url, fullUrl, userType, bool isShowLoading = true}) async {
    if (isShowLoading == true) {
      showLoader();
    }
    dio.options.headers['Authorization'] =
        "Bearer ${localStorage.read('token') ?? localStorage.read('guestToken')}";
    debugPrint("baseUrl + url: ${baseUrl + url}");
    debugPrint("token: ${localStorage.read('token')}");
    if (url != "") {
      try {
        var response = await dio.get(fullUrl ?? baseUrl + url);
        debugPrint("response: $response}");
        hideLoader();
        return response;
      } on SocketException {
        hideLoader();
        throw FetchDataException('No Internet connection');
      } on DioException catch (e) {
        if (kDebugMode) {
          debugPrint("DioException: ${e.response}");
        }
        hideLoader();
        return _returnResponse(
          e.response!,
        );
      } catch (e) {
        hideLoader();
        rethrow;
      }
    }
    return null;
  }

  Future post(formData, url,
      {auth = false,
      fullUrl,
      multipart = false,
      isShowLoading = true,
      notification = false,
      bool? fromLogin,
      bool isIncomplete = false}) async {
    if (isShowLoading == true) {
      showLoader();
    }
    if (auth == false) {
      dio.options.headers['Authorization'] = isIncomplete == false
          ? "Bearer ${localStorage.read('token')}"
          : "Bearer ${localStorage.read('tokenWithoutVerify')}";
    }
    try {
      var response = await dio.post(
        fullUrl ?? baseUrl + url,
        data: formData,
        options: multipart == true
            ? Options(
                headers: {
                  Headers.acceptHeader: "application/json",
                },
                contentType: 'multipart/form-data',
              )
            : Options(
                headers: {
                  Headers.acceptHeader: "application/json",
                },
              ),
      );

      if (isShowLoading == true) {
        hideLoader();
      }
      return response;
    } on DioException catch (e) {
      // Hide loader immediately on error
      if (isShowLoading == true) {
        hideLoader();
      }

      if (kDebugMode) {
        debugPrint(baseUrl + url);
        debugPrint("POST Error Response: ${e.response}");
      }

      if (e.type == DioErrorType.unknown) {
        AppSnackbar.showError(
          title: 'Network Error',
          message: 'No Internet connection',
        );
        throw FetchDataException('No Internet connection');
      } else {
        if (e.response != null) {
          // Don't show snackbar here, let _returnResponse handle it
          return e.response;
          
        } else {
          AppSnackbar.showError(
            title: 'Error',
            message: 'An unexpected error occurred',
          );
          rethrow;
        }
      }
    } catch (e) {
      // Hide loader for any other unexpected errors
      if (isShowLoading == true) {
        hideLoader();
      }
      rethrow;
    }
  }


  ///delete Method
  delete({url}) async {
    showLoader();
    try {
      var headers = {
        'Authorization': 'Bearer ${Api().localStorage.read('token')}',
        'Content-Type': 'application/json'
      };
      var request = http.Request('DELETE', Uri.parse(baseUrl + url));
      request.headers.addAll(headers);
      http.StreamedResponse response =
          await request.send().timeout(const Duration(seconds: 10));
      hideLoader();
      return response;
    } catch (e) {
      hideLoader();
    }
  }

  dynamic _returnResponse(response) {
    if (response.statusCode! < 500) {
      switch (response.statusCode) {
        case 200:
          var responseJson = json.decode(response.data.toString());
          return responseJson;
        case 201:
          var responseJson = json.decode(response.data.toString());
          return responseJson;
        case 400:
          var errorMessage = response.data['message'] ?? 
                            response.data['error'] ?? 
                            'Bad request';
          AppSnackbar.showError(
            title: 'Error',
            message: errorMessage.toString(),
          );
          break;
        case 401:
          Get.offAllNamed('/login');
          break;
        case 404:
          var errorMessage = response.data["message"] ?? 'Resource not found';
          AppSnackbar.showError(
            title: 'Error',
            message: errorMessage.toString(),
          );
          break;
        case 403:
          var errorMessage = response.data["message"] ?? 'Access forbidden';
          AppSnackbar.showError(
            title: 'Error',
            message: errorMessage.toString(),
          );
          throw UnauthorisedException(response.data.toString());
        case 422:
          // Handle validation errors - show only the first error to avoid multiple snackbars
          var errorData = response.data['data'];
          if (errorData != null && errorData is Map) {
            var firstError = errorData.values.first;
            if (firstError is List && firstError.isNotEmpty) {
              AppSnackbar.showError(
                title: 'Validation Error',
                message: firstError[0].toString(),
              );
            } else {
              AppSnackbar.showError(
                title: 'Validation Error',
                message: 'Please check your input',
              );
            }
          } else {
            AppSnackbar.showError(
              title: 'Validation Error',
              message: 'Please check your input',
            );
          }
          throw UnauthorisedException(response.data.toString());
        default:
          throw FetchDataException(
              'Error occurred while Communication with Server with StatusCode : ${response.statusCode}');
      }
    } else {
      debugPrint("Api Response--$response");
      AppSnackbar.showError(
        title: 'Network Error',
        message: 'Error communicating with the server',
      );
      Api().localStorage.remove("token");
      Api().localStorage.remove("userUid");
      Api().localStorage.remove("userEmail");
    }
  }

  Future<dynamic> patch(
    dynamic formData,
    String url, {
    bool auth = false,
    bool multipart = false,
    bool isShowLoading = true,
    bool notification = false,
    String? challengeId,
    String? receiverId,
    String? type,
    String? title,
    String? body,
    bool isIncomplete = false,
  }) async {
    if (isShowLoading) showLoader();

    if (!auth) {
      dio.options.headers['Authorization'] = isIncomplete
          ? "Bearer ${localStorage.read('tokenWithoutVerify')}"
          : "Bearer ${localStorage.read('token')}";
    }

    try {
      final response = await dio.patch(
        baseUrl + url,
        data: formData,
        options: Options(
          headers: {
            Headers.acceptHeader: "application/json",
          },
          contentType:
              multipart ? 'multipart/form-data' : Headers.jsonContentType,
        ),
      );

      if (isShowLoading) hideLoader();
      return response;
    } on DioException catch (e) {
      // Hide loader immediately on error
      if (isShowLoading) {
        hideLoader();
      }

      // Handle no internet
      if (e.type == DioErrorType.unknown) {
        AppSnackbar.showError(
          title: 'Network Error',
          message: 'No Internet connection',
        );
        throw FetchDataException('No Internet connection');
      }

      // Handle known server errors with response
      if (e.response != null) {
        // Don't show snackbar here, let _returnResponse handle it
        return e.response;
      } else {
        AppSnackbar.showError(
          title: 'Network Issue',
          message: 'Something went wrong',
        );
        throw FetchDataException('Unexpected error');
      }
    } catch (e) {
      if (isShowLoading) hideLoader();
      AppSnackbar.showError(
        title: 'Error',
        message: 'Unexpected error',
      );
      throw FetchDataException('Unexpected error: $e');
    }
  }

//         XXXXXXXXXXXXXXXXXXXXXXXXXXX   Put Method Function   XXXXXXXXXXXXXXXXXXXXXXXX

  Future<dynamic> put(formData, url,
      {auth = false,
      fullUrl,
      multipart = false,
      isShowLoading = true,
      isIncomplete = false}) async {
    if (isShowLoading == true) {
      showLoader();
    }
    if (auth == false) {
      dio.options.headers['Authorization'] = isIncomplete == false
          ? "Bearer ${localStorage.read('token')}"
          : "Bearer ${localStorage.read('tokenWithoutVerify')}";
    }
    try {
      var response = await dio.put(
        fullUrl ?? baseUrl + url,
        data: formData,
        options: multipart == true
            ? Options(
                headers: {
                  Headers.acceptHeader: "application/json",
                },
                contentType: 'multipart/form-data',
              )
            : Options(
                headers: {
                  Headers.acceptHeader: "application/json",
                },
              ),
      );

      if (isShowLoading == true) {
        hideLoader();
      }
      return response;
    } on DioException catch (e) {
      // Hide loader immediately on error
      if (isShowLoading == true) {
        hideLoader();
      }

      if (kDebugMode) {
        debugPrint(baseUrl + url);
        debugPrint("PUT Error Response: ${e.response}");
      }

      if (e.type == DioErrorType.unknown) {
        AppSnackbar.showError(
          title: 'Network Error',
          message: 'No Internet connection',
        );
        throw FetchDataException('No Internet connection');
      } else {
        if (e.response != null) {
          // Don't show snackbar here, let _returnResponse handle it
            if (isShowLoading == true) {
        hideLoader();
      }
          return e.response;
          
        } else {
          AppSnackbar.showError(
            title: 'Error',
            message: 'An unexpected error occurred',
          );
          rethrow;
        }
      }
    } catch (e) {
      // Hide loader for any other unexpected errors
      if (isShowLoading == true) {
        hideLoader();
      }
      rethrow;
    }
  }

  showLoader() {
    if (!_isLoaderShowing) {
      _isLoaderShowing = true;
      
      // Set a timeout to automatically hide loader after 30 seconds
      _loaderTimeoutTimer?.cancel();
      _loaderTimeoutTimer = Timer(const Duration(seconds: 30), () {
        if (_isLoaderShowing) {
          forceHideLoader();
          if (kDebugMode) {
            debugPrint("Loader timeout - automatically hidden");
          }
        }
      });
      
      Future.delayed(Duration.zero, () {
        Get.dialog(
          barrierDismissible: false,
          const PopScope(
            canPop: false,
            child: AlertDialog(
              elevation: 0,
              backgroundColor: Colors.transparent,
              content: Center(
                  child: CircularProgressIndicator(
                strokeWidth: 3.0,
                color: AppColors.white,
                backgroundColor: Colors.transparent,
              )),
            ),
          ),
        );
      });
    }
  }

  hideLoader() {
    if (_isLoaderShowing) {
      _isLoaderShowing = false;
      _loaderTimeoutTimer?.cancel();
      if (Get.isDialogOpen == true) {
        Get.back();
      }
    }
  }
  
  // Force hide loader in case of any issues
  forceHideLoader() {
    _isLoaderShowing = false;
    _loaderTimeoutTimer?.cancel();
    if (Get.isDialogOpen == true) {
      Get.back();
    }
  }
}
