import '../core/constants/assets.dart';

class SplashItem {
  final String title;
  final String subtitle;
  final String image;

  SplashItem({
    required this.title,
    required this.subtitle,
    required this.image,
  });
}

final List<SplashItem> splashItems = [
  SplashItem(
    title: "Adventure Awaits",
    subtitle: "Start your journey today",
    image: AppAssets.splash1,
  ),
  SplashItem(
    title: "Explore The World",
    subtitle: "Find new places & culture",
    image: AppAssets.splash2,
  ),
  SplashItem(
    title: "Best Destinations",
    subtitle: "Popular places for you",
    image: AppAssets.splash3,
  ),
  SplashItem(
    title: "Easy Traveling",
    subtitle: "Plan trips effortlessly",
    image: AppAssets.splash4,
  ),
];
