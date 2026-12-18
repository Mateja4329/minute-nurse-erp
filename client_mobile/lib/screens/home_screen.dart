import 'package:client_mobile/screens/announcement_screen.dart';
import 'package:client_mobile/screens/contact_screen.dart';
import 'package:client_mobile/screens/login_screen.dart';
import 'package:client_mobile/screens/register_screen.dart';
import 'package:client_mobile/widgets/role_info_card.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  
  @override
  Widget build(BuildContext context) {
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('MinuteNurse ERP'),
      ),
// ------------------------------------------------ MENU DRAWER ------------------------------------------------
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero, // menu header goes to the top
          children: [
            DrawerHeader(
              decoration: BoxDecoration(
                // Pulls the same dark green color defined in main.dart
                color: Theme.of(context).appBarTheme.backgroundColor
              ),
              child: Text(
                'MinuteNurse ERP',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              )
            ),
            ListTile(
              leading: const Icon(Icons.home_outlined),
              title: const Text('Početna'),
              onTap: () {
                Navigator.pop(context); // closes Drawer
              }
            ),
            ListTile(
              leading: const Icon(Icons.campaign_outlined),
              title: const Text('Aktuelna obaveštenja'),
              onTap: () {
                // --------------------------------------------------------
                // Why pop must before push?
                // Because the pop closes the side menu (Drawer),
                // so when the user clicks Back from the notification,
                // he returns to a clean HomeScreen instead of being greeted by an open menu.
                // --------------------------------------------------------
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const AnnouncementsScreen()
                  )
                );
              }
            ),
            ListTile(
              leading: const Icon(Icons.mail_outline),
              title: const Text('Kontakt / Upit'),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const ContactScreen()
                  )
                );
              }
            )
          ],
        )
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
// ------------------------------------------------ HERO BLOCK ------------------------------------------------
            Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 28),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primaryContainer.withValues(alpha: 0.35),
                borderRadius: BorderRadius.circular(16)
              ),
              child: Column(
                children: [
                  Text(
                    'Dobrodošli u MinuteNurse ERP',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold
                    )
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'Brza koordinacija medicinskog osoblja, evidencija pacijenata i zakazivanje usluga na jednom mestu.',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Colors.grey[700],
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 24),

// ------------------------------------------------ Buttons ------------------------------------------------
                  FilledButton(
                    style: FilledButton.styleFrom(
                      minimumSize: const Size(double.infinity, 52),
                    ),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const LoginScreen()
                        )
                      );
                    },
                    child: const Text(
                      'Prijavite se na sistem',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                    )
                  ),
                  const SizedBox(height: 12),
                  OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size(double.infinity, 52),
                    ),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const RegisterScreen()
                        )
                      );
                    },
                    child: const Text(
                      'Kreirajte nalog',
                      style: TextStyle(fontSize: 16),
                    )
                  )
                ],
              ),
            ),
            const SizedBox(height: 28),
// ------------------------------------------------ ROLE INFO CARD ------------------------------------------------------------------------
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Kome je sistem namenjen?',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 12),

            const RoleInfoCard(
              title: 'Za Pacijente',
              description: 'Brzo zakazivanje pregleda, uvid u istoriju bolesti i direktna komunikacija sa medicinskim timom.',
              icon: Icons.people_alt_rounded,
              imagePath: 'assets/images/patient_image.jpg',
            ),
            const RoleInfoCard(
              title: 'Za Medicinsko Osoblje',
              description: 'Efikasno vođenje smena, upravljanje zdravstvenim kartonima i trenutni pristup hitnim zadacima.',
              icon: Icons.work_history,
              imagePath: 'assets/images/medical_staff_image.jpg',
            ),
            const RoleInfoCard(
              title: 'Za Administratore',
              description: 'Potpuna kontrola nad korisničkim nalozima, CRUD operacije nad bazom podataka i praćenje rada sistema.',
              icon: Icons.admin_panel_settings,
              imagePath: 'assets/images/admin_image.jpg',
            ),
            const SizedBox(height: 24),
          ],
        )
      ),

      // ====== WILL BE USED FOR LOGGED IN USERS ========
      /*bottomNavigationBar: NavigationBar(
        selectedIndex: 0, // Currently static (mock data)
        onDestinationSelected: (int index) {
          // TODO: Tab switch
        },
        destinations: const [
            NavigationDestination(icon: Icon(Icons.home_outlined), label: 'Početna'),
            NavigationDestination(icon: Icon(Icons.login), label: 'Prijava'),
            NavigationDestination(icon: Icon(Icons.person_outline), label: 'Profil')
            // TODO: Try to find on google custom icons and add them to pubspec.yaml
        ]
      ),*/
    );
  }
}