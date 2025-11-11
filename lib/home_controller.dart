import 'package:get/get.dart';

class HomeController extends GetxController {
  var hello = "안녕".obs;
  void change() {
    hello.value = '${hello.value}하세요';
  }
}
