import 'package:flutter/material.dart';

class ContactScreen extends StatefulWidget {
  const ContactScreen({super.key});

  @override
  State<ContactScreen> createState() => _ContactScreenState();
}

class _ContactScreenState extends State<ContactScreen> {
  final _formKey = GlobalKey<FormState>();

  // Controllers matching FastAPI 'api/email/inquiry' payload
  final _emailController = TextEditingController();
  final _messageController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  void _handleSendInquiry() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    // Dismiss the on-screen keyboard
    FocusScope.of(context).unfocus();

    final mockInquiryData = {
      'email': _emailController.text.trim(),
      'message': _messageController.text.trim(),
    };

    debugPrint('Mock inquiry payload: $mockInquiryData');

    // Clear form fields after successful submission (like setQuery('') in React)
    _emailController.clear();
    _messageController.clear();

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Upit je uspešno poslat! Naša služba će Vam ubrzo odgovoriti.'),
      ),
    );
  }

  // Temporary mock handler until we add the 'url_launcher' package
  void _handleMockLinkTap(String target) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Otvaranje (mock): $target'),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Dart equivalent to JS 'new Date().getFullYear()'
    final currentYear = DateTime.now().year;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Kontakt i podrška'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // -------- EMERGENCY CONTACTS (from Footer.jsx) --------
            Text(
              'Hitni kontakt',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Card(
              elevation: 2,
              child: Column(
                children: [
                  ListTile(
                    leading: CircleAvatar(
                      backgroundColor: Theme.of(context).colorScheme.primaryContainer,
                      child: Icon(
                        Icons.local_hospital_outlined,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                    ),
                    title: const Text(
                      'Dežurna služba (Med. osoblje)',
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                    subtitle: const Text('+381 64 994 9994'),
                    trailing: const Icon(Icons.phone_forwarded_outlined),
                    onTap: () => _handleMockLinkTap('tel:+381649949994')
                  ),
                  const Divider(height: 1),
                  
                  ListTile(
                    leading: CircleAvatar(
                      backgroundColor: Theme.of(context).colorScheme.primaryContainer,
                      child: Icon(
                        Icons.support_agent_outlined,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                    ),
                    title: const Text(
                      'Tehnička Podrška (Admin)',
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                    subtitle: const Text('+381 63 855 1101'),
                    trailing: const Icon(Icons.phone_forwarded_outlined),
                    onTap: () => _handleMockLinkTap('tel:+381638551101')
                  )
                ],
              ),
            ),
            const SizedBox(height: 24),

            // -------- QUICK INQUIRY FORM (from HomeScreen.jsx) --------
            Text(
              'Imate pitanje?',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'Potrebna Vam je informacija? Pošaljite nam brzi upit i naša dežurna služba će Vam odgovoriti.',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Colors.grey[700],
              ),
            ),
            const SizedBox(height: 12),
            Card(
              elevation: 2,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      TextFormField(
                        controller: _emailController,
                        keyboardType: TextInputType.emailAddress,
                        textInputAction: TextInputAction.next,
                        decoration: const InputDecoration(
                          labelText: 'Email adresa',
                          prefixIcon: Icon(Icons.email_outlined),
                          border: OutlineInputBorder()
                        ),
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Molimo unesite email adresu';
                          }
                          if (!value.contains('@')) {
                            return 'Unesite ispravnu email adresu';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 16),

                      // Multiline message field (Flutter equivalent to HTML <textarea>)
                      TextFormField(
                        controller: _messageController,
                        minLines: 4,
                        maxLines: 6,
                        keyboardType: TextInputType.multiline,
                        decoration: const InputDecoration(
                          labelText: 'Vaše pitanje',
                          hintText: 'Kako možemo da Vam pomognemo?',
                          alignLabelWithHint: true, // Keeps label at the top-left of the multiline box
                          border: OutlineInputBorder(),
                        ),
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Molimo unesite poruku';
                          }
                          if (value.trim().length < 10) {
                            return 'Poruka mora imati najmanje 10 karaktera';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 16),

                      FilledButton.icon(
                        style: FilledButton.styleFrom(
                          minimumSize: const Size(double.infinity, 52),
                        ),
                        onPressed: _handleSendInquiry,
                        icon: const Icon(Icons.send_outlined),
                        label: const Text(
                          'Pošalji upit',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),

            // -------- 3. OFFICIAL LINKS & PARTNERS (from Footer.jsx) --------
            Text(
              'Zvanični linkovi i partneri',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Card(
              elevation: 2,
              child: Column(
                children: [
                  ListTile(
                    leading: Icon(
                      Icons.language,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                    title: const Text('Zvanični website'),
                    subtitle: const Text('minutenurse.rs'),
                    trailing: const Icon(Icons.open_in_new, size: 20),
                    onTap: () => _handleMockLinkTap('https://minutenurse.rs/'),
                  ),
                  const Divider(height: 1),
                  ListTile(
                    leading: Icon(
                      Icons.language,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                    title: const Text('Zvanični website'),
                    subtitle: const Text('kucnanega.co'),
                    trailing: const Icon(Icons.home_work_outlined, size: 20),
                    onTap: () => _handleMockLinkTap('https://kucnanega.co/'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 28),

            // -------- 4. APP INFO & COPYRIGHT --------
            Text(
              '© $currentYear MinuteNurse ERP. Sva prava zadržana.',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: Colors.grey[600],
              ),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}
