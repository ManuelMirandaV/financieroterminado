import 'dart:ui';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:financiero/utils/notifications.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class RegisterTransactionScreen extends StatefulWidget {
  const RegisterTransactionScreen({super.key});

  @override
  State<RegisterTransactionScreen> createState() =>
      _RegisterTransactionScreenState();
}

class _RegisterTransactionScreenState extends State<RegisterTransactionScreen> {
  String? _categorySelected;
  String? _typeSelected;

  final TextEditingController _descripcionController = TextEditingController();
  final TextEditingController _amountController = TextEditingController();

  @override
  void dispose() {
    _descripcionController.dispose();
    _amountController.dispose();
    super.dispose();
  }

  void _registerTransaction() async {
    final amountText = _amountController.text.trim();
    final description = _descripcionController.text.trim();

    if (_typeSelected == null ||
        _categorySelected == null ||
        amountText.isEmpty ||
        description.isEmpty) {
      Notifications.showError("Completa todos los campos", context);
      return;
    }

    final monto = int.tryParse(amountText);
    if (monto == null) {
      Notifications.showError("Monto inválido", context);
      return;
    }

    try {
      String uid = FirebaseAuth.instance.currentUser!.uid;

      await FirebaseFirestore.instance
          .collection('usuarios')
          .doc(uid)
          .collection('transacciones')
          .add({
            'categoria': _categorySelected,
            'descripcion': description,
            'monto': monto,
            'tipo': _typeSelected?.toLowerCase(),
            'fecha': FieldValue.serverTimestamp(),
          });

      Navigator.pop(context);
    } catch (e) {
      Notifications.showError("Error al guardar", context);
    }
  }

  Widget _inputField({required Widget child}) {
    return Container(
      height: 52,
      decoration: BoxDecoration(
        color: const Color(0xFF2A2D32),
        borderRadius: BorderRadius.circular(6),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: child,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF7C9DA5), Color(0xFF6A7C84), Color(0xFF55606A)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
          child: SafeArea(
            child: Center(
              child: SingleChildScrollView(
                child: Container(
                  width: 330,
                  padding: const EdgeInsets.all(28),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1C1F22),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Column(
                    children: [
                      const Text(
                        "Registrar Transacción",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          letterSpacing: 1.8,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 25),

                      _inputField(
                        child: TextField(
                          controller: _amountController,
                          keyboardType: TextInputType.number,
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly,
                          ],
                          style: const TextStyle(color: Colors.white),
                          decoration: const InputDecoration(
                            icon: Icon(
                              Icons.attach_money,
                              color: Colors.white70,
                            ),
                            hintText: "Monto",
                            hintStyle: TextStyle(color: Colors.white54),
                            border: InputBorder.none,
                          ),
                        ),
                      ),
                      const SizedBox(height: 15),

                      _inputField(
                        child: DropdownButtonHideUnderline(
                          child: DropdownButton(
                            value: _categorySelected,
                            hint: const Text(
                              "Categoria",
                              style: TextStyle(color: Colors.white54),
                            ),
                            dropdownColor: const Color(0xFF1C1F22),
                            iconEnabledColor: Colors.white70,
                            style: const TextStyle(color: Colors.white),
                            isExpanded: true,
                            items: const [
                              DropdownMenuItem(
                                value: "Alimentación",
                                child: Text("Alimentación"),
                              ),
                              DropdownMenuItem(
                                value: "Vestimenta",
                                child: Text("Vestimenta"),
                              ),
                              DropdownMenuItem(
                                value: "Salud e Higiene",
                                child: Text("Salud e Higiene"),
                              ),
                              DropdownMenuItem(
                                value: "Entretenimiento",
                                child: Text("Entretenimiento"),
                              ),
                              DropdownMenuItem(
                                value: "Financiero",
                                child: Text("Financiero"),
                              ),
                              DropdownMenuItem(
                                value: "Gym",
                                child: Text("Gym"),
                              ),
                              DropdownMenuItem(
                                value: "Mecanico",
                                child: Text("Mecanico"),
                              ),
                              DropdownMenuItem(
                                value: "Extras",
                                child: Text("Extras"),
                              ),
                            ],
                            onChanged: (v) =>
                                setState(() => _categorySelected = v),
                          ),
                        ),
                      ),
                      const SizedBox(height: 15),

                      _inputField(
                        child: DropdownButtonHideUnderline(
                          child: DropdownButton(
                            value: _typeSelected,
                            hint: const Text(
                              "Tipo",
                              style: TextStyle(color: Colors.white54),
                            ),
                            dropdownColor: const Color(0xFF1C1F22),
                            iconEnabledColor: Colors.white70,
                            style: const TextStyle(color: Colors.white),
                            isExpanded: true,
                            items: const [
                              DropdownMenuItem(
                                value: "Ingreso",
                                child: Text("Ingreso"),
                              ),
                              DropdownMenuItem(
                                value: "Egreso",
                                child: Text("Egreso"),
                              ),
                            ],
                            onChanged: (v) => setState(() => _typeSelected = v),
                          ),
                        ),
                      ),
                      const SizedBox(height: 15),

                      _inputField(
                        child: TextField(
                          controller: _descripcionController,
                          style: const TextStyle(color: Colors.white),
                          decoration: const InputDecoration(
                            icon: Icon(
                              Icons.description,
                              color: Colors.white70,
                            ),
                            hintText: "Descripción",
                            hintStyle: TextStyle(color: Colors.white54),
                            border: InputBorder.none,
                          ),
                        ),
                      ),
                      const SizedBox(height: 30),

                      SizedBox(
                        width: double.infinity,
                        height: 48,
                        child: TextButton(
                          onPressed: _registerTransaction,
                          style: TextButton.styleFrom(
                            backgroundColor: Colors.white,
                            foregroundColor: Colors.black,
                          ),
                          child: const Text(
                            "Guardar",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),

                      SizedBox(
                        width: double.infinity,
                        height: 48,
                        child: TextButton(
                          onPressed: () => Navigator.pop(context),
                          style: TextButton.styleFrom(
                            backgroundColor: const Color(0xFF8FBF98),
                            foregroundColor: Colors.black,
                          ),
                          child: const Text(
                            "Cancelar",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 15,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
