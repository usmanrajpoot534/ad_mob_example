import 'package:ad_mob_example/constants/secrets.dart';
import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

class AppOpenAdPage extends StatefulWidget {
  const AppOpenAdPage({super.key});

  @override
  State<AppOpenAdPage> createState() => _AppOpenAdPageState();
}

class _AppOpenAdPageState extends State<AppOpenAdPage> with WidgetsBindingObserver {
  AppOpenAd? _appOpenAd;
  bool _isShowingAd = false;

  /// Loads an AppOpenAd.
  void _loadAd() {
    AppOpenAd.load(
      adUnitId: AppSecrets.APP_OPEN_UNIT_ID,
      request: const AdRequest(),
      adLoadCallback: AppOpenAdLoadCallback(
        onAdLoaded: (ad) {
          setState(() {
            _appOpenAd = ad;
            debugPrint('AppOpenAd loaded.');
          });
        },
        onAdFailedToLoad: (error) {
          debugPrint('AppOpenAd failed to load: $error');
        },
      ),
    );
  }

  /// Shows the AppOpenAd if available.
  void _showAdIfAvailable() {
    if (_appOpenAd == null || _isShowingAd) {
      debugPrint('App open ad is not ready yet or already showing.');
      _loadAd(); // Preload the next ad
      return;
    }

    _appOpenAd!.fullScreenContentCallback = FullScreenContentCallback(
      onAdShowedFullScreenContent: (ad) {
        _isShowingAd = true;
        debugPrint('$ad onAdShowedFullScreenContent');
      },
      onAdDismissedFullScreenContent: (ad) {
        _isShowingAd = false;
        ad.dispose();
        _appOpenAd = null;
        _loadAd(); // Preload the next ad
        debugPrint('$ad onAdDismissedFullScreenContent');
      },
      onAdFailedToShowFullScreenContent: (ad, error) {
        _isShowingAd = false;
        ad.dispose();
        _appOpenAd = null;
        _loadAd(); // Preload the next ad
        debugPrint('$ad onAdFailedToShowFullScreenContent: $error');
      },
    );
    _appOpenAd!.show();
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _loadAd(); // Load the first ad
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _showAdIfAvailable();
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('App Open Ad Page')),
      body: Center(
        child: Column(
          mainAxisSize: .min,
          spacing: 24,
          children: [
            Text('This is the App Open Ad Page'),
            ElevatedButton(onPressed: _showAdIfAvailable, child: const Text('Show App Open Ad')),
          ],
        ),
      ),
    );
  }
}
