import 'dart:ui';
import 'package:flutter/material.dart';

class FlyIconBottomNav extends StatefulWidget {
  const FlyIconBottomNav({super.key});

  @override
  State<FlyIconBottomNav> createState() => _FlyIconBottomNavState();
}

class _FlyIconBottomNavState extends State<FlyIconBottomNav>
    with SingleTickerProviderStateMixin {
  int currentIndex = 0;
  int targetIndex = 0;

  late AnimationController controller;
  late Animation<double> flyAnim;
  late PageController pageController;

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

    pageController = PageController(initialPage: 0);

    controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 650),
    );

    // 🔹 Fly Upward then settle animation
    flyAnim = TweenSequence<double>([
      TweenSequenceItem<double>(
        tween: Tween<double>(begin: 0.0, end: -1.3) // negative for upward
            .chain(CurveTween(curve: Curves.easeOut)),
        weight: 55,
      ),
      TweenSequenceItem<double>(
        tween: Tween<double>(begin: -1.3, end: 0.0)
            .chain(CurveTween(curve: Curves.easeIn)),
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

    pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final itemWidth = width / icons.length;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Fly Icon Bottom Nav"),
        centerTitle: true,
      ),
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
        height: 80,
        child: OverflowBox(
          maxHeight: double.infinity,
          alignment: Alignment.bottomLeft,
          child: Stack(
            clipBehavior: Clip.none,
            alignment: Alignment.bottomLeft,
            children: [
              // static icons
              Row(
                children: List.generate(icons.length, (index) {
                  final isActive = index == currentIndex;

                  return Expanded(
                    child: InkWell(
                      onTap: () => onTap(index),
                      child: SizedBox(
                        height: 80,
                        child: Center(
                          child: Icon(
                            icons[index],
                            size: isActive ? 28 : 24,
                            color: isActive ? Colors.blue : Colors.grey,
                          ),
                        ),
                      ),
                    ),
                  );
                }),
              ),

              /// 🛫 FLYING ICON
              AnimatedBuilder(
                animation: controller,
                builder: (_, __) {
                  final double startX =
                      currentIndex * itemWidth + itemWidth / 2;
                  final double endX = targetIndex * itemWidth + itemWidth / 2;

                  final double x =
                      lerpDouble(startX, endX, controller.value)! - 15;

                  final double y = -30 * flyAnim.value;

                  return Positioned(
                    left: x,
                    bottom: 25 + y,
                    child: Icon(
                      icons[targetIndex],
                      size: 30,
                      color: Colors.blue,
                    ),
                  );
                },
              ),
            ],
          ),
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
