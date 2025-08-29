import 'package:flutter/material.dart';

class Movie extends StatefulWidget {
  const Movie({super.key});

  @override
  State<Movie> createState() => _MovieState();
}

class _MovieState extends State<Movie> {
  // Dropdown values
  String? selectedCountry;
  String? selectedYear;
  String? selectedLanguage;
  String? selectedGenre;

  // Dropdown options
  final List<String> countries = ['USA', 'UK', 'India', 'Japan'];
  final List<String> years = ['2025', '2024', '2023', '2022'];
  final List<String> languages = ['English', 'Hindi', 'Japanese', 'French'];
  final List<String> genres = ['Action', 'Comedy', 'Drama', 'Fantasy'];

  // Sample movie list
  final List<Map<String, String>> movies = [
    {
      'title': 'prom queen',
      'country': 'USA',
      'year': '2025',
      'language': 'English',
      'genre': 'Action',
      'image': 'assets/prom_queen_small_screen.jpg',
    },
    {
      'title': 'wednesday',
      'country': 'India',
      'year': '2024',
      'language': 'Hindi',
      'genre': 'Comedy',
      'image': 'assets/wednesday_small_Screen.jpg',
    },
    {
      'title': 'spy x family',
      'country': 'Japan',
      'year': '2023',
      'language': 'Japanese',
      'genre': 'Drama',
      'image': 'assets/spyXfamily_small_Screen.jpg',
    },
    
  ];

  // Filtered movie list
  List<Map<String, String>> filteredMovies = [];

  @override
  void initState() {
    super.initState();
    filteredMovies = List.from(movies); // Initially show all movies
  }

  void applyFilters() {
    setState(() {
      filteredMovies = movies.where((movie) {
        return (selectedCountry == null || movie['country'] == selectedCountry) &&
            (selectedYear == null || movie['year'] == selectedYear) &&
            (selectedLanguage == null || movie['language'] == selectedLanguage) &&
            (selectedGenre == null || movie['genre'] == selectedGenre);
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        padding: const EdgeInsets.all(16),
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFA77693),
              Color(0xFF174871),
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 🔹 Filters row
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    buildDropdown('Country', countries, selectedCountry,
                        (val) => setState(() => selectedCountry = val)),
                    const SizedBox(width: 10),
                    buildDropdown('Year', years, selectedYear,
                        (val) => setState(() => selectedYear = val)),
                    const SizedBox(width: 10),
                    buildDropdown('Language', languages, selectedLanguage,
                        (val) => setState(() => selectedLanguage = val)),
                    const SizedBox(width: 10),
                    buildDropdown('Genre', genres, selectedGenre,
                        (val) => setState(() => selectedGenre = val)),
                    const SizedBox(width: 10),
                    ElevatedButton(
                      onPressed: applyFilters,
                      child: const Text('Apply Filter'),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // 🔹 Movies grid (NOT tile)
              Expanded(
                child: filteredMovies.isEmpty
                    ? const Center(
                        child: Text(
                          'No movies found!',
                          style: TextStyle(color: Colors.white, fontSize: 18),
                        ),
                      )
                    : GridView.builder(
                        padding: EdgeInsets.zero,
                        itemCount: filteredMovies.length,
                        gridDelegate:
                            const SliverGridDelegateWithMaxCrossAxisExtent(
                          maxCrossAxisExtent: 160,
                          crossAxisSpacing: 12,
                          mainAxisSpacing: 12,
                          mainAxisExtent: 240,
                        ),
                        itemBuilder: (context, index) {
                          final movie = filteredMovies[index];
                          return Column(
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
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildDropdown(String hint, List<String> items, String? selectedValue,
      ValueChanged<String?> onChanged) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: Colors.white.withValues(alpha: 0.2),
      ),
      child: DropdownButton<String>(
        dropdownColor: Colors.blueGrey,
        hint: Text(
          hint,
          style: const TextStyle(color: Colors.white),
        ),
        value: selectedValue,
        underline: const SizedBox(), // remove underline
        onChanged: onChanged,
        items: items
            .map((e) => DropdownMenuItem(
                  value: e,
                  child: Text(
                    e,
                    style: const TextStyle(color: Colors.white),
                  ),
                ))
            .toList(),
      ),
    );
  }
}
