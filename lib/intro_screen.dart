import 'package:flutter/material.dart';
import 'dart:ui';

class IntroScreen extends StatefulWidget {
  const IntroScreen({super.key});

  @override
  State<IntroScreen> createState() => _IntroScreenState();
}

class _IntroScreenState extends State<IntroScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late List<Animation<double>> _fadeAnimations;
  late List<Animation<Offset>> _slideAnimations;

  final int _blockCount = 4;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1600),
    );

    _fadeAnimations = List.generate(_blockCount, (i) {
      return CurvedAnimation(
        parent: _controller,
        curve: Interval(i * 0.2, 1.0, curve: Curves.easeOut),
      );
    });

    _slideAnimations = List.generate(_blockCount, (i) {
      return Tween<Offset>(
        begin: const Offset(0.2, 0),
        end: Offset.zero,
      ).animate(
        CurvedAnimation(
          parent: _controller,
          curve: Interval(i * 0.2, 1.0, curve: Curves.easeOut),
        ),
      );
    });

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        // Gradient background
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF6D28D9), Color(0xFF4ADE80)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                FadeTransition(
                  opacity: _fadeAnimations[0],
                  child: const Text(
                    " My Introduction ",
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      letterSpacing: 1.5,
                    ),
                  ),
                ),
                const SizedBox(height: 30),
                _buildAnimatedBlock(
                  0,
                  title: "👤 Name",
                  content: "Muhammad Yaseen ",
                  icon: Icons.person_rounded,
                ),
                _buildAnimatedBlock(
                  1,
                  title: "🎓 Academic Background",
                  content: "BS Software Engineering, 4th Semester",
                  icon: Icons.school_rounded,
                ),
                _buildAnimatedBlock(
                  2,
                  title: "💻 Tech Interests",
                  content:
                  "digital marketing \nMobile app development\ndata analytics\nDatabases",
                  icon: Icons.computer_rounded,
                ),
                _buildAnimatedBlock(
                  3,
                  title: "🎮 Hobbies",
                  content: "Gaming\nReading Books\nExploring Tech",
                  icon: Icons.sports_esports_rounded,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildAnimatedBlock(
      int index, {
        required String title,
        required String content,
        required IconData icon,
      }) {
    return FadeTransition(
      opacity: _fadeAnimations[index],
      child: SlideTransition(
        position: _slideAnimations[index],
        child: HoverBlock(title: title, content: content, icon: icon),
      ),
    );
  }
}

class HoverBlock extends StatefulWidget {
  final String title;
  final String content;
  final IconData icon;

  const HoverBlock({
    super.key,
    required this.title,
    required this.content,
    required this.icon,
  });

  @override
  State<HoverBlock> createState() => _HoverBlockState();
}

class _HoverBlockState extends State<HoverBlock> {
  bool isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => isHovered = true),
      onExit: (_) => setState(() => isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeOut,
        transform: Matrix4.identity()..scale(isHovered ? 1.03 : 1.0),
        margin: const EdgeInsets.symmetric(vertical: 14),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: LinearGradient(
            colors: [
              Colors.white.withOpacity(0.3),
              Colors.white.withOpacity(0.15),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          boxShadow: [
            BoxShadow(
              color: isHovered
                  ? Colors.deepPurple.withOpacity(0.4)
                  : Colors.black26,
              blurRadius: isHovered ? 25 : 10,
              spreadRadius: isHovered ? 6 : 1,
              offset: const Offset(4, 6),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  widget.icon,
                  size: 42,
                  color: isHovered ? Colors.amber : Colors.white,
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.title,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          shadows: [
                            Shadow(
                              color: Colors.black45,
                              offset: Offset(1, 1),
                              blurRadius: 2,
                            )
                          ],
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        widget.content,
                        style: const TextStyle(
                          fontSize: 16,
                          color: Colors.white70,
                          height: 1.5,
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
