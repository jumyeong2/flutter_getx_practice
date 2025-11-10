import 'package:get/get.dart';

class CounterController extends GetxController {
  var num = 0.obs; //int 값이 아니라, RxInt 값으로 변경
  void addNum() {
    num.value++;
  }

  void removenum() {
    num.value--;
  }

  void reset() {
    num.value = 0;
  }
}
