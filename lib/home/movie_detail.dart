import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import 'package:chewie/chewie.dart';

class MovieDetail extends StatefulWidget {
  final Map<String, String> movie;

  const MovieDetail({super.key, required this.movie});

  @override
  State<MovieDetail> createState() => _MovieDetailState();
}

class _MovieDetailState extends State<MovieDetail> {
  late VideoPlayerController _videoController;
  ChewieController? _chewieController;
  bool _isPlaying = false;

  @override
  void initState() {
    super.initState();

    // initialize video controller with asset
    _videoController = VideoPlayerController.asset(widget.movie['videoUrl']!)
      ..initialize().then((_) {
        // refresh UI once video is loaded
        setState(() {});
      });
  }

  void _playVideo() {
    _chewieController = ChewieController(
      videoPlayerController: _videoController,
      autoPlay: true,
      looping: false,
    );

    setState(() {
      _isPlaying = true;
    });
  }

  @override
  void dispose() {
    _videoController.dispose();
    _chewieController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      extendBodyBehindAppBar: true,
      body: Container(
        width: double.infinity,
        height: double.infinity,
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
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Banner (Video or Thumbnail)
       Center(
  child: ClipRRect(
    borderRadius: BorderRadius.circular(16),
    child: LayoutBuilder(
      builder: (context, constraints) {
        double screenWidth = constraints.maxWidth;

        // Calculate width & height dynamically
        double width = screenWidth * (screenWidth > 1200 ? 0.6 : 0.9); 
        double height = width * 9 / 16; // keep 16:9 aspect ratio

        return SizedBox(
          width: width,
          height: height,
          child: _isPlaying && _chewieController != null
              ? Chewie(controller: _chewieController!)
              : Stack(
                  fit: StackFit.expand,
                  children: [
                    // Thumbnail image
                    Image.asset(
                      widget.movie['image']!,
                      fit: BoxFit.cover,
                    ),

                    // Gradient overlay
                    Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.bottomCenter,
                          end: Alignment.topCenter,
                          colors: [
                            Colors.black.withOpacity(0.7),
                            Colors.transparent,
                          ],
                        ),
                      ),
                    ),

                    // Play button
                    Center(
                      child: IconButton(
                        icon: const Icon(
                          Icons.play_circle_fill,
                          color: Colors.white,
                          size: 64,
                        ),
                        onPressed: () => _playVideo(),
                      ),
                    ),

                   
                  ],
                ),
        );
      },
    ),
  ),
),



                const SizedBox(height: 16),

                // Movie Info
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                       Text(widget.movie['title']!,
                         style: const TextStyle(
          color: Colors.white,
          fontSize: 28,
          fontWeight: FontWeight.bold,
        ),),
                      Text("Release: ${widget.movie['releaseDate']}",
                          style: const TextStyle(color: Colors.white70)),
                      Text("Genre: ${widget.movie['genre']}",
                          style: const TextStyle(color: Colors.white70)),
                      Text("Season: ${widget.movie['season']}",
                          style: const TextStyle(color: Colors.white70)),
                      const SizedBox(height: 20),
                      const Text(
                        "Overview",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 10),
                      const Text(
                        "This is a placeholder description. You can later fetch "
                        "real movie details from your API or Firebase.",
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
