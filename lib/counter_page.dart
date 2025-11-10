import 'package:flutter/material.dart';
import 'package:flutter_getx_practice/counter_controller.dart';
import 'package:get/get.dart';

class CounterPage extends StatelessWidget {
  const CounterPage({super.key});

  @override
  Widget build(BuildContext context) {
    final counterController = Get.put(CounterController());

    return Scaffold(
      appBar: AppBar(title: Text('카운터')),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Spacer(flex: 3),
          Obx(
            () => Text(
              '${counterController.num.value}', //num은 Rxint, int X, Rx 타입을 쓸 때 .value 꼭!!
              style: TextStyle(fontSize: 35),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(
                onPressed: () {
                  counterController.removenum(); //counterController 안에 속해 있는 removenum 메서드 호출
                },
                child: Icon(Icons.remove),
              ),
              SizedBox(width: 5),
              ElevatedButton(
                onPressed: () {
                  counterController.addNum();
                },
                child: Icon(Icons.add),
              ),
            ],
          ),
          ElevatedButton(
            onPressed: () {
              counterController.reset();
            },
            child: Text('reset'),
          ),
          Spacer(flex: 4),
        ],
      ),
    );
  }
}
