import 'package:client_mobile/models/announcement.dart';
import 'package:flutter/material.dart';

class AnnouncementsScreen extends StatelessWidget {
  const AnnouncementsScreen({super.key});

  // Mock data matching HomeScreen.jsx (will be replaced by FastAPI call later)
  static const List<Announcement> _mockAnnouncements = [
    Announcement(
      id: 1,
      date: '28. Maj 2026.',
      text: 'Počela je sezona vakcinacije protiv gripa. Zakažite svoj termin.',
    ),
    Announcement(
      id: 2, 
      date: '25. Maj 2026.', 
      text: 'Novo radno vreme laboratorije: od 07:00 do 15:00 svakog radnog dana.'
    ),
    Announcement(
      id: 3, 
      date: '20. Maj 2026.', 
      text: 'Uveli smo novog specijalistu kardiologije u naš tim!'
    )
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Aktuelna obaveštenja'),
      ),
      // ListView.builder lazily builds only the items currently visible on screen
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: _mockAnnouncements.length,
        itemBuilder: (context, index) {
          final announcement = _mockAnnouncements[index];

          return Card(
            elevation: 2,
            margin: const EdgeInsets.only(bottom: 12),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Date badge row using the primary theme color
                  Row(
                    children: [
                      Icon(
                        Icons.calendar_today_outlined,
                        size: 16,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        announcement.date,
                        style: Theme.of(context).textTheme.labelLarge?.copyWith(
                          color: Theme.of(context).colorScheme.primary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),

                  Text(
                    announcement.text,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(height: 1.4)
                  )
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}