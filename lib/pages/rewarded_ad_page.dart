import 'package:ad_mob_example/constants/secrets.dart';
import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

class RewardedAdPage extends StatefulWidget {
  const RewardedAdPage({super.key});

  @override
  State<RewardedAdPage> createState() => _RewardedAdPageState();
}

class _RewardedAdPageState extends State<RewardedAdPage> {
  late RewardedAd _rewardedAd;
  int _points = 0;

  @override
  void initState() {
    super.initState();
    _loadAd();
  }

  void _loadAd() {
    RewardedAd.load(
      adUnitId: AppSecrets.REWARDED_UNIT_ID,
      request: const AdRequest(),
      rewardedAdLoadCallback: RewardedAdLoadCallback(
        onAdLoaded: (RewardedAd ad) {
          _rewardedAd = ad;
          _rewardedAd.show(
            onUserEarnedReward: (ad, reward) {
              setState(() {
                _points += reward.amount.toInt();
              });
            },
          );
        },
        onAdFailedToLoad: (LoadAdError error) {
          // Handle the error.
          debugPrint('RewardedAd failed to load: $error');
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Rewarded Ad Page')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: 24,
          children: [
            Text('This is the Rewarded Ad Page'),
            Row(
              mainAxisAlignment: .center,
              spacing: 24,
              children: [
                Text('Total Points'),
                Text('$_points', style: TextStyle(color: _points > 0 ? Colors.green : Colors.red)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
