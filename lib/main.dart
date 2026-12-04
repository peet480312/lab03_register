// Lab L3 · Registration Form
// COE67-332
// Student ID: 67115253

import 'package:flutter/material.dart';
import 'validators.dart';

void main() => runApp(const RegisterApp());

class RegisterApp extends StatelessWidget {
  const RegisterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'Lab L3',
      home: RegisterPage(),
    );
  }
}

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {

  // Step 3: Form Key
  final _formKey = GlobalKey<FormState>();

  // Step 3: Controllers
  final _name = TextEditingController();
  final _id = TextEditingController();
  final _email = TextEditingController();
  final _year = TextEditingController();

  // Step 3: Registration Counter
  int _count = 0;

  @override
  void dispose() {
    _name.dispose();
    _id.dispose();
    _email.dispose();
    _year.dispose();

    super.dispose();
  }

  // Step 5: Register Function
  void _register() {

    // 1. Validate all form fields
    if (!_formKey.currentState!.validate()) {
      return;
    }

    // 2. Read Name and Student ID
    final name = _name.text.trim();
    final id = _id.text.trim();

    // 3. Increase registration counter
    setState(() {
      _count++;
    });

    // 4. Show registration success SnackBar
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Registered: $name ($id)'),
      ),
    );

    // 5. Clear all form fields
    _name.clear();
    _id.clear();
    _email.clear();
    _year.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Lab L3 · 67115253'),
      ),

      // Step 4: Registration Form
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [

            // Name
            TextFormField(
              controller: _name,
              decoration: const InputDecoration(
                labelText: 'Name',
              ),
              validator: validateName,
            ),

            // Student ID
            TextFormField(
              controller: _id,
              decoration: const InputDecoration(
                labelText: 'Student ID',
              ),
              keyboardType: TextInputType.number,
              validator: validateStudentId,
            ),

            // Email
            TextFormField(
              controller: _email,
              decoration: const InputDecoration(
                labelText: 'Email',
              ),
              keyboardType: TextInputType.emailAddress,
              validator: validateEmail,
            ),

            // Year
            TextFormField(
              controller: _year,
              decoration: const InputDecoration(
                labelText: 'Year',
              ),
              keyboardType: TextInputType.number,
              validator: validateYear,
            ),

            const SizedBox(height: 16),

            // Register Button
            FilledButton(
              onPressed: _register,
              child: const Text('Register'),
            ),

            const SizedBox(height: 16),

            // Registration Counter
            Text('Registered: $_count'),
          ],
        ),
      ),
    );
  }
}