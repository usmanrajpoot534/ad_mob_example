import 'package:ad_mob_example/pages/home_page.dart';
import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  // Set test device IDs
  RequestConfiguration requestConfiguration = RequestConfiguration(
    testDeviceIds: ["8E3016315AD059012E04CA592AD5E976"],
  );

  MobileAds.instance.updateRequestConfiguration(requestConfiguration);

  MobileAds.instance.initialize();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(brightness: .dark),
      home: const HomePage(),
    );
  }
}
