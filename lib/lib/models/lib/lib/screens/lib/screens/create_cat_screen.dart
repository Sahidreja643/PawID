
import 'package:flutter/material.dart';

import '../models/cat_profile.dart';

class CreateCatScreen extends StatefulWidget {
  const CreateCatScreen({super.key});

  @override
  State<CreateCatScreen> createState() => _CreateCatScreenState();
}

class _CreateCatScreenState extends State<CreateCatScreen> {
  final _formKey = GlobalKey<FormState>();

  final _catNameController = TextEditingController();
  final _ownerNameController = TextEditingController();
  final _usernameController = TextEditingController();
  final _photoUrlController = TextEditingController();

  DateTime? _dateOfBirth;
  String? _gender;

  @override
  void dispose() {
    _catNameController.dispose();
    _ownerNameController.dispose();
    _usernameController.dispose();
    _photoUrlController.dispose();
    super.dispose();
  }

  Future<void> _selectDate() async {
    final selected = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: Color(0xFFD96B9B),
              onPrimary: Colors.white,
              surface: Colors.white,
              onSurface: Color(0xFFAD527B),
            ),
          ),
          child: child!,
        );
      },
    );

    if (selected != null) {
      setState(() {
        _dateOfBirth = selected;
      });
    }
  }

  void _createProfile() {
    if (!_formKey.currentState!.validate()) return;

    if (_dateOfBirth == null || _gender == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please select date of birth and gender.'),
        ),
      );
      return;
    }

    final profile = CatProfile(
      catId: 'PENDING',
      catName: _catNameController.text.trim(),
      photoUrl: _photoUrlController.text.trim(),
      dateOfBirth: _dateOfBirth!,
      gender: _gender!,
      ownerName: _ownerNameController.text.trim(),
      username: _usernameController.text.trim(),
      profileUrl: '',
    );

    Navigator.of(context).pop(profile);
  }

  InputDecoration _decoration(String label, IconData icon) {
    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(
        icon,
        color: const Color(0xFFD96B9B),
      ),
      filled: true,
      fillColor: const Color(0xFFFFF4F8),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(17),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(17),
        borderSide: const BorderSide(
          color: Color(0xFFF5D5E2),
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(17),
        borderSide: const BorderSide(
          color: Color(0xFFD96B9B),
          width: 1.5,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    const pink = Color(0xFFD96B9B);
    const darkPink = Color(0xFFAD527B);

    return Scaffold(
      backgroundColor: const Color(0xFFFFF8FB),
      appBar: AppBar(
        title: const Text(
          'Create Cat ID',
          style: TextStyle(
            color: darkPink,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: const Color(0xFFFFF8FB),
        elevation: 0,
        iconTheme: const IconThemeData(color: darkPink),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(22),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Icon(
                  Icons.pets_rounded,
                  size: 58,
                  color: pink,
                ),
                const SizedBox(height: 12),
                const Text(
                  'Give Your Cat an Identity',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 23,
                    fontWeight: FontWeight.bold,
                    color: darkPink,
                  ),
                ),
                const SizedBox(height: 26),

                TextFormField(
                  controller: _catNameController,
                  decoration: _decoration(
                    'Cat Name',
                    Icons.pets_outlined,
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Please enter your cat name';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 17),

                TextFormField(
                  controller: _photoUrlController,
                  keyboardType: TextInputType.url,
                  decoration: _decoration(
                    'Cat Photo URL (optional)',
                    Icons.image_outlined,
                  ),
                ),
                const SizedBox(height: 17),

                InkWell(
                  onTap: _selectDate,
                  borderRadius: BorderRadius.circular(17),
                  child: InputDecorator(
                    decoration: _decoration(
                      'Date of Birth',
                      Icons.calendar_month_outlined,
                    ),
                    child: Text(
                      _dateOfBirth == null
                          ? 'Select date of birth'
                          : '${_dateOfBirth!.day}/'
                              '${_dateOfBirth!.month}/'
                              '${_dateOfBirth!.year}',
                      style: TextStyle(
                        color: _dateOfBirth == null
                            ? Colors.grey
                            : darkPink,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 17),

                DropdownButtonFormField<String>(
                  value: _gender,
                  decoration: _decoration(
                    'Gender',
                    Icons.transgender,
                  ),
                  items: const [
                    DropdownMenuItem(
                      value: 'Male',
                      child: Text('Male'),
                    ),
                    DropdownMenuItem(
                      value: 'Female',
                      child: Text('Female'),
                    ),
                    DropdownMenuItem(
                      value: 'Unknown',
                      child: Text('Unknown'),
                    ),
                  ],
                  onChanged: (value) {
                    setState(() {
                      _gender = value;
                    });
                  },
                ),
                const SizedBox(height: 17),

                TextFormField(
                  controller: _ownerNameController,
                  decoration: _decoration(
                    'Owner Name',
                    Icons.person_outline,
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Please enter owner name';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 17),

                TextFormField(
                  controller: _usernameController,
                  decoration: _decoration(
                    'Owner Username',
                    Icons.alternate_email,
                  ),
                  validator: (value) {
                    final username = value?.trim() ?? '';
                    if (username.isEmpty) {
                      return 'Please enter username';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 28),

                SizedBox(
                  height: 54,
                  child: ElevatedButton(
                    onPressed: _createProfile,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: pink,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18),
                      ),
                    ),
                    child: const Text(
                      'Create Cat Profile',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
