import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:movieapp/model/movie_model.dart';
import 'package:movieapp/model/wishlist_model.dart';
import 'package:movieapp/service/wishlist_service.dart';

class MovieDetailsPage extends StatefulWidget {
  final MovieModel movie;

  const MovieDetailsPage({super.key, required this.movie});

  @override
  State<MovieDetailsPage> createState() => _MovieDetailsPageState();
}

class _MovieDetailsPageState extends State<MovieDetailsPage> {
  late final WishlistService wishlistService;
  bool isWishlisted = false;

  @override
  void initState() {
    super.initState();

    final box = Hive.box<WishlistModel>('wishlist');

    wishlistService = WishlistService(box);

    isWishlisted = wishlistService.isInWishlist(widget.movie.id);
  }

  Future<void> toggleWishlist() async {
    if (isWishlisted) {
      await wishlistService.removeFromWishlist(widget.movie.id);
    } else {
      await wishlistService.addToWishlist(widget.movie);
    }

    setState(() {
      isWishlisted = !isWishlisted;
    });
  }

  String getImageUrl(String url) {
    return 'https://images.weserv.nl/?url=${Uri.encodeComponent(url)}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,

      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            backgroundColor: Colors.black,
            expandedHeight: 400,
            pinned: true,

            iconTheme: const IconThemeData(color: Colors.white),

            actions: [
              IconButton(
                onPressed: toggleWishlist,
                icon: Icon(
                  isWishlisted ? Icons.favorite : Icons.favorite_border,
                  color: isWishlisted ? Colors.red : Colors.white,
                ),
              ),
            ],

            flexibleSpace: FlexibleSpaceBar(
              background: widget.movie.images.isNotEmpty
                  ? Image.network(
                      getImageUrl(widget.movie.images.first),
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          color: Colors.grey[900],
                          child: const Icon(
                            Icons.movie,
                            color: Colors.white54,
                            size: 60,
                          ),
                        );
                      },
                    )
                  : Container(
                      color: Colors.grey[900],
                      child: const Icon(
                        Icons.movie,
                        color: Colors.white54,
                        size: 60,
                      ),
                    ),
            ),
          ),

          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Title
                  Text(
                    widget.movie.title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 12),

                  // Rating + Duration + Language
                  Row(
                    children: [
                      const Icon(Icons.star, color: Colors.amber, size: 20),

                      const SizedBox(width: 5),

                      Text(
                        widget.movie.rating.toString(),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(width: 20),

                      const Icon(
                        Icons.access_time,
                        color: Colors.grey,
                        size: 20,
                      ),

                      const SizedBox(width: 5),

                      Text(
                        '${widget.movie.duration} min',
                        style: const TextStyle(color: Colors.grey),
                      ),

                      const SizedBox(width: 20),

                      Text(
                        widget.movie.language ?? 'N/A',
                        style: const TextStyle(color: Colors.grey),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  // Categories
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: widget.movie.category.map((category) {
                      return Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.grey[850],
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          category,
                          style: const TextStyle(color: Colors.white70),
                        ),
                      );
                    }).toList(),
                  ),

                  const SizedBox(height: 25),

                  // Release date
                  _InfoRow(
                    icon: Icons.calendar_month,
                    title: 'Release Date',
                    value: widget.movie.releaseDate ?? 'N/A',
                  ),

                  const SizedBox(height: 12),

                  // PG Rate
                  _InfoRow(
                    icon: Icons.movie_filter,
                    title: 'PG Rating',
                    value: widget.movie.pgRate ?? 'N/A',
                  ),

                  const SizedBox(height: 25),

                  // Overview
                  const Text(
                    'Overview',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 21,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Text(
                    widget.movie.overview,
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 15,
                      height: 1.6,
                    ),
                  ),

                  const SizedBox(height: 25),

                  // Cast
                  if (widget.movie.cast.isNotEmpty) ...[
                    const Text(
                      'Cast',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 21,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 10),

                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: widget.movie.cast.map((actor) {
                        return Chip(
                          label: Text(actor),
                          backgroundColor: Colors.grey[850],
                          labelStyle: const TextStyle(color: Colors.white),
                        );
                      }).toList(),
                    ),

                    const SizedBox(height: 30),
                  ],

                  // Book Now
                  SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: ElevatedButton(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('Booking ${widget.movie.title}'),
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.deepPurple,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text(
                        'Book Now',
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;

  const _InfoRow({
    required this.icon,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: Colors.grey, size: 20),

        const SizedBox(width: 10),

        Text(
          '$title: ',
          style: const TextStyle(
            color: Colors.white70,
            fontWeight: FontWeight.w600,
          ),
        ),

        Expanded(
          child: Text(value, style: const TextStyle(color: Colors.white)),
        ),
      ],
    );
  }
}
