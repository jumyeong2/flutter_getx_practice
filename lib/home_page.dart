import 'package:flutter/material.dart';
import 'package:flutter_getx_practice/counter_page.dart';
import 'package:get/get.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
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
          ],
        ),
      ),
    );
  }
}
