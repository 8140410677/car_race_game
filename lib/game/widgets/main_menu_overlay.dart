import 'package:flame/game.dart';
import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:car_race_game/game/car_race.dart';
import 'package:car_race_game/game/widgets/widgets.dart';

class MainMenuOverlay extends StatefulWidget {
  const MainMenuOverlay(this.game, {super.key});
  final Game game;

  @override
  State<MainMenuOverlay> createState() => _MainMenuOverlayState();
}

class _MainMenuOverlayState extends State<MainMenuOverlay> {
  InterstitialAd? _interstitialAd;
  bool _isAdReady = false;

  @override
  void initState() {
    super.initState();
    _loadInterstitialAd();
  }

  void _loadInterstitialAd() {
    InterstitialAd.load(
      adUnitId: 'ca-app-pub-3020088528981821/8223268934',
      request: const AdRequest(),
      adLoadCallback: InterstitialAdLoadCallback(
        onAdLoaded: (ad) {
          _interstitialAd = ad;
          _isAdReady = true;

          _interstitialAd!.setImmersiveMode(true);

          _interstitialAd!.fullScreenContentCallback =
              FullScreenContentCallback(
                onAdDismissedFullScreenContent: (ad) {
                  ad.dispose();
                  _isAdReady = false;
                  _loadInterstitialAd(); // preload next
                },
                onAdFailedToShowFullScreenContent: (ad, error) {
                  ad.dispose();
                  _isAdReady = false;
                  _loadInterstitialAd();
                },
              );
          print("Interstitial Loaded");
        },
        onAdFailedToLoad: (error) {
          print("Interstitial Failed: $error");
          _isAdReady = false;
        },
      ),
    );
  }


  void _showAdAndStartGame(Character character) {
    CarRace game = widget.game as CarRace;

    void startGame() {
      game.gameManager.selectCharacter(character);
      game.startGame();
    }

    if (_isAdReady && _interstitialAd != null) {
      _interstitialAd!.show();
      startGame();
    } else {
      startGame();
    }
  }


  @override
  void dispose() {
    _interstitialAd?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, constraints) {
      final characterWidth = constraints.maxWidth / 7;

      final TextStyle titleStyle = (constraints.maxWidth > 830)
          ? Theme.of(context).textTheme.displayLarge!
          : Theme.of(context).textTheme.displaySmall!;

      return Material(
        color: Theme.of(context).colorScheme.background,
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Center(
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    'F1 Car Race',
                    style: titleStyle.copyWith(height: .8),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 20),
                  Text(
                    'Select your Car Model:',
                    style: Theme.of(context).textTheme.headlineSmall!,
                  ),
                  const SizedBox(height: 60),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      CharacterButton(
                        character: Character.tesla,
                        characterWidth: characterWidth,
                        onSelectChar: () =>
                            _showAdAndStartGame(Character.tesla),
                      ),
                      CharacterButton(
                        character: Character.farari,
                        characterWidth: characterWidth,
                        onSelectChar: () =>
                            _showAdAndStartGame(Character.farari),
                      ),
                    ],
                  ),

                  const SizedBox(height: 60),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CharacterButton(
                        character: Character.lambo,
                        characterWidth: characterWidth,
                        onSelectChar: () =>
                            _showAdAndStartGame(Character.lambo),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    });
  }
}
