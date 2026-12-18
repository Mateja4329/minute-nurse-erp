import 'package:flutter/material.dart';

class RoleInfoCard extends StatelessWidget {
  final String title;
  final String description;
  final IconData icon;
  final String imagePath;

  const RoleInfoCard({
    super.key,
    required this.title,
    required this.description,
    required this.icon,
    required this.imagePath
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.only(bottom: 12), // distance between cards
      clipBehavior: Clip.antiAlias, // cuts background image on the edges
      child: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(imagePath),
            fit: BoxFit.cover, // same as CSS background-size: cover
            // Half transparent white layer on the image for text visibility
            colorFilter: ColorFilter.mode(
              Colors.white.withValues(alpha: 0.78),
              BlendMode.srcOver,
            ),
          ),
        ),
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  icon,
                  size: 28,
                  color: Theme.of(context).colorScheme.primary,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    title,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              description,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Colors.black87,
              ),
            ),
          ],
        ),
      ),
    );
  }
}