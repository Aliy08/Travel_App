import 'dart:async';
import 'package:flutter/material.dart';
import '../auth/login_screen.dart';



class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  late PageController _pageController;
  int _currentIndex = 0;
  Timer? _timer;

  final List<Map<String, String>> splashData = [
    {
      "image": "assets/images/utama1.png",
      "title": "Adventure awaits out there",
      "subtitle": "Start your journey today!",
      "desc":
          "Begin your journey into a world full of adventure, culture, and hidden wonders waiting to be found.",
    },
    {
      "image": "assets/images/utama2.png",
      "title": "Discover new destinations",
      "subtitle": "Explore the unseen places",
      "desc":
          "Explore breathtaking destinations and uncover unique experiences around every corner.",
    },
    {
      "image": "assets/images/utama3.png",
      "title": "Travel smarter",
      "subtitle": "Plan with confidence",
      "desc":
          "Plan your trips effortlessly with smart tools designed to make every journey smooth.",
    },
    {
      "image": "assets/images/utama4.png",
      "title": "Create unforgettable memories",
      "subtitle": "Moments that last forever",
      "desc":
          "Capture moments, build memories, and enjoy experiences that stay with you for life.",
    },
  ];

  @override
  void initState() {
    super.initState();
    _pageController = PageController();

    _timer = Timer.periodic(
      const Duration(seconds: 3),
      (timer) {
        if (_currentIndex < splashData.length - 1) {
          _currentIndex++;
        } else {
          _currentIndex = 0;
        }

        _pageController.animateToPage(
          _currentIndex,
          duration: const Duration(milliseconds: 500),
          curve: Curves.easeInOut,
        );
      },
    );
  }

  @override
  void dispose() {
    _timer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            children: [
              const SizedBox(height: 16),

              // INDICATOR BAR ATAS
              Row(
                children: List.generate(
                  splashData.length,
                  (index) => Expanded(
                    child: Container(
                      height: 4,
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      decoration: BoxDecoration(
                        color: _currentIndex == index
                            ? Colors.blue
                            : Colors.grey.shade300,
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 32),

              // SLIDER GAMBAR
              Expanded(
                flex: 5,
                child: PageView.builder(
                  controller: _pageController,
                  itemCount: splashData.length,
                  onPageChanged: (index) {
                    setState(() {
                      _currentIndex = index;
                    });
                  },
                  itemBuilder: (context, index) {
                    return Image.asset(
                      splashData[index]["image"]!,
                      fit: BoxFit.contain,
                    );
                  },
                ),
              ),

              const SizedBox(height: 24),

              // TEXT UTAMA
              Text(
                splashData[_currentIndex]["title"]!,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                ),
              ),

              const SizedBox(height: 8),

              Text(
                splashData[_currentIndex]["subtitle"]!,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),

              const SizedBox(height: 12),

              // DESKRIPSI
              Text(
                splashData[_currentIndex]["desc"]!,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey.shade600,
                ),
              ),

              const SizedBox(height: 32),

              // BUTTON
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const LoginScreen(),
                      ),
                    );
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: const [
                      Text(
                        "Get Started",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(width: 8),
                      Icon(Icons.arrow_forward, color: Colors.white),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 12),

              // TEXT PERSETUJUAN
              Text(
                "Dengan melanjutkan, kamu setuju bahwa pihak lain memakai data aplikasi untuk meningkatkan pengalaman di aplikasi.",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 11,
                  color: Colors.grey.shade500,
                ),
              ),

              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}
