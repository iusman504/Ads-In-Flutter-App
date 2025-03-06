import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

class HomeViewModel extends ChangeNotifier {
  late BannerAd _bannerAd;
  bool _isBannerAdReady = false;

  InterstitialAd? _interstitialAd;
  bool _isInterstitialAdReady = false;

  RewardedAd? _rewardedAd;
  bool _isRewardedAdReady = false;

  AppOpenAd? _appOpenAd;
  bool _isAppOpenAdReady = false;

  HomeViewModel() {
    _loadBannerAd();
    _loadInterstitialAd();
    _loadRewardedAd();
    _loadAppOpenAd();
  }

  bool get isBannerAdReady => _isBannerAdReady;
  bool get isInterstitialAdReady => _isInterstitialAdReady;
  bool get isRewardedAdReady => _isRewardedAdReady;
  bool get isAppOpenAdReady => _isAppOpenAdReady;
  BannerAd get bannerAd => _bannerAd;


  void _loadBannerAd() {
    _bannerAd = BannerAd(
      size: AdSize.banner,
      adUnitId: 'ca-app-pub-3940256099942544/6300978111',
      listener: BannerAdListener(
        onAdLoaded: (_) {
          _isBannerAdReady = true;
          notifyListeners();
        },
        onAdFailedToLoad: (ad, error) {
          debugPrint("Banner Ad Failed: ${error.message}");
          ad.dispose();
          _isBannerAdReady = false;
          notifyListeners();
        },
      ),
      request: const AdRequest(),
    );
    _bannerAd.load();
  }


  void _loadInterstitialAd() {
    InterstitialAd.load(
      adUnitId: 'ca-app-pub-3940256099942544/1033173712',
      request: const AdRequest(),
      adLoadCallback: InterstitialAdLoadCallback(
        onAdLoaded: (ad) {
          _interstitialAd = ad;
          _isInterstitialAdReady = true;
          notifyListeners();
        },
        onAdFailedToLoad: (error) {
          debugPrint("Interstitial Ad Failed: ${error.message}");
          _isInterstitialAdReady = false;
          notifyListeners();
        },
      ),
    );
  }

  void showInterstitialAd() {
    if (_isInterstitialAdReady && _interstitialAd != null) {
      _interstitialAd!.fullScreenContentCallback = FullScreenContentCallback(
        onAdDismissedFullScreenContent: (ad) {
          ad.dispose();
          _isInterstitialAdReady = false;
          _loadInterstitialAd();
          notifyListeners();
        },
      );
      _interstitialAd!.show();
    } else {
      debugPrint("Interstitial Ad is NOT ready yet!");
    }
  }


  void _loadRewardedAd() {
    RewardedAd.load(
      adUnitId: 'ca-app-pub-3940256099942544/5224354917',
      request: const AdRequest(),
      rewardedAdLoadCallback: RewardedAdLoadCallback(
        onAdLoaded: (ad) {
          _rewardedAd = ad;
          _isRewardedAdReady = true;
          notifyListeners();
        },
        onAdFailedToLoad: (error) {
          debugPrint("Rewarded Ad Failed: ${error.message}");
          _isRewardedAdReady = false;
          notifyListeners();
        },
      ),
    );
  }

  void showRewardedAd() {
    if (_isRewardedAdReady && _rewardedAd != null) {
      _rewardedAd!.show(onUserEarnedReward: (ad, reward) {
        debugPrint("User earned reward: ${reward.amount} ${reward.type}");
      });
    } else {
      debugPrint("Rewarded Ad is NOT ready yet!");
    }
  }


  void _loadAppOpenAd() {
    AppOpenAd.load(
      adUnitId: 'ca-app-pub-3940256099942544/9257395921',
      request: const AdRequest(),
      adLoadCallback: AppOpenAdLoadCallback(
        onAdLoaded: (ad) {
          _appOpenAd = ad;
          _isAppOpenAdReady = true;
          notifyListeners();
          _appOpenAd!.show();
        },
        onAdFailedToLoad: (error) {
          debugPrint("App Open Ad Failed: ${error.message}");
          notifyListeners();
        },
      ),
    );
  }

  @override
  void dispose() {
    _bannerAd.dispose();
    _interstitialAd?.dispose();
    _rewardedAd?.dispose();
    _appOpenAd?.dispose();
    super.dispose();
  }
}
