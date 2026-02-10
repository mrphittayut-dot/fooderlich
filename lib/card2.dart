import 'package:flutter/material.dart';
import 'fooderlich_theme.dart';

class Card2 extends StatelessWidget {
  const Card2({super.key});
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        constraints: const BoxConstraints.expand(width: 350, height: 450),
        decoration: const BoxDecoration(
          image: DecorationImage(image: AssetImage('assets/images/ชานม1.jpg'), fit: BoxFit.cover),
          borderRadius: BorderRadius.all(Radius.circular(10.0)),
        ),
        child: Column(
          children: [
            ListTile(
              leading: const CircleAvatar(backgroundImage: AssetImage('assets/images/ชานม1.jpg')),
              title: Text('Ronaldo Mike', style: FooderlichTheme.lightTextTheme.displayMedium),
              subtitle: Text('Smoothie Connoisseur', style: FooderlichTheme.lightTextTheme.displaySmall),
              trailing: IconButton(icon: const Icon(Icons.favorite_border), onPressed: () {}),
            ),
            Expanded(
              child: Stack(
                children: [
                  Positioned(bottom: 16, right: 16, child: Text('Recipe', style: FooderlichTheme.lightTextTheme.displayLarge)),
                  Positioned(bottom: 70, left: 16, child: RotatedBox(quarterTurns: 3, child: Text('Smoothies', style: FooderlichTheme.lightTextTheme.displayLarge))),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}