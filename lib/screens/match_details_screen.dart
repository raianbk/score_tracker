
import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:provider/provider.dart';
import '../models/match_model.dart';
import '../services/firestore_service.dart';
import '../services/ad_mob_service.dart';

class MatchDetailsScreen extends StatefulWidget {
  final String matchId;

  const MatchDetailsScreen({Key? key, required this.matchId}) : super(key: key);

  @override
  State<MatchDetailsScreen> createState() => _MatchDetailsScreenState();
}

class _MatchDetailsScreenState extends State<MatchDetailsScreen> {
  InterstitialAd? _interstitialAd;

  @override
  void initState() {
    super.initState();
    _loadInterstitial();
  }

  void _loadInterstitial() {
    final adMobService = Provider.of<AdMobService>(context, listen: false);
    adMobService.loadInterstitialAd(
      onAdLoaded: (ad) {
         _interstitialAd = ad;
         _showInterstitial();
      },
      onAdFailedToLoad: (error) {
        // Handle error
      }
    );
  }

  void _showInterstitial() {
    if (_interstitialAd != null) {
      _interstitialAd!.show();
      _interstitialAd = null;
    }
  }

  @override
  Widget build(BuildContext context) {
    final firestoreService = Provider.of<FirestoreService>(context, listen: false);

    return Scaffold(
      appBar: AppBar(title: const Text('Match Details')),
      body: StreamBuilder<MatchModel>(
        stream: firestoreService.getMatchStream(widget.matchId),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
             return const Center(child: Text('Error loading match details'));
          }
          if (!snapshot.hasData) {
            return const Center(child: Text('Match not found'));
          }

          final match = snapshot.data!;
          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 20),
                Text(match.status, style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Column(
                      children: [
                        Text(match.team1, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                        Text(match.score1, style: const TextStyle(fontSize: 20)),
                      ],
                    ),
                    const Text('VS', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: Colors.grey)),
                    Column(
                      children: [
                        Text(match.team2, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                        Text(match.score2, style: const TextStyle(fontSize: 20)),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 30),
                Text('Overs: ${match.overs}', style: const TextStyle(fontSize: 18)),
                const SizedBox(height: 10),
                Text(match.toss, style: const TextStyle(fontSize: 16, fontStyle: FontStyle.italic)),
              ],
            ),
          );
        },
      ),
    );
  }
}
