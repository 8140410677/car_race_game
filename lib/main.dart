import 'package:flame/game.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:car_race_game/game/car_race.dart';
import 'package:car_race_game/game/utils/color_theme.dart';
import 'package:car_race_game/game/widgets/game_over_overlay.dart';
import 'package:car_race_game/game/widgets/game_overlay.dart';
import 'package:car_race_game/game/widgets/main_menu_overlay.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await MobileAds.instance.initialize();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Car Race',
      debugShowCheckedModeBanner: false,
      themeMode: ThemeMode.dark,
      theme: ThemeData(
        colorScheme: lightColorScheme,
        useMaterial3: true,
      ),
      darkTheme: ThemeData(
        colorScheme: darkColorScheme,
        textTheme: GoogleFonts.audiowideTextTheme(ThemeData.dark().textTheme),
        useMaterial3: true,
      ),
      home: const CarRaceHomePage(),
    );
  }
}

final Game game = CarRace();

class CarRaceHomePage extends StatefulWidget {
  const CarRaceHomePage({super.key});

  @override
  State<CarRaceHomePage> createState() => _CarRaceHomePageState();
}

class _CarRaceHomePageState extends State<CarRaceHomePage> {
  BannerAd? _bannerAd;
  bool isAdLoaded = false;

  @override
  void initState() {
    super.initState();

    _bannerAd = BannerAd(
      adUnitId: 'ca-app-pub-3020088528981821/5859897264',
      size: AdSize.banner,
      request: const AdRequest(),
      listener: BannerAdListener(
        onAdLoaded: (ad) {
          setState(() {
            isAdLoaded = true;
          });
        },
        onAdFailedToLoad: (ad, error) {
          print("Ad failed to load: $error");
          ad.dispose();
        },
      ),
    );

    _bannerAd!.load();
  }

  @override
  void dispose() {
    _bannerAd?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      body: Column(
        children: [
          Expanded(
            child: Center(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  return Container(
                    constraints: const BoxConstraints(
                      maxWidth: 800,
                      minWidth: 800,
                    ),
                    child: GameWidget(
                      game: game,
                      overlayBuilderMap: <String,
                          Widget Function(BuildContext, Game)>{
                        'gameOverlay': (context, game) => GameOverlay(game),
                        'mainMenuOverlay': (context, game) =>
                            MainMenuOverlay(game),
                        'gameOverOverlay': (context, game) =>
                            GameOverOverlay(game),
                      },
                    ),
                  );
                },
              ),
            ),
          ),
          if (isAdLoaded)
            SizedBox(
              height: 50,
              width: double.infinity,
              child: AdWidget(ad: _bannerAd!),
            ),
        ],
      ),
    );
  }
}
