import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:provider/provider.dart';
import '../view_model/home_view_model.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final homeViewModel = Provider.of<HomeViewModel>(context);

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.blue,
        title: const Text('Google Ads'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: homeViewModel.showInterstitialAd,
              child: const Text('Show Interstitial Ad'),
            ),
            ElevatedButton(
              onPressed: homeViewModel.showRewardedAd,
              child: const Text('Show Rewarded Ad'),
            ),
          ],
        ),
      ),
      bottomNavigationBar: homeViewModel.isBannerAdReady
          ? SizedBox(
        height: homeViewModel.bannerAd.size.height.toDouble(),
        width: homeViewModel.bannerAd.size.width.toDouble(),
        child: AdWidget(ad: homeViewModel.bannerAd),
      )
          : null,
    );
  }
}
