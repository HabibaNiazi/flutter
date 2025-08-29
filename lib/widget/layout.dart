import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:gekijo/home/animation.dart';
import 'package:gekijo/home/history.dart';
import 'package:gekijo/home/home.dart';
import 'package:gekijo/home/movie.dart';
import 'package:gekijo/home/profile.dart';
import 'package:gekijo/home/tv_shows.dart';

class LayOut extends StatefulWidget {
   final Widget? child; // extra page like MovieDetail
  const LayOut({super.key, this.child});

  @override
  State<LayOut> createState() => _LayOutState();
}

class _LayOutState extends State<LayOut> {
  int _selectedIndex = 0;
  // Helper function to map _selectedIndex to BottomNavigationBar index
int getBottomNavIndex(int pageIndex) {
  switch (pageIndex) {
    case 0: return 0; // Home
    case 1: return 1; // History
    case 3: return 2; // Profile
    default: return 0; // fallback
  }
}


  // Pages for bottom navbar
  final List<Widget> _pages = const [
    Home(),
    History(),
    Movie(),
    Profile(),
    Anime(),
    TvShows(),
    
    ];

    

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

  bool hideAppBarSmallScreen = 
      (screenWidth <= 437 && ( _selectedIndex == 3));
    return Scaffold(
      extendBodyBehindAppBar: true,
      
      appBar: hideAppBarSmallScreen
        ? null  // 🔥 No AppBar for History/Profile on small screen
        : AppBar(
        backgroundColor: Colors.transparent,
        title: Text(
          "Gekijō",
          style: TextStyle(
            fontWeight: FontWeight.w900,
            fontSize: 20,
            color: Colors.white,
            fontFamily: 'bebasNeue',
          ),
        ),

        //menubar_ka_color_white
        iconTheme: IconThemeData(color: Colors.white),
        // search_bar
        actions: [
          Builder(
            builder: (context) {
              final screenWidth = MediaQuery.of(context).size.width;

              // Show search bar only if width >= 366
              if (screenWidth >= 366) {
                return Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: 8,
                    horizontal: 10,
                  ),
                  child: SizedBox(
                    width: 200,
                    height: 30,
                    child: TextFormField(
                      style: const TextStyle(fontSize: 14, color: Colors.white),
                      decoration: InputDecoration(
                        hintText: "Search",
                        hintStyle: const TextStyle(
                          fontSize: 14,
                          color: Colors.white70,
                        ),
                        filled: true,
                        fillColor: Colors.white.withValues(alpha: 0.2),
                        prefixIcon: SizedBox(
                          width: 50,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(
                                Icons.search,
                                size: 18,
                                color: Colors.white,
                              ),
                              Container(
                                width: 1,
                                height: 18,
                                color: Colors.white,
                                margin: const EdgeInsets.only(left: 8),
                              ),
                            ],
                          ),
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 0,
                        ),
                        border: OutlineInputBorder(
                          borderSide: BorderSide.none,
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                    ),
                  ),
                );
              } else {
                return const SizedBox(); // hide search bar for small screens
              }
            },
          ),
        ],
      ),

      //menubar_k_click_par_drawer_khuly_ga
      drawer: SafeArea(
        child: Drawer(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.zero),
          width: 200,
          //color_transperent_ho_ga
          backgroundColor: Colors.transparent,
          //Clip_karna_zaroori_hai_warna_blur_poore_screen_pe_lag_jaata
          child: ClipRRect(
            child: BackdropFilter(
              //blurr_kitna_chahiye_hai
              filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
              child: Container(
                //translucent_layer
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter, // upar se start

                    end: Alignment.bottomCenter, // nichy end
                    colors: [
                      Color(0xFFA77693), // Upar ka color
                      Color(0xFF174871), // Nichy ka color
                    ],
                  ),
                ),

                child: ListView(
                  padding: EdgeInsets.zero,
                  children: [
                    // DrawerHeader and ListTiles
                    const SizedBox(
                      height: 65,
                      child: DrawerHeader(
                        child: Text(
                          "Gekijō",
                          style: TextStyle(color: Colors.white, fontSize: 24),
                        ),
                      ),
                    ),
                    // Show search bar only on small screens
                    Builder(
                      builder: (context) {
                        final screenWidth = MediaQuery.of(context).size.width;
                        if (screenWidth < 366) {
                          return Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 8,
                            ),
                            child: SizedBox(
                              height: 35,
                              child: TextFormField(
                                style: const TextStyle(
                                  fontSize: 14,
                                  color: Colors.white,
                                ),
                                decoration: InputDecoration(
                                  hintText: "Search",
                                  hintStyle: const TextStyle(
                                    fontSize: 14,
                                    color: Colors.white,
                                  ),
                                  filled: true,
                                  fillColor: Colors.white.withValues(
                                    alpha: 0.2,
                                  ),
                                  prefixIcon: SizedBox(
                                    width: 50,
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        const Icon(
                                          Icons.search,
                                          size: 18,
                                          color: Colors.white,
                                        ),
                                        Container(
                                          width: 1,
                                          height: 18,
                                          color: Colors.white,
                                          margin: const EdgeInsets.only(
                                            left: 8,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  contentPadding: const EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 0,
                                  ),
                                  border: OutlineInputBorder(
                                    borderSide: BorderSide.none,
                                    borderRadius: BorderRadius.circular(30),
                                  ),
                                ),
                              ),
                            ),
                          );
                        } else {
                          return const SizedBox(); // hide search for large screens
                        }
                      },
                    ),

                    ListTile(
                      leading: Image.asset(
                        "assets/menu/movie.png",
                        width: 24,
                        height: 24,
                        fit: BoxFit.contain,
                      ),
                      title: const Text(
                        "Movies",
                        style: TextStyle(color: Colors.white),
                      ),
                      onTap: () {
                        setState(() => _selectedIndex = 2); // Movies index
                        Navigator.pop(context); // close drawer
                      },
                    ),
                    ListTile(
                      leading: Image.asset(
                        "assets/menu/animation.png",
                        width: 24,
                        height: 24,
                        fit: BoxFit.contain,
                      ),
                      title: const Text(
                        "Animation",
                        style: TextStyle(color: Colors.white),
                      ),
                      
                      onTap: () {
                        setState(() => _selectedIndex = 4); // Animation index
                        Navigator.pop(context);
                      },
                    ),
                    ListTile(
                      leading: Image.asset(
                        "assets/menu/tvshow.png",
                        width: 24,
                        height: 24,
                        fit: BoxFit.contain,
                      ),
                      title: const Text(
                        "TV shows",
                        style: TextStyle(color: Colors.white),
                      ),
                      onTap: () {
                        setState(() => _selectedIndex = 5
                        ); // TV index
                        Navigator.pop(context);
                      },
                    ),

                    // Show Home, History, Profile only on large screen
                    Builder(
                      builder: (context) {
                        final screenWidth = MediaQuery.of(context).size.width;
                        if (screenWidth > 437) {
                          return Column(
                            children: [
                              ListTile(
                                leading: const Icon(
                                  Icons.home,
                                  color: Colors.white,
                                ),
                                title: const Text(
                                  "Home",
                                  style: TextStyle(color: Colors.white),
                                ),
                                onTap: () {
                                  setState(() => _selectedIndex = 0);
                                  Navigator.pop(context);
                                },
                              ),
                              ListTile(
                                leading: const Icon(
                                  Icons.history,
                                  color: Colors.white,
                                ),
                                title: const Text(
                                  "History",
                                  style: TextStyle(color: Colors.white),
                                ),
                                onTap: () {
                                  setState(() => _selectedIndex = 1);
                                  Navigator.pop(context);
                                },
                              ),
                              ListTile(
                                leading: const Icon(
                                  Icons.person,
                                  color: Colors.white,
                                ),
                                title: const Text(
                                  "Profile",
                                  style: TextStyle(color: Colors.white),
                                ),
                                onTap: () {
                                  setState(() => _selectedIndex = 3);
                                  Navigator.pop(context);
                                },
                              ),
                            ],
                          );
                        }
                        return const SizedBox();
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),

     body: widget.child ?? _pages[_selectedIndex],


    bottomNavigationBar: Builder(
  builder: (context) {
    final screenWidth = MediaQuery.of(context).size.width;
    if (screenWidth <= 437) {
      return Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              const Color(0xFFA77693).withValues(alpha:0.85),
              const Color(0xFF174871).withValues(alpha:0.85),
            ],
          ),
        ),
        child: BottomNavigationBar(
          currentIndex: getBottomNavIndex(_selectedIndex), // ← map here
          onTap: (index) {
            setState(() {
              if (index == 0) _selectedIndex = 0; // Home
              if (index == 1) _selectedIndex = 1; // History
              if (index == 2) _selectedIndex = 3; // Profile
            });
          },
          backgroundColor: Colors.transparent,
          selectedItemColor: Colors.white,
          unselectedItemColor: Colors.white70,
          elevation: 0,
          type: BottomNavigationBarType.fixed,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home),
              label: "Home",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.history),
              label: "History",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person),
              label: "Profile",
            ),
          ],
        ),
      );
    }
    return const SizedBox.shrink();
  },
),

    );
  }
}
