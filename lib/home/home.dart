import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:gekijo/home/movie_detail.dart';
import 'package:gekijo/widget/layout.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final CarouselSliderController _controller = CarouselSliderController();
  int _activeIndex = 0;
  // Instead of only image paths, store movie details
  final List<Map<String, String>> smallScreenMovies = [
    {
      'image': 'assets/prom_queen_small_screen.jpg',
      'videoUrl': 'assets/movies/movie1.mp4',
      'title': 'Horror Night',
      'releaseDate': '2021',
      'genre': 'Horror',
      'season': 'Season 2',
    },
    {
      'image': 'assets/spyXfamily_small_screen.jpg',
      'videoUrl': 'assets/movies/movie1.mp4',
      'title': 'Anime Movie',
      'releaseDate': '2023',
      'genre': 'Anime',
      'season': 'Season 1',
    },
    {
      'image': 'assets/wednesday_small_screen.jpg',
      'videoUrl': 'assets/movies/movie1.mp4',
      'title': 'Action Blast',
      'releaseDate': '2022',
      'genre': 'Action',
      'season': 'Season 3',
    },
    {
      'image': 'assets/prom_queen_small_screen.jpg',
      'videoUrl': 'assets/movies/movie1.mp4',
      'title': 'Horror Night',
      'releaseDate': '2021',
      'genre': 'Horror',
      'season': 'Season 2',
    },
    {
      'image': 'assets/spyXfamily_small_screen.jpg',
      'videoUrl': 'assets/movies/movie1.mp4',
      'title': 'Anime Movie',
      'releaseDate': '2023',
      'genre': 'Anime',
      'season': 'Season 1',
    },
    {
      'image': 'assets/wednesday_small_screen.jpg',
      'videoUrl': 'assets/movies/movie1.mp4',
      'title': 'Action Blast',
      'releaseDate': '2022',
      'genre': 'Action',
      'season': 'Season 3',
    },
    {
      'image': 'assets/prom_queen_small_screen.jpg',
      'videoUrl': 'assets/movies/movie1.mp4',
      'title': 'Horror Night',
      'releaseDate': '2021',
      'genre': 'Horror',
      'season': 'Season 2',
    },
    {
      'image': 'assets/spyXfamily_small_screen.jpg',
      'videoUrl': 'assets/movies/movie1.mp4',
      'title': 'Anime Movie',
      'releaseDate': '2023',
      'genre': 'Anime',
      'season': 'Season 1',
    },
    {
      'image': 'assets/wednesday_small_screen.jpg',
      'videoUrl': 'assets/movies/movie1.mp4',
      'title': 'Action Blast',
      'releaseDate': '2022',
      'genre': 'Action',
      'season': 'Season 3',
    },
    {
      'image': 'assets/prom_queen_small_screen.jpg',
      'videoUrl': 'assets/movies/movie1.mp4',
      'title': 'Horror Night',

      'releaseDate': '2021',
      'genre': 'Horror',
      'season': 'Season 2',
    },
    {
      'image': 'assets/spyXfamily_small_screen.jpg',
      'videoUrl': 'assets/movies/movie1.mp4',
      'title': 'Anime Movie',
      'releaseDate': '2023',
      'genre': 'Anime',
      'season': 'Season 1',
    },
    {
      'image': 'assets/wednesday_small_screen.jpg',
      'videoUrl': 'assets/movies/movie1.mp4',
      'title': 'Action Blast',
      'releaseDate': '2022',
      'genre': 'Action',
      'season': 'Season 3',
    },
    {
      'image': 'assets/prom_queen_small_screen.jpg',
      'videoUrl': 'assets/movies/movie1.mp4',
      'title': 'Horror Night',
      'releaseDate': '2021',
      'genre': 'Horror',
      'season': 'Season 2',
    },
    {
      'image': 'assets/spyXfamily_small_screen.jpg',
      'videoUrl': 'assets/movies/movie1.mp4',
      'title': 'Anime Movie',
      'releaseDate': '2023',
      'genre': 'Anime',
      'season': 'Season 1',
    },
  ];

  final List<Map<String, String>> largeScreenMovies = [
    {
      'image': 'assets/spyxfamily.jpg',
      'videoUrl': 'assets/movies/movie1.mp4',
      'title': 'Spy x Family',
      'releaseDate': '2023',
      'genre': 'Comedy/Action',
      'season': 'Season 2',
    },
    {
      'image': 'assets/prom_queen.jpg',
      'videoUrl': 'assets/movies/movie1.mp4',
      'title': 'Prom Queen',
      'releaseDate': '2022',
      'genre': 'Drama',
      'season': 'Season 1',
    },
    {
      'image': 'assets/wednesday.jpg',
      'videoUrl': 'assets/movies/movie1.mp4',
      'title': 'Wednesday',
      'releaseDate': '2022',
      'genre': 'Mystery',
      'season': 'Season 1',
    },
    {
      'image': 'assets/spyxfamily.jpg',
      'videoUrl': 'assets/movies/movie1.mp4',
      'title': 'Spy x Family',
      'releaseDate': '2023',
      'genre': 'Comedy/Action',
      'season': 'Season 2',
    },
    {
      'image': 'assets/prom_queen.jpg',
      'videoUrl': 'assets/movies/movie1.mp4',
      'title': 'Prom Queen',
      'releaseDate': '2022',
      'genre': 'Drama',
      'season': 'Season 1',
    },
    {
      'image': 'assets/wednesday.jpg',
      'videoUrl': 'assets/movies/movie1.mp4',
      'title': 'Wednesday',
      'releaseDate': '2022',
      'genre': 'Mystery',
      'season': 'Season 1',
    },
    {
      'image': 'assets/spyxfamily.jpg',
      'videoUrl': 'assets/movies/movie1.mp4',
      'title': 'Spy x Family',
      'releaseDate': '2023',
      'genre': 'Comedy/Action',
      'season': 'Season 2',
    },
    {
      'image': 'assets/prom_queen.jpg',
      'videoUrl': 'assets/movies/movie1.mp4',
      'title': 'Prom Queen',
      'releaseDate': '2022',
      'genre': 'Drama',
      'season': 'Season 1',
    },
    {
      'image': 'assets/wednesday.jpg',
      'videoUrl': 'assets/movies/movie1.mp4',
      'title': 'Wednesday',
      'releaseDate': '2022',
      'genre': 'Mystery',
      'season': 'Season 1',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    // choose list based on width
    final movies = screenWidth <= 512 ? smallScreenMovies : largeScreenMovies;
    return Scaffold(
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Container(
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
          //carousel with automatic sliding
          child: Column(
            children: [
              const SizedBox(height: 80),
              CarouselSlider(
                carouselController: _controller,
                items: movies.map((movie) {
                  return GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              LayOut(child: MovieDetail(movie: movie)),
                        ),
                      );
                    },
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(15),
                      child: Stack(
                        fit: StackFit.expand,
                        children: [
                          // background image
                          Image.asset(
                            movie['image']!,
                            fit: BoxFit.cover,
                            width: double.infinity,
                          ),

                          // gradient overlay for text readability
                          Container(
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.bottomCenter,
                                end: Alignment.topCenter,
                                colors: [
                                  Colors.black.withValues(alpha: 0.7),
                                  Colors.transparent,
                                ],
                              ),
                            ),
                          ),

                          // text content at bottom
                          Positioned(
                            bottom: 15,
                            left: 15,
                            right: 15,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  movie['title']!,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 33,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 5),
                                Text(
                                  "Release: ${movie['releaseDate']}",
                                  style: const TextStyle(
                                    color: Colors.white70,
                                    fontSize: 14,
                                  ),
                                ),
                                Text(
                                  "Genre: ${movie['genre']}",
                                  style: const TextStyle(
                                    color: Colors.white70,
                                    fontSize: 14,
                                  ),
                                ),
                                Text(
                                  "Season: ${movie['season']}",
                                  style: const TextStyle(
                                    color: Colors.white70,
                                    fontSize: 14,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }).toList(),

                options: CarouselOptions(
                  height: 450,
                  autoPlay: true,
                  autoPlayInterval: const Duration(seconds: 3),
                  enlargeCenterPage: true,
                  viewportFraction: 0.8,
                  aspectRatio: 16 / 9,
                  onPageChanged: (index, reason) {
                    setState(() {
                      _activeIndex = index;
                    });
                  },
                ),
              ),
              const SizedBox(height: 12),

              // Dots indicator
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: movies.asMap().entries.map((entry) {
                  final isActive = entry.key == _activeIndex;
                  return GestureDetector(
                    onTap: () {
                      _controller.animateToPage(
                        entry.key,
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeInOut,
                      );
                    },
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      width: isActive ? 16 : 8,
                      height: 8,
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(4),
                        color: isActive ? Colors.white : Colors.white54,
                      ),
                    ),
                  );
                }).toList(),
              ),
              SizedBox(height: 50),

              //studios
              SizedBox(
                height: 80,
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  physics: BouncingScrollPhysics(),
                  child: Row(
                    children: [
                      const SizedBox(width: 15),
                      CircleAvatar(
                        radius: 35,
                        backgroundImage: AssetImage('assets/Netflix.png'),
                      ),
                      const SizedBox(width: 15),
                      CircleAvatar(
                        radius: 35,
                        backgroundImage: AssetImage('assets/Ghibli.jpg'),
                      ),
                      const SizedBox(width: 15),
                      CircleAvatar(
                        radius: 35,
                        backgroundImage: AssetImage('assets/DreamWorks.png'),
                      ),
                      const SizedBox(width: 15),
                      CircleAvatar(
                        radius: 35,
                        backgroundImage: AssetImage('assets/Disney.jpg'),
                      ),
                      const SizedBox(width: 15),
                      // Add more avatars here
                    ],
                  ),
                ),
              ),
              SizedBox(height: 50),

              //new_release
              Padding(
                padding: const EdgeInsets.only(left: 16.0), // thoda left space
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "New Release",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 10),
              // Horizontal list of movie cards
              // New Release section
              SizedBox(
                height: 250, // height for movie cards
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount:
                      smallScreenMovies.length + 1, // +1 for See More button
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  itemBuilder: (context, index) {
                    if (index == smallScreenMovies.length) {
                      //small_button_more
                      return Container(
                        margin: const EdgeInsets.only(right: 12),
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const Home(),
                              ),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white,
                            foregroundColor: Colors.black,
                            minimumSize: const Size(40, 40), // 👈 small size
                            padding:
                                EdgeInsets.zero, // 👈 removes extra padding
                            shape: const CircleBorder(), // 👈 makes it round
                          ),
                          child: const Icon(Icons.arrow_forward_ios, size: 18),
                        ),
                      );
                    }

                    // Movie card
                    final movie = smallScreenMovies[index];
                    return Container(
                      width: 140,
                      margin: const EdgeInsets.only(right: 12),
                      child: GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  LayOut(child: MovieDetail(movie: movie)),
                            ),
                          );
                        },

                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(12),
                              child: Image.asset(
                                movie['image']!,
                                height: 200,
                                fit: BoxFit.cover,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              movie['title']!,
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),

              //Hollywood
              Padding(
                padding: const EdgeInsets.only(left: 16.0), // thoda left space
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "Hollywood",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 10),
              // Horizontal list of movie cards
              SizedBox(
                height: 250, // height for movie cards
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount:
                      smallScreenMovies.length + 1, // +1 for See More button
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  itemBuilder: (context, index) {
                    if (index == smallScreenMovies.length) {
                      //small_button_more
                      return Container(
                        margin: const EdgeInsets.only(right: 12),
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const Home(),
                              ),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white,
                            foregroundColor: Colors.black,
                            minimumSize: const Size(40, 40), // 👈 small size
                            padding:
                                EdgeInsets.zero, // 👈 removes extra padding
                            shape: const CircleBorder(), // 👈 makes it round
                          ),
                          child: const Icon(Icons.arrow_forward_ios, size: 18),
                        ),
                      );
                    }

                    // Movie card
                    final movie = smallScreenMovies[index];
                    return Container(
                      width: 140,
                      margin: const EdgeInsets.only(right: 12),
                      child: GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  LayOut(child: MovieDetail(movie: movie)),
                            ),
                          );
                        },

                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(12),
                              child: Image.asset(
                                movie['image']!,
                                height: 200,
                                fit: BoxFit.cover,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              movie['title']!,
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),

              //Bollywood
              Padding(
                padding: const EdgeInsets.only(left: 16.0), // thoda left space
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "Bollywood",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 10),
              // Horizontal list of movie cards
              SizedBox(
                height: 250, // height for movie cards
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount:
                      smallScreenMovies.length + 1, // +1 for See More button
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  itemBuilder: (context, index) {
                    if (index == smallScreenMovies.length) {
                      //small_button_more
                      return Container(
                        margin: const EdgeInsets.only(right: 12),
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const Home(),
                              ),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white,
                            foregroundColor: Colors.black,
                            minimumSize: const Size(40, 40), // 👈 small size
                            padding:
                                EdgeInsets.zero, // 👈 removes extra padding
                            shape: const CircleBorder(), // 👈 makes it round
                          ),
                          child: const Icon(Icons.arrow_forward_ios, size: 18),
                        ),
                      );
                    }

                    // Movie card
                    final movie = smallScreenMovies[index];
                    return Container(
                      width: 140,
                      margin: const EdgeInsets.only(right: 12),
                      child: GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  LayOut(child: MovieDetail(movie: movie)),
                            ),
                          );
                        },

                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(12),
                              child: Image.asset(
                                movie['image']!,
                                height: 200,
                                fit: BoxFit.cover,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              movie['title']!,
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),

              //most_trending
              Padding(
                padding: const EdgeInsets.only(left: 16.0), // thoda left space
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "Trending",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 10),

              Builder(
                builder: (context) {
                  final screenWidth = MediaQuery.of(context).size.width;

                  if (screenWidth < 694) {
                    // ✅ Small screen → Horizontal scroll + See More button
                    return SizedBox(
                      height: 250, // height for movie cards
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount:
                            smallScreenMovies.length +
                            1, // +1 for See More button
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        itemBuilder: (context, index) {
                          if (index == smallScreenMovies.length) {
                            //small_button_more
                            return Container(
                              margin: const EdgeInsets.only(right: 12),
                              child: ElevatedButton(
                                onPressed: () {
                                  Navigator.pushReplacement(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => const Home(),
                                    ),
                                  );
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.white,
                                  foregroundColor: Colors.black,
                                  minimumSize: const Size(
                                    40,
                                    40,
                                  ), // 👈 small size
                                  padding: EdgeInsets
                                      .zero, // 👈 removes extra padding
                                  shape:
                                      const CircleBorder(), // 👈 makes it round
                                ),
                                child: const Icon(
                                  Icons.arrow_forward_ios,
                                  size: 18,
                                ),
                              ),
                            );
                          }

                          // Movie card
                          final movie = smallScreenMovies[index];
                          return Container(
                            width: 140,
                            margin: const EdgeInsets.only(right: 12),
                            child: GestureDetector(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => LayOut(
                                      child: MovieDetail(movie: movie),
                                    ),
                                  ),
                                );
                              },

                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(12),
                                    child: Image.asset(
                                      movie['image']!,
                                      height: 200,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    movie['title']!,
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                    ),
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    );
                  } else {
                    // ✅ Large screen → Grid (no scroll, no button)
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(
                            height: 8,
                          ), // 👈 Trending ke baad sirf itna gap
                          GridView.builder(
                            padding: EdgeInsets
                                .zero, // 👈 upar ka default padding hatao
                            shrinkWrap:
                                true, // content jitna ho utna hi space le
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: smallScreenMovies.length,
                            gridDelegate:
                                const SliverGridDelegateWithMaxCrossAxisExtent(
                                  maxCrossAxisExtent: 160,
                                  crossAxisSpacing: 12,
                                  mainAxisSpacing: 12,
                                  mainAxisExtent: 240,
                                ),
                            itemBuilder: (context, index) {
                              final movie = smallScreenMovies[index];
                              return GestureDetector(
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => LayOut(
                                        child: MovieDetail(movie: movie),
                                      ),
                                    ),
                                  );
                                },

                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    ClipRRect(
                                      borderRadius: BorderRadius.circular(12),
                                      child: Image.asset(
                                        movie['image']!,
                                        height: 200,
                                        width: double.infinity,
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                    const SizedBox(height: 8),
                                    Text(
                                      movie['title']!,
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                      ),
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                    );
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
