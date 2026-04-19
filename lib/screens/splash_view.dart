import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:periodic_table/screens/periodic_table_screen.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> {

  @override
  void initState(){
    super.initState();

    // Navigate after delay
    Timer(Duration(seconds: 4), (){
      Get.offAll( ()=> PeriodicTableScreen());
    });
  }


  @override
  Widget build(BuildContext context) {

    /// custom width size
    // double appWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: Colors.white,

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              height: 150.0,
              width: 150.0,
              decoration: BoxDecoration(
                //
              ),

              child: Image.asset(
                "assets/icon/periodic_table.png",
              ),
            ),

            SizedBox(height: 30.0),

            CircularProgressIndicator(
              color: Color(0xFF00D9FF),
              strokeWidth: 3.0,
            ),

            SizedBox(height: 150.0),

            Container(
              height: 250.0,
              width: 250.0,
              decoration: BoxDecoration(),

              child: Image.asset(
                "assets/icon/power_by1.png",
              ),
            ),


          ],
        ),
      ),

    );
  }
}
