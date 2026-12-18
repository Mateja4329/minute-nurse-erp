import 'package:client_mobile/screens/register_screen.dart';
import 'package:flutter/material.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();

  // Controllers for login credentials
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  // Local UI state for toggling password visibility
  bool _obscurePassword = true;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _handleLogin() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final mockLoginData = {
      'email': _emailController.text.trim(),
      'password': _passwordController.text,
    };

    debugPrint('Mock login payload: $mockLoginData');

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Validacija uspešna! (Mock prijava)'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Prijava na sistem'),
      ),
      // Center keeps the short form vertically centered, while SingleChildScrollView prevents overflow when keyboard opens
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // --- HEADER ---
                Icon(
                  Icons.lock_person_outlined,
                  size: 64,
                  color: Theme.of(context).colorScheme.primary,
                ),
                const SizedBox(height: 16),
                Text(
                  'Dobrodošli nazad',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'Unesite svoje kredencijale za pristup MinuteNurse ERP sistemu.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.grey[700]),
                ),
                const SizedBox(height: 32),

                // --- EMAIL FIELD ---
                TextFormField(
                  controller: _emailController,
                  textInputAction: TextInputAction.next,
                  keyboardType: TextInputType.emailAddress,
                  decoration: const InputDecoration(
                    labelText: 'Email adresa',
                    prefixIcon: Icon(Icons.email_outlined),
                    border: OutlineInputBorder(),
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

                // --- PASSWORD FIELD ---
                TextFormField(
                  controller: _passwordController,
                  obscureText: _obscurePassword,
                  textInputAction: TextInputAction.done,
                  // Triggers login directly when pressing 'Done' on the mobile keyboard
                  onFieldSubmitted: (_) => _handleLogin(),
                  decoration: InputDecoration(
                    labelText: 'Lozinka',
                    prefixIcon: const Icon(Icons.lock_outline),
                    border: const OutlineInputBorder(),
                    suffixIcon: IconButton(
                      icon: Icon(
                        _obscurePassword ? Icons.visibility_off : Icons.visibility,
                      ),
                      onPressed: () {
                        setState(() {
                          _obscurePassword = !_obscurePassword;
                        });
                      },
                    ),
                  ),
                  validator: (value) {
                    // Only check if empty on login; do not expose password length rules here
                    if (value == null || value.isEmpty) {
                      return 'Molimo unesite lozinku';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 24),

                // --- LOGIN BUTTON ---
                FilledButton(
                  style: FilledButton.styleFrom(
                    minimumSize: const Size(double.infinity, 52),
                  ),
                  onPressed: _handleLogin,
                  child: const Text(
                    'Prijavi se',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                ),
                const SizedBox(height: 16),

                // --- LINK TO REGISTER ---
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text('Nemate nalog?'),
                    TextButton(
                      onPressed: () {
                        // Replaces LoginScreen on the navigation stack so Back returns to HomeScreen
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const RegisterScreen(),
                          ),
                        );
                      },
                      child: const Text('Registrujte se'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
