import 'package:flutter/material.dart';
import 'package:gekijo/widget/layout.dart';

class Onboarding extends StatefulWidget {
  const Onboarding({super.key});

  @override
  State<Onboarding> createState() => _OnboardingState();
}

class _OnboardingState extends State<Onboarding> {
  final PageController _controller =
      PageController(); //pata_chalta_hai_k_konsy_page_mai_hai_pageview_k_liye
  int _currentPage = 0; //ye_dotes_k_liye_hai_k_abhi_konsy_page_mai_hain
  //is_mai_sab_pages_hain
  final List<Widget> _pages = [
    // 🟢 Page 1
    Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SizedBox(
          height: 200,
          child: Stack(
            alignment: Alignment.center,
            children: [
              Transform.translate(
                offset: const Offset(-70, 10),
                child: Transform.rotate(
                  angle: -0.2,
                  child: Image.asset("assets/images_onboarding/action.jpg", height: 200),
                ),
              ),
              Transform.translate(
                offset: const Offset(70, 10),
                child: Transform.rotate(
                  angle: 0.2,
                  child: Image.asset("assets/images_onboarding/horror.jpg", height: 200),
                ),
              ),
              Image.asset("assets/images_onboarding/anime.jpg", height: 260),
            ],
          ),
        ),
        const SizedBox(height: 60),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 20),
          child: Text(
            "Stream Movies, Animes, and Dramas from\n every genre – all in one place.",
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    ),

    // 🟢 Page 2
    Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Image.asset(
          "assets/images_onboarding/languages.png",
          height: 200, // adjust height as needed
        ),
        const SizedBox(height: 30), // space between image and text
         const Padding(
          padding: EdgeInsets.symmetric(horizontal: 20),
          child: Text(
            "Watch in any language with subtitles & dubbing.",
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    ),

    // 🟢 Page 3
    Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Image.asset(
          "assets/images_onboarding/history.png",
          height: 200, // adjust height as needed
        ),
        const SizedBox(height: 30), // space between image and text
         const Padding(
          padding: EdgeInsets.symmetric(horizontal: 20),
          child: Text(
            "Continue watching right where you left off.",
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    ),
   
  ];
  //is_sy_smooth_transition_hoti_hai_aur_agar_last_page_mai_hain_to_next_sy_homepage_mai_jaty_hain
  void _nextPage() {
    if (_currentPage < _pages.length - 1) {
      _controller.nextPage(
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
    } else {
      // Last page → Home
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const LayOut()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFA77693), Color(0xFF174871)],
          ),
        ),

        child: Stack(
          //stack_ek_k_upar_ek_rakhta_hai
          alignment: Alignment.bottomCenter,
          children: [
            PageView.builder(
              controller: _controller,
              itemCount: _pages.length,
              onPageChanged: (index) {
                setState(() {
                  _currentPage = index;
                });
              },
              itemBuilder: (context, index) => _pages[index],
            ),

            // Dots + Next button
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // 🟢 Dots indicator
                  Row(
                    children: List.generate(
                      _pages.length,
                      (index) => Container(
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        width: _currentPage == index ? 12 : 8,
                        height: _currentPage == index ? 12 : 8,
                        decoration: BoxDecoration(
                          color: _currentPage == index
                              ? Colors.white
                              : Colors.white54,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                  ),

                  // 🟢 Next Button
                  ElevatedButton(
                    onPressed: _nextPage,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: Colors.black,
                    ),
                    child: Text(
                      _currentPage == _pages.length - 1
                          ? "Get Started"
                          : "Next", //agar_last_page_mai_ho_to_get_stated_hojay_ga
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
