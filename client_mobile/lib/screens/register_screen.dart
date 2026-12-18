import 'package:client_mobile/screens/login_screen.dart';
import 'package:flutter/material.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  // === Key used to access the validation of the entire form ===
  // ------------------------------------------------------
  // Flutter has a built-in Form widget that validates all fields
  // at once with one call and prints red error messages right 
  // below the invalid fields (much cleaner than the JS alert() window).
  // ------------------------------------------------------
  final _formKey = GlobalKey<FormState>();

  // TextEditingController are like useStates in React (I think)
  final _firstNameController = TextEditingController();
  final _lastNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _addressController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  // local UI state for hiding the password (like that eye icon on the text box)
  bool _obscurePassword = true;

  // MANDATORY: Freeing memory when the screen is closed (like cleanup in useEffect)
  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _addressController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _handleSubmit() {
    // Runs the validator function on EACH TextFormField within the Form
    if (!_formKey.currentState!.validate()) {
      return; // If at least one field has an error, stop here
    }

    // Preparing data for FastAPI UserCreateDTO
    final mockUserData = {
      'first_name': _firstNameController.text.trim(),
      'last_name': _lastNameController.text.trim(),
      'email': _emailController.text.trim(),
      'phone_number': _phoneController.text.trim(),
      'address': _addressController.text.trim(),
      'password': _passwordController.text,
      'confirm_password': _confirmPasswordController.text,
    };

    debugPrint('Mock registracija (Pacijent): $mockUserData');

    // like alert() in React
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Validacija prošla! (Mock registracija uspešna)'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Kreirajte nalog'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey, // We associate the Form widget with our key
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Registracija pacijenta',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                'Popunite podatke ispod da biste otvorili svoj karton u sistemu.',
                style: TextStyle(color: Colors.grey[700]),
              ),
              const SizedBox(height: 24),

              // --- FIRST NAME ---
              TextFormField(
                controller: _firstNameController,
                textInputAction: TextInputAction.next,
                decoration: const InputDecoration(
                  labelText: 'Ime',
                  prefixIcon: Icon(Icons.person_outline),
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Molimo unesite ime';
                  }
                  return null; // field is valid
                },
              ),
              const SizedBox(height: 16),

              // --- LAST NAME ---
              TextFormField(
                controller: _lastNameController,
                textInputAction: TextInputAction.next,
                decoration: const InputDecoration(
                  labelText: 'Prezime',
                  prefixIcon: Icon(Icons.person_outline),
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty){
                    return 'Molimo unesite prezime';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // --- EMAIL ---
              TextFormField(
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                textInputAction: TextInputAction.next,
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

              // --- PHONE ---
              TextFormField(
                controller: _phoneController,
                textInputAction: TextInputAction.next,
                keyboardType: TextInputType.phone,
                decoration: const InputDecoration(
                  labelText: 'Broj telefona',
                  prefixIcon: Icon(Icons.phone),
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if(value == null || value.trim().isEmpty){
                    return 'Molimo unesite broj telefona';
                  }
                  final cleaned = value.trim();
                  final isValidPhone = RegExp(r'^[0-9+\s\-/]{8,15}$').hasMatch(cleaned);
                  if (!isValidPhone) {
                    return 'Unesite ispravan broj telefona';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // --- ADDRESS ---
              TextFormField(
                controller: _addressController,
                textInputAction: TextInputAction.next,
                keyboardType: TextInputType.streetAddress,
                decoration: const InputDecoration(
                  labelText: 'Adresa boravka',
                  prefixIcon: Icon(Icons.location_city),
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if(value == null || value.isEmpty){
                    return 'Molimo unesite adresu boravka';
                  }
                  // Checks that the string has at least one letter AND at least one digit
                  final hasLetter = RegExp(r'[a-zA-Z\u00C0-\u024F]').hasMatch(value);
                  final hasNumber = RegExp(r'[0-9]').hasMatch(value);
                  if (!hasLetter || !hasNumber) {
                    return 'Unesite validnu adresu boravka';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // --- PASSWORD ---
              TextFormField(
                controller: _passwordController,
                obscureText: _obscurePassword,
                textInputAction: TextInputAction.next,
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
                  if (value == null || value.length < 6) {
                    return 'Lozinka mora imati najmanje 6 karaktera';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // --- CONFIRM PASSWORD ---
              TextFormField(
                controller: _confirmPasswordController,
                obscureText: _obscurePassword,
                textInputAction: TextInputAction.done,
                decoration: const InputDecoration(
                  labelText: 'Potvrdite lozinku',
                  prefixIcon: Icon(Icons.lock_reset),
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value != _passwordController.text) {
                    return 'Lozinke se ne poklapaju!';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 24),

              // --- REGISTRATION BUTTON ---
              FilledButton(
                style: FilledButton.styleFrom(
                  minimumSize: const Size(double.infinity, 52),
                ),
                onPressed: _handleSubmit,
                child: const Text(
                  'Registruj se',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
              ),
              const SizedBox(height: 16),

              // --- LINK FOR LOGIN ---
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('Već imate nalog?'),
                  TextButton(
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const LoginScreen()
                        )
                      );
                    },
                    child: const Text('Prijavite se'),
                  ),
                ],
              ),
              const SizedBox(height: 16)
            ],
          ),
        ),
      ),
    );
  }
}
