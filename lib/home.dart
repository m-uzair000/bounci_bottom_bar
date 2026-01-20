import 'package:flutter/material.dart';

import 'pages/bounce_bottom_nav_indicator.dart';
import 'pages/bounce_icon_bottom_nav.dart';
import 'pages/fly_icon_bottom_nav.dart';
import 'pages/flying_circle_bottom_nav.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Nav Bar Animation Home")),
      body: SizedBox(
        width: double.infinity,
        height: double.infinity,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            OutlinedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                    const FlyingCircleOnlyNav(),
                  ),
                );
              },
              child: const Text("Fly Circle"),
            ),
            SizedBox(height: 12,),
            OutlinedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                    const BounceBottomNavIndicator(),
                  ),
                );
              },
              child: const Text("Bouncy Indicator"),
            ),
            SizedBox(height: 12,),
            OutlinedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                    const BounceIconBottomNav(),
                  ),
                );
              },
              child: const Text("Bouncy Icon"),
            ),
            SizedBox(height: 12,),
            OutlinedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                    const FlyIconBottomNav(),
                  ),
                );
              },
              child: const Text("Fly Icon"),
            ),
          ],
        ),
      ),
    );
  }
}
