import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:periodic_table/screens/splash_view.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  /// off rooted option
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp
  ]);
  
  runApp(PeriodicTable());

}

class PeriodicTable extends StatefulWidget {
  const PeriodicTable({super.key});

  @override
  State<PeriodicTable> createState() => _PeriodicTableState();
}

class _PeriodicTableState extends State<PeriodicTable> {

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: "Periodic Table",
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF0A0E1A),
      ),
      home: SplashView(),
    );
  }
}
