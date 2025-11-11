import 'package:flutter/material.dart';
import 'package:flutter_getx_practice/counter_page.dart';
import 'package:flutter_getx_practice/home_controller.dart';
import 'package:get/get.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    HomeController homeController = Get.put(HomeController());
    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Obx(
              () => Text('${homeController.hello.value}'),
            ), //반응형 변수 hello를 계속 관찰
            Text(
              "연습",
              style: TextStyle(fontSize: 100, fontWeight: FontWeight.w300),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadiusGeometry.circular(10),
                ),
              ),
              onPressed: () {
                Get.to(() => CounterPage());
              },
              child: Text('카운터'),
            ),
            ElevatedButton(onPressed: () {}, child: Text('점 옮기기')),
            ElevatedButton(onPressed: () {}, child: Text('좌석')),
            ElevatedButton(
              onPressed: () {
                homeController.change();
              },
              child: Text('안녕'),
            ),
          ],
        ),
      ),
    );
  }
}
