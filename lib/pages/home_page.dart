import 'package:flutter/material.dart';

import 'app_open_ad_page.dart';
import 'banner_ad_page.dart';
import 'interstitial_ad_page.dart';
import 'native_ad_page.dart';
import 'rewarded_ad_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home Page')),
      body: Padding(
        padding: .all(24),
        child: Column(
          mainAxisAlignment: .center,
          crossAxisAlignment: .stretch,
          spacing: 24,
          children: [
            _adPageButton(context, 'Banner Ad Page', const BannerAdPage()),
            _adPageButton(context, 'Interstitial Ad Page', const InterstitialAdPage()),
            _adPageButton(context, 'Rewarded Ad Page', const RewardedAdPage()),
            _adPageButton(context, 'Native Ad Page', const NativeAdPage()),
            _adPageButton(context, 'App Open Ad Page', const AppOpenAdPage()),
          ],
        ),
      ),
    );
  }

  Widget _adPageButton(BuildContext context, String title, Widget page) {
    return ElevatedButton(
      onPressed: () {
        Navigator.push(context, MaterialPageRoute(builder: (context) => page));
      },
      child: Text(title),
    );
  }
}
