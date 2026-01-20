import 'dart:ui';
import 'package:flutter/material.dart';

class BounceBottomNavIndicator extends StatefulWidget {
  const BounceBottomNavIndicator({super.key});

  @override
  State<BounceBottomNavIndicator> createState() =>
      _BounceBottomNavIndicatorState();
}

class _BounceBottomNavIndicatorState
    extends State<BounceBottomNavIndicator>
    with SingleTickerProviderStateMixin {
  int currentIndex = 0;
  int targetIndex = 0;

  late AnimationController controller;
  late Animation<double> bounceAnim;
  late PageController pageController;

  final titles = const [
    'Home Page',
    'Search Page',
    'Favorite Page',
    'Profile Page',
  ];

  @override
  void initState() {
    super.initState();

    pageController = PageController(initialPage: 0);

    controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );

    bounceAnim = TweenSequence<double>([
      TweenSequenceItem<double>(
        tween: Tween<double>(begin: 0.0, end: 1.2)
            .chain(CurveTween(curve: Curves.easeIn)),
        weight: 60,
      ),
      TweenSequenceItem<double>(
        tween: Tween<double>(begin: 1.2, end: 0.0)
            .chain(CurveTween(curve: Curves.easeOut)),
        weight: 40,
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

    pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final itemWidth = width / 4;

    return Scaffold(
      appBar: AppBar(title: Text("Bouncy Indicator"),centerTitle: true,),
      body: PageView(
        controller: pageController,
        physics: const NeverScrollableScrollPhysics(),
        children: List.generate(titles.length, (index) {
          return Center(
            child: Text(
              titles[index],
              style: Theme.of(context)
                  .textTheme
                  .headlineLarge
                  ?.copyWith(fontWeight: FontWeight.bold),
            ),
          );
        }),
      ),
      bottomNavigationBar: SizedBox(
        height: 120,
        child: Stack(
          alignment: Alignment.bottomLeft,
          children: [
            BottomNavigationBar(
              currentIndex: currentIndex,
              onTap: onTap,
              items: const [
                BottomNavigationBarItem(
                    icon: Icon(Icons.home), label: ''),
                BottomNavigationBarItem(
                    icon: Icon(Icons.search), label: ''),
                BottomNavigationBarItem(
                    icon: Icon(Icons.favorite), label: ''),
                BottomNavigationBarItem(
                    icon: Icon(Icons.person), label: ''),
              ],
              type: BottomNavigationBarType.fixed,
            ),

            /// 🏀 BOUNCING INDICATOR
            AnimatedBuilder(
              animation: controller,
              builder: (_, __) {
                final startX = currentIndex * itemWidth;
                final endX = targetIndex * itemWidth;

                final double x =
                lerpDouble(startX, endX, controller.value)!;

                final double y = -40 * bounceAnim.value;

                return Positioned(
                  left: x + itemWidth / 2 - 10,
                  bottom: 30 + y,
                  child: Container(
                    width: 20,
                    height: 20,
                    decoration: const BoxDecoration(
                      color: Colors.orange,
                      shape: BoxShape.circle,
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
    pageController.dispose();
    super.dispose();
  }
}
