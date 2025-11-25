import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:others/sqflite/viewmodel/asgardian_state.dart';

class AsgardianFormScreen extends StatefulWidget {
  const AsgardianFormScreen({super.key});

  @override
  State<AsgardianFormScreen> createState() => _AsgardianFormScreenState();
}

class _AsgardianFormScreenState extends State<AsgardianFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController(text: 'Thor');
  final _surnameController = TextEditingController(text: 'Odinson');
  final _ageController = TextEditingController(text: '1500');
  final _emailController = TextEditingController(text: 'thor@asgard.gov');

  @override
  void dispose() {
    _nameController.dispose();
    _surnameController.dispose();
    _ageController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  void _saveData() {
    if (_formKey.currentState!.validate()) {
      context.read<AsgardianCubit>().saveAsgardian(
        name: _nameController.text,
        surname: _surnameController.text,
        age: int.tryParse(_ageController.text) ?? 0,
        email: _emailController.text,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Asgardian Veri Toplama Arayüzü'),
        backgroundColor: Colors.blueGrey.shade800,
      ),
      body: BlocListener<AsgardianCubit, AsgardianState>(
        listener: (context, state) {
          if (state is AsgardianLoading) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Veri Mjolnir\'e kaydediliyor...')),
            );
          } else if (state is AsgardianSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  state.message,
                  style: const TextStyle(color: Colors.white),
                ),
                backgroundColor: Colors.green,
              ),
            );
          } else if (state is AsgardianFailure) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('Hata: ${state.error}'),
                backgroundColor: Colors.red,
              ),
            );
          }
        },
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                _buildTextField('Ad', _nameController, Icons.person),
                _buildTextField(
                  'Soyad',
                  _surnameController,
                  Icons.person_outline,
                ),
                _buildTextField(
                  'Yaş',
                  _ageController,
                  Icons.cake,
                  isNumeric: true,
                ),
                _buildTextField('E-posta', _emailController, Icons.email),

                const SizedBox(height: 30),
                ElevatedButton.icon(
                  onPressed: _saveData,
                  icon: BlocBuilder<AsgardianCubit, AsgardianState>(
                    builder: (context, state) {
                      if (state is AsgardianLoading) {
                        return const SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        );
                      }
                      return const Icon(Icons.save);
                    },
                  ),
                  label: const Text('Bilgileri Kaydet ve Laneti Kaldır'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blueGrey.shade600,
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    textStyle: const TextStyle(fontSize: 18),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(
    String label,
    TextEditingController controller,
    IconData icon, {
    bool isNumeric = false,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: TextFormField(
        controller: controller,
        keyboardType: isNumeric ? TextInputType.number : TextInputType.text,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon, color: Colors.blueGrey),
          border: const OutlineInputBorder(),
        ),
        validator: (value) {
          if (value == null || value.isEmpty) {
            return '$label alanı Thor için boş bırakılamaz!';
          }
          return null;
        },
      ),
    );
  }
}
