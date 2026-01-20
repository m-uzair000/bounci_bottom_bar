import 'dart:ui';
import 'package:flutter/material.dart';

class FlyingCircleOnlyNav extends StatefulWidget {
  const FlyingCircleOnlyNav({super.key});

  @override
  State<FlyingCircleOnlyNav> createState() => _FlyingCircleOnlyNavState();
}

class _FlyingCircleOnlyNavState extends State<FlyingCircleOnlyNav>
    with SingleTickerProviderStateMixin {
  int currentIndex = 0;
  int targetIndex = 0;

  late AnimationController controller;
  late Animation<double> flyAnim;

  static const double navHeight = 80;
  static const double circleSize = 52;

  final icons = const [
    Icons.home,
    Icons.search,
    Icons.favorite,
    Icons.person,
  ];

  final titles = const [
    'Home Page',
    'Search Page',
    'Favorite Page',
    'Profile Page',
  ];

  @override
  void initState() {
    super.initState();

    controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 650),
    );

    // Fly up then settle
    flyAnim = TweenSequence<double>([
      TweenSequenceItem<double>(
        tween: Tween<double>(begin: 0.0, end: -1.3).chain(
          CurveTween(curve: Curves.easeOut),
        ),
        weight: 55,
      ),
      TweenSequenceItem<double>(
        tween: Tween<double>(begin: -1.3, end: 0.0).chain(
          CurveTween(curve: Curves.easeIn),
        ),
        weight: 45,
      ),
    ]).animate(controller);
  }

  void onTap(int index) {
    if (index == currentIndex) return;

    setState(() {
      targetIndex = index;
    });

    controller.forward(from: 0).then((_) {
      setState(() {
        currentIndex = targetIndex;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final itemWidth = width / icons.length;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Flying Circle"),
        centerTitle: true,
      ),
      body: Center(
        child: Text(
          titles[currentIndex],
          style: Theme.of(context)
              .textTheme
              .headlineLarge
              ?.copyWith(fontWeight: FontWeight.bold),
        ),
      ),
      bottomNavigationBar: SizedBox(
        height: navHeight,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            /// STATIC ICONS
            Row(
              children: List.generate(icons.length, (index) {
                final isActive = index == currentIndex;
                return Expanded(
                  child: InkWell(
                    onTap: () => onTap(index),
                    child: SizedBox(
                      height: navHeight,
                      child: Center(
                        child: Padding(
                          padding:  EdgeInsets.only(bottom:isActive ?8:0 ),
                          child: Icon(
                            icons[index],
                            size: isActive ? 28 : 24,
                            color: isActive ? Colors.blue : Colors.grey,
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              }),
            ),

            /// ✨ FLYING CIRCLE ONLY
            AnimatedBuilder(
              animation: controller,
              builder: (_, __) {
                final double startX =
                    currentIndex * itemWidth + itemWidth / 2;
                final double endX =
                    targetIndex * itemWidth + itemWidth / 2;

                final double x =
                    lerpDouble(startX, endX, controller.value)! -
                        circleSize / 2;
                final double y = -30 * flyAnim.value;

                return Positioned(
                  left: x,
                  bottom: 18 + y,
                  child: Container(
                    height: circleSize,
                    width: circleSize,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: Colors.blue,
                        width: 2,
                      ),
                      color: Colors.transparent,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.blue.withOpacity(0.25),
                          blurRadius: 10,
                          offset: const Offset(0, 6),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }
}
