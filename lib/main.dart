import 'package:flutter/material.dart';
import 'dart:math' as math;

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Travel Discoveries',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: const Color(0xFFF1F5F9),
        fontFamily: 'SF Pro Display',
        useMaterial3: true,
      ),
      home: const ContentScreen(),
    );
  }
}

// Data Model
class Destination {
  final String title;
  final String location;
  final String country;
  final String description;
  final List<Color> gradientColors;
  final IconData icon;
  final String rating;
  final String bestTime;
  final String imageUrl; // رابط الصورة
  final bool isAssetImage; // true = صورة من الجهاز، false = من الإنترنت

  Destination({
    required this.title,
    required this.location,
    required this.country,
    required this.description,
    required this.gradientColors,
    required this.icon,
    required this.rating,
    required this.bestTime,
    required this.imageUrl,
    this.isAssetImage = false, // الافتراضي من الإنترنت
  });
}

class ContentScreen extends StatelessWidget {
  const ContentScreen({Key? key}) : super(key: key);

  // Static Data
  List<Destination> get destinations => [
    Destination(
      title: 'Alpine Majesty',
      location: 'Zermatt',
      country: 'Switzerland',
      description:
      'Experience breathtaking views of the iconic Matterhorn peak. Wake up to crisp mountain air and witness golden sunrises illuminating snow-capped peaks. A paradise for nature lovers and adventure seekers alike.',
      gradientColors: const [Color(0xFF667eea), Color(0xFF764ba2)],
      icon: Icons.terrain,
      rating: '4.9',
      bestTime: 'Jun - Sep',
      imageUrl:
      'https://images.unsplash.com/photo-1531366936337-7c912a4589a7?w=800&q=80',
      isAssetImage: false, // من الإنترنت
    ),
    Destination(
      title: 'Coastal Paradise',
      location: 'Santorini',
      country: 'Greece',
      description:
      'Discover the stunning beauty of white-washed villages perched on volcanic cliffs. Crystal-clear azure waters meet dramatic landscapes, creating unforgettable sunset views that paint the sky in vibrant hues.',
      gradientColors: const [Color(0xFF2193b0), Color(0xFF6dd5ed)],
      icon: Icons.sailing,
      rating: '4.8',
      bestTime: 'Apr - Oct',
      imageUrl:
      'https://images.unsplash.com/photo-1613395877344-13d4a8e0d49e?w=800&q=80',
      isAssetImage: false, // من الإنترنت
    ),
    Destination(
      title: 'Desert Oasis',
      location: 'Sahara',
      country: 'Morocco',
      description:
      'Journey through endless golden dunes under vast starlit skies. Experience the tranquility of desert silence, ride camels at sunset, and sleep under a blanket of stars in traditional Berber camps.',
      gradientColors: const [Color(0xFFf7971e), Color(0xFFffd200)],
      icon: Icons.wb_sunny_outlined,
      rating: '4.7',
      bestTime: 'Oct - Apr',
      imageUrl:
      'https://images.unsplash.com/photo-1509023464722-18d996393ca8?w=800&q=80',
      isAssetImage: false, // من الإنترنت
    ),
    Destination(
      title: 'Tropical Haven',
      location: 'Bali',
      country: 'Indonesia',
      description:
      'Immerse yourself in lush rice terraces, ancient temples, and pristine beaches. A perfect blend of culture, spirituality, and natural beauty where emerald jungles meet turquoise waters.',
      gradientColors: const [Color(0xFF56ab2f), Color(0xFFa8e063)],
      icon: Icons.spa,
      rating: '4.9',
      bestTime: 'Apr - Oct',
      imageUrl:
      'https://images.unsplash.com/photo-1537996194471-e657df975ab4?w=800&q=80',
      isAssetImage: false, // من الإنترنت
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isTablet = screenWidth > 600;
    final isDesktop = screenWidth > 900;
    final maxWidth = isDesktop ? 800.0 : (isTablet ? 600.0 : double.infinity);

    return Scaffold(
      body: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: maxWidth),
          child: CustomScrollView(
            slivers: [
              // Creative Animated App Bar
              SliverAppBar(
                expandedHeight: isTablet ? 280 : 240,
                floating: false,
                pinned: false,
                elevation: 0,
                backgroundColor: Colors.transparent,
                flexibleSpace: FlexibleSpaceBar(
                  background: ClipRect(
                    child: Stack(
                      children: [
                        // Gradient Background with Animation Effect
                        Container(
                          decoration: const BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                Color(0xFF667eea),
                                Color(0xFF764ba2),
                                Color(0xFF6366F1),
                              ],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                          ),
                        ),
                        // Animated Circles Pattern
                        Positioned(
                          top: -60,
                          right: -60,
                          child: Container(
                            width: 250,
                            height: 250,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.white.withOpacity(0.1),
                            ),
                          ),
                        ),
                        Positioned(
                          bottom: -40,
                          left: -40,
                          child: Container(
                            width: 180,
                            height: 180,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.white.withOpacity(0.08),
                            ),
                          ),
                        ),
                        Positioned(
                          top: 80,
                          right: 120,
                          child: Container(
                            width: 100,
                            height: 100,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.white.withOpacity(0.05),
                            ),
                          ),
                        ),
                        // Curved Bottom Edge
                        Positioned(
                          bottom: 0,
                          left: 0,
                          right: 0,
                          child: Container(
                            height: 30,
                            decoration: const BoxDecoration(
                              color: Color(0xFFF1F5F9),
                              borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(30),
                                topRight: Radius.circular(30),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  titlePadding: EdgeInsets.only(
                    left: isTablet ? 32 : 24,
                    right: isTablet ? 32 : 24,
                    bottom: 50,
                  ),
                  title: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.25),
                              borderRadius: BorderRadius.circular(16),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.15),
                                  blurRadius: 8,
                                  offset: const Offset(0, 2),
                                ),
                              ],
                            ),
                            child: const Icon(
                              Icons.explore,
                              color: Colors.white,
                              size: 32,
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Travel Discoveries',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: isTablet ? 32 : 28,
                                    fontWeight: FontWeight.bold,
                                    letterSpacing: 0.5,
                                    shadows: [
                                      Shadow(
                                        color: Colors.black.withOpacity(0.25),
                                        offset: const Offset(0, 2),
                                        blurRadius: 6,
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  'Explore Amazing Destinations',
                                  style: TextStyle(
                                    color: Colors.white.withOpacity(0.95),
                                    fontSize: isTablet ? 16 : 14,
                                    fontWeight: FontWeight.w500,
                                    letterSpacing: 0.3,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              // Stats Bar
              SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.only(
                    left: isTablet ? 24 : 16,
                    right: isTablet ? 24 : 16,
                    top: 8,
                    bottom: 16,
                  ),
                  child: Container(
                    padding: EdgeInsets.all(isTablet ? 20 : 16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _buildStatItem(
                          icon: Icons.location_city,
                          value: '${destinations.length}',
                          label: 'Destinations',
                          color: const Color(0xFF667eea),
                        ),
                        Container(
                          width: 1,
                          height: 40,
                          color: Colors.grey[300],
                        ),
                        _buildStatItem(
                          icon: Icons.star_rounded,
                          value: '4.8',
                          label: 'Avg Rating',
                          color: const Color(0xFFFFB800),
                        ),
                        Container(
                          width: 1,
                          height: 40,
                          color: Colors.grey[300],
                        ),
                        _buildStatItem(
                          icon: Icons.public,
                          value: '12',
                          label: 'Countries',
                          color: const Color(0xFF56ab2f),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              // Content List
              SliverPadding(
                padding: EdgeInsets.symmetric(horizontal: isTablet ? 24 : 16),
                sliver: SliverList(
                  delegate: SliverChildBuilderDelegate((context, index) {
                    if (index < destinations.length) {
                      return Padding(
                        padding: EdgeInsets.only(bottom: isTablet ? 28 : 20),
                        child: _buildDestinationCard(
                          destinations[index],
                          isTablet,
                        ),
                      );
                    } else {
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 20),
                        child: _buildFooter(isTablet),
                      );
                    }
                  }, childCount: destinations.length + 1),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatItem({
    required IconData icon,
    required String value,
    required String label,
    required Color color,
  }) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: color, size: 24),
        ),
        const SizedBox(height: 8),
        Text(
          value,
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
        const SizedBox(height: 2),
        Text(label, style: TextStyle(fontSize: 12, color: Colors.grey[600])),
      ],
    );
  }

  Widget _buildDestinationCard(Destination destination, bool isTablet) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              // الخلفية - صورة من الجهاز أو من الإنترنت
              Container(
                height: isTablet ? 280 : 240,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: destination.gradientColors,
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(20),
                    topRight: Radius.circular(20),
                  ),
                ),
                child: ClipRRect(
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(20),
                    topRight: Radius.circular(20),
                  ),
                  child: destination.isAssetImage
                      ? Image.asset(
                    destination.imageUrl,
                    fit: BoxFit.cover,
                    width: double.infinity,
                    height: double.infinity,
                    errorBuilder: (context, error, stackTrace) {
                      return Center(
                        child: Icon(
                          destination.icon,
                          size: isTablet ? 100 : 80,
                          color: Colors.white.withOpacity(0.9),
                        ),
                      );
                    },
                  )
                      : Image.network(
                    destination.imageUrl,
                    fit: BoxFit.cover,
                    width: double.infinity,
                    height: double.infinity,
                    errorBuilder: (context, error, stackTrace) {
                      return Center(
                        child: Icon(
                          destination.icon,
                          size: isTablet ? 100 : 80,
                          color: Colors.white.withOpacity(0.9),
                        ),
                      );
                    },
                    loadingBuilder: (context, child, loadingProgress) {
                      if (loadingProgress == null) return child;
                      return Center(
                        child: CircularProgressIndicator(
                          value:
                          loadingProgress.expectedTotalBytes != null
                              ? loadingProgress.cumulativeBytesLoaded /
                              loadingProgress.expectedTotalBytes!
                              : null,
                          color: Colors.white,
                        ),
                      );
                    },
                  ),
                ),
              ),
              // Rating Badge
              Positioned(
                top: 16,
                right: 16,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(25),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.15),
                        blurRadius: 10,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.star,
                        color: Color(0xFFFFB800),
                        size: 18,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        destination.rating,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                          color: Color(0xFF0F172A),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          Padding(
            padding: EdgeInsets.all(isTablet ? 28 : 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  destination.title,
                  style: TextStyle(
                    fontSize: isTablet ? 28 : 26,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF0F172A),
                    height: 1.2,
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: const Color(0xFF3B82F6).withOpacity(0.1),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Icon(
                        Icons.location_on,
                        size: 18,
                        color: Color(0xFF3B82F6),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            destination.location,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF0F172A),
                            ),
                          ),
                          Text(
                            destination.country,
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.grey[600],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Text(
                  destination.description,
                  style: TextStyle(
                    fontSize: isTablet ? 16 : 15,
                    height: 1.7,
                    color: Colors.grey[700],
                    letterSpacing: 0.2,
                  ),
                ),
                const SizedBox(height: 20),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 12,
                  ),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        destination.gradientColors[0].withOpacity(0.1),
                        destination.gradientColors[1].withOpacity(0.1),
                      ],
                    ),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: destination.gradientColors[0].withOpacity(0.3),
                      width: 1.5,
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.calendar_today_rounded,
                        size: 18,
                        color: destination.gradientColors[0],
                      ),
                      const SizedBox(width: 10),
                      Text(
                        'Best time: ',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey[700],
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Text(
                        destination.bestTime,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: destination.gradientColors[0],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFooter(bool isTablet) {
    return Container(
      padding: EdgeInsets.all(isTablet ? 32 : 24),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF6366F1), Color(0xFF8B5CF6)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF6366F1).withOpacity(0.3),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(Icons.explore, color: Colors.white, size: 32),
          ),
          const SizedBox(height: 16),
          Text(
            'Travel Collection 2024',
            style: TextStyle(
              color: Colors.white,
              fontSize: isTablet ? 20 : 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Curated destinations for your next adventure',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white.withOpacity(0.9),
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }
}