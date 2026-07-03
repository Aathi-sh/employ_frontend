import 'package:get/get.dart';

class AppController extends GetxController {
  final RxString currentRoute = '/employees'.obs;

  void changeRoute(String route) {
    currentRoute.value = route;
  }
}
