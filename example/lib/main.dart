import 'package:flutter/material.dart';
import 'package:form_validator_pro/form_validator_pro.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Form Validator Pro Example',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const ValidationExamplesPage(),
    );
  }
}

class ValidationExamplesPage extends StatefulWidget {
  const ValidationExamplesPage({super.key});

  @override
  State<ValidationExamplesPage> createState() => _ValidationExamplesPageState();
}

class _ValidationExamplesPageState extends State<ValidationExamplesPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _panController = TextEditingController();
  final _gstController = TextEditingController();
  final _phoneController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _panController.dispose();
    _gstController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Form Validator Pro Examples'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16.0),
          children: [
            const Text(
              'Global Validators',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _emailController,
              decoration: const InputDecoration(
                labelText: 'Email',
                hintText: 'Enter your email',
                border: OutlineInputBorder(),
              ),
              validator: Validator.required('Email is required')
                  .and(Validator.email('Please enter a valid email'))
                  .toFlutterValidator,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _passwordController,
              decoration: const InputDecoration(
                labelText: 'Password',
                hintText: 'Enter your password',
                border: OutlineInputBorder(),
              ),
              obscureText: true,
              validator: Validator.password(
                minLength: 8,
                specialChar: true,
              ).toFlutterValidator,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _phoneController,
              decoration: const InputDecoration(
                labelText: 'Phone Number',
                hintText: 'Enter phone number',
                border: OutlineInputBorder(),
              ),
              validator: Validator.phone(
                country: 'IN',
                allowLandline: false,
              ).toFlutterValidator,
            ),
            const SizedBox(height: 32),
            const Text(
              'India-Specific Validators',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _panController,
              decoration: const InputDecoration(
                labelText: 'PAN Number',
                hintText: 'ABCDE1234F',
                border: OutlineInputBorder(),
              ),
              validator: Validator.india.pan().toFlutterValidator,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _gstController,
              decoration: const InputDecoration(
                labelText: 'GST Number',
                hintText: '27AAPFU0939F1ZV',
                border: OutlineInputBorder(),
              ),
              validator: Validator.india.gst().toFlutterValidator,
            ),
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: () {
                if (_formKey.currentState!.validate()) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Form is valid!'),
                      backgroundColor: Colors.green,
                    ),
                  );
                }
              },
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              child: const Text('Validate Form'),
            ),
            const SizedBox(height: 32),
            const Divider(),
            const SizedBox(height: 16),
            const Text(
              'Code Examples',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            _buildCodeExample(
              'Email Validation',
              '''
Validator.email().validate('test@example.com')
''',
            ),
            _buildCodeExample(
              'India PAN',
              '''
Validator.india.pan().validate('ABCDE1234F')
''',
            ),
            _buildCodeExample(
              'USA SSN',
              '''
Validator.usa.ssn().validate('123-45-6789')
''',
            ),
            _buildCodeExample(
              'UK NINO',
              '''
Validator.uk.nino().validate('AB123456C')
''',
            ),
            _buildCodeExample(
              'EU VAT',
              '''
Validator.eu.vat(countryCode: 'DE')
  .validate('DE123456789')
''',
            ),
            _buildCodeExample(
              'Validator Chaining',
              '''
Validator.required()
  .and(Validator.email())
  .and(Validator.minLength(5))
''',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCodeExample(String title, String code) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 8),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.grey[900],
                borderRadius: BorderRadius.circular(4),
              ),
              child: Text(
                code,
                style: const TextStyle(
                  color: Colors.greenAccent,
                  fontFamily: 'monospace',
                  fontSize: 12,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
