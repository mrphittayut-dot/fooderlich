import 'package:flutter/material.dart';
import 'fooderlich_theme.dart';

class Card3 extends StatelessWidget {
  const Card3({super.key});
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        constraints: const BoxConstraints.expand(width: 350, height: 450),
        decoration: const BoxDecoration(
          image: DecorationImage(image: AssetImage('assets/images/vegan.jpg'), fit: BoxFit.cover),
          borderRadius: BorderRadius.all(Radius.circular(10.0)),
        ),
        child: Stack(
          children: [
            Container(decoration: BoxDecoration(color: Colors.black.withOpacity(0.6), borderRadius: const BorderRadius.all(Radius.circular(10.0)))),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(Icons.book, color: Colors.white, size: 40),
                  Text('Recipe Trends', style: FooderlichTheme.darkTextTheme.displayMedium),
                  const SizedBox(height: 30),
                  Wrap(
                    spacing: 12, runSpacing: 12,
                    children: [
                      _buildChip('Healthy'), _buildChip('Vegan'), _buildChip('Carrots'),
                      _buildChip('Greens'), _buildChip('Wheat'), _buildChip('Pescetarian'),
                      _buildChip('Mint'), _buildChip('Lemongrass'), _buildChip('Salad'), _buildChip('Water'),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildChip(String label) {
    return Chip(label: Text(label, style: FooderlichTheme.darkTextTheme.bodyLarge), backgroundColor: Colors.black.withOpacity(0.7));
  }
}