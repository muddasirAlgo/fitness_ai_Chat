import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:get/get.dart';

class ConnectivityController extends GetxController {
  bool isConnected = true;

  @override
  void onInit() {
    super.onInit();
    checkInitialConnectivity();
    Connectivity().onConnectivityChanged.listen((ConnectivityResult result) {
      isConnected = result != ConnectivityResult.none;
      update(); 
    });
  }

  Future<void> checkInitialConnectivity() async {
    final connectivityResult = await Connectivity().checkConnectivity();
    isConnected = connectivityResult != ConnectivityResult.none;
    update();
  }

  Future<bool> checkInternetConnectivity() async {
    final connectivityResult = await Connectivity().checkConnectivity();
    return connectivityResult != ConnectivityResult.none;
  }
}