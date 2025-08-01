import 'package:flutter/material.dart';
import 'dart:math';

class CosmicParallaxCarousel extends StatefulWidget {
  @override
  _CosmicParallaxCarouselState createState() => _CosmicParallaxCarouselState();
}

class _CosmicParallaxCarouselState extends State<CosmicParallaxCarousel> {
  final PageController _pageController = PageController(viewportFraction: 0.7);
  final List<int> _items = List.generate(10, (i) => i);
  double _currentPage = 0.0;
  final double _perspective = 0.004;

  @override
  void initState() {
    super.initState();
    _pageController.addListener(() {
      setState(() {
        _currentPage = _pageController.page!;
      });
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  Widget _buildBackgroundStars() {
    return Positioned.fill(
      child: IgnorePointer(
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Color(0xFF0A0E28),
                Color(0xFF1A103D),
                Color(0xFF2D0B3A),
              ],
            ),
          ),
          child: CustomPaint(
            painter: _StarFieldPainter(),
          ),
        ),
      ),
    );
  }

  Widget _buildCarouselItem(int index) {
    final double distance = (_currentPage - index);
    final double scale = 1 - (distance.abs() * 0.15);
    final double angle = distance * 0.6;
    final double verticalOffset = sin(distance.abs() * pi) * 50;
    final double verticalMargin = (40 + verticalOffset).clamp(0.0, double.infinity);
    final double opacity = (1 - distance.abs()).clamp(0.4, 1.0);
    final bool isCenter = distance.abs() < 0.3;

    return Transform(
      alignment: Alignment.center,
      transform: Matrix4.identity()
        ..setEntry(3, 2, _perspective)
        ..rotateY(angle),
      child: Opacity(
        opacity: opacity,
        child: Transform.scale(
          scale: scale,
          child: Container(
            margin: EdgeInsets.symmetric(
              horizontal: 10,
              vertical: verticalMargin,
            ),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              boxShadow: [
                BoxShadow(
                  color: _getCardColor(index).withOpacity(0.5),
                  blurRadius: 30,
                  spreadRadius: -10,
                  offset: Offset(0, 20),
                )
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(24),
              child: Stack(
                children: [
                  // Card background with parallax effect
                  Positioned.fill(
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: RadialGradient(
                          center: Alignment(0.5 + distance * 0.2, 0.5),
                          radius: 1.5,
                          colors: [
                            _getCardColor(index).withOpacity(0.9),
                            _getCardColor(index).withOpacity(0.7),
                            _getCardColor(index).withOpacity(0.3),
                          ],
                          stops: [0.1, 0.6, 1.0],
                        ),
                      ),
                    ),
                  ),

                  // Card content
                  Positioned.fill(
                    child: Padding(
                      padding: const EdgeInsets.all(24.0),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Transform.translate(
                            offset: Offset(distance * 30, 0),
                            child: Icon(
                              _getIcon(index),
                              size: 40,
                              color: Colors.white.withOpacity(0.9),
                            ),
                          ),
                          SizedBox(height: 20),
                          Transform.translate(
                            offset: Offset(distance * 20, 0),
                            child: Text(
                              "Feature ${index + 1}",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                shadows: [
                                  Shadow(
                                    blurRadius: 10,
                                    color: Colors.black.withOpacity(0.5),
                                    offset: Offset(2, 2),
                                  )
                                ],
                              ),
                            ),
                          ),
                          SizedBox(height: 10),
                          Transform.translate(
                            offset: Offset(distance * 10, 0),
                            child: Text(
                              _getDescription(index),
                              style: TextStyle(
                                color: Colors.white.withOpacity(0.8),
                                fontSize: 14,
                              ),
                            ),
                          ),
                          if (isCenter) ...[
                            SizedBox(height: 30),
                            Transform.translate(
                              offset: Offset(0, distance.abs() * 20),
                              child: ElevatedButton(
                                onPressed: () {},
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.white,
                                  foregroundColor: _getCardColor(index),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  padding: EdgeInsets.symmetric(
                                      horizontal: 30, vertical: 12),
                                ),
                                child: Text(
                                  "Activate",
                                  style: TextStyle(
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),

                  // Glow effect on center card
                  if (isCenter)
                    Positioned.fill(
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(24),
                          boxShadow: [
                            BoxShadow(
                              color: _getCardColor(index).withOpacity(0.3),
                              blurRadius: 50,
                              spreadRadius: 10,
                            )
                          ],
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Color _getCardColor(int index) {
    final colors = [
      Color(0xFF6E45E2),
      Color(0xFF88D3CE),
      Color(0xFFF05F57),
      Color(0xFFFAAE56),
      Color(0xFF9D50BB),
      Color(0xFF4776E6),
      Color(0xFF26D0CE),
      Color(0xFFFF758C),
      Color(0xFFFF7EB3),
      Color(0xFF7F00FF),
    ];
    return colors[index % colors.length];
  }

  IconData _getIcon(int index) {
    final icons = [
      Icons.rocket_launch,
      Icons.auto_awesome,
      Icons.stars,
      Icons.light_mode,
      Icons.bolt,
      Icons.waves,
      Icons.terrain,
      Icons.nightlight_round,
      Icons.ac_unit,
      Icons.eco,
    ];
    return icons[index % icons.length];
  }

  String _getDescription(int index) {
    final descriptions = [
      "Explore the cosmic wonders of this feature",
      "Unleash stellar performance with one tap",
      "Experience nebula-like smooth transitions",
      "Illuminate your path with this brilliant tool",
      "Electrify your workflow with powerful options",
      "Ride the waves of seamless interaction",
      "Scale new heights with mountain-strong reliability",
      "Navigate dark modes with celestial ease",
      "Keep things cool with frosty optimizations",
      "Go green with eco-friendly processing",
    ];
    return descriptions[index % descriptions.length];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Stack(
        children: [
          _buildBackgroundStars(),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 60),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24.0),
                child: Text(
                  "COSMIC\nEXPERIENCE",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 36,
                    fontWeight: FontWeight.bold,
                    height: 0.9,
                    letterSpacing: 1.5,
                  ),
                ),
              ),
              SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24.0),
                child: Text(
                  "Swipe to explore stellar features",
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.7),
                    fontSize: 16,
                  ),
                ),
              ),
              SizedBox(height: 40),
              Expanded(
                child: PageView.builder(
                  controller: _pageController,
                  itemCount: _items.length,
                  physics: BouncingScrollPhysics(),
                  itemBuilder: (context, index) => _buildCarouselItem(index),
                ),
              ),
              SizedBox(height: 40),
            ],
          ),
        ],
      ),
    );
  }
}

class _StarFieldPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;

    final random = Random(12345); // Fixed seed for consistent stars

    // Draw stars
    for (int i = 0; i < 200; i++) {
      final x = random.nextDouble() * size.width;
      final y = random.nextDouble() * size.height;
      final radius = random.nextDouble() * 1.5;
      final opacity = random.nextDouble() * 0.8 + 0.2;

      canvas.drawCircle(
        Offset(x, y),
        radius,
        paint..color = Colors.white.withOpacity(opacity),
      );
    }

    // Draw some larger "twinkling" stars
    for (int i = 0; i < 20; i++) {
      final x = random.nextDouble() * size.width;
      final y = random.nextDouble() * size.height * 0.6;
      final radius = random.nextDouble() * 2.5 + 1.0;
      final opacity = random.nextDouble() * 0.5 + 0.5;

      canvas.drawCircle(
        Offset(x, y),
        radius,
        paint..color = Colors.white.withOpacity(opacity),
      );

      // Add glow
      canvas.drawCircle(
        Offset(x, y),
        radius * 3,
        paint..color = Colors.white.withOpacity(opacity * 0.1),
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
