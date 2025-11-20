import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:financiero/utils/notifications.dart';
import 'package:financiero/widgets/custom_navigation_bar.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:toastification/toastification.dart';

import '../widgets/custom_floating_button.dart';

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
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    _descripcionController.dispose();
    _amountController.dispose();
    super.dispose();
  }

  void _registerTransaction() async {
    final amount = _amountController.text.trim();
    final description = _descripcionController.text.trim();


    if (_typeSelected == null || _categorySelected == null || amount.isEmpty || description.isEmpty) {
      Notifications.showError("Por favor completa todos los campos", context);
      return;
    }

    try{

      String uid = FirebaseAuth.instance.currentUser!.uid;

      await FirebaseFirestore.instance
          .collection('usuarios')
          .doc(uid)
          .collection('transacciones')
          .add({
        'categoria': _categorySelected,
        'descripcion': _descripcionController.text,
        'monto': int.parse(_amountController.text),
        'tipo': _typeSelected?.toLowerCase(),
        'fecha': FieldValue.serverTimestamp(),
      });

      _amountController.clear();
      _descripcionController.clear();

      setState(() {
        _categorySelected = null;
        _typeSelected = null;
      });

      Notifications.showSuccess("Transacción registrada con éxito", context);

    } catch (e) {
      Notifications.showError("Error al registrar la transacción", context);
    }
  }

  Widget _typeDropdown() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.black, width: 1),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15),
        child: DropdownButtonHideUnderline(
          child: DropdownButton<String>(
            value: _typeSelected,
            hint: const Text(
              "Selecciona un tipo",
              style: TextStyle(fontSize: 20, color: Colors.black54),
            ),
            isExpanded: true,
            dropdownColor: Colors.white,
            style: const TextStyle(fontSize: 20, color: Colors.black54),

            items: const [
              DropdownMenuItem(
                value: "Ingreso",
                child: Row(
                  children: [
                    Icon(Icons.add, color: Color(0xFF65C1F7)),
                    SizedBox(width: 8),
                    Text("Ingreso"),
                  ],
                ),
              ),
              DropdownMenuItem(
                value: "Egreso",
                child: Row(
                  children: [
                    Icon(Icons.remove, color: Color(0xFF65C1F7)),
                    SizedBox(width: 8),
                    Text("Egreso"),
                  ],
                ),
              ),
            ],

            onChanged: (value) {
              setState(() {
                _typeSelected = value;
              });
            },
          ),
        ),
      ),
    );
  }

  Widget _categoryDropdown() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.black, width: 1),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15),
        child: DropdownButtonHideUnderline(
          child: DropdownButton<String>(
            value: _categorySelected,
            hint: const Text(
              "Selecciona una categoría",
              style: TextStyle(fontSize: 20, color: Colors.black54),
            ),
            isExpanded: true,
            dropdownColor: Colors.white,
            style: const TextStyle(fontSize: 20, color: Colors.black54),

            items: const [
              DropdownMenuItem(
                value: "Trabajo",
                child: Row(
                  children: const [
                    Icon(Icons.work, color: Color(0xFF65C1F7)),
                    SizedBox(width: 10),
                    Text("Trabajo"),
                  ],
                ),
              ),

              DropdownMenuItem(
                value: "Comida",
                child: Row(
                  children: const [
                    Icon(Icons.restaurant, color: Color(0xFF65C1F7)),
                    SizedBox(width: 10),
                    Text("Comida"),
                  ],
                ),
              ),

              DropdownMenuItem(
                value: "Casa",
                child: Row(
                  children: [
                    Icon(Icons.home, color: Color(0xFF65C1F7)),
                    SizedBox(width: 10),
                    Text("Casa"),
                  ],
                ),
              ),

              DropdownMenuItem(
                value: "Transporte",
                child: Row(
                  children: [
                    Icon(Icons.directions_bus, color: Color(0xFF65C1F7)),
                    SizedBox(width: 10),
                    Text("Transporte"),
                  ],
                ),
              ),
            ],

            onChanged: (value) {
              setState(() {
                _categorySelected = value;
              });
            },
          ),
        ),
      ),
    );
  }

  Widget _amountInput() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.black, width: 1),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15),
        child: TextField(
          keyboardType: TextInputType.number,
          controller: _amountController,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          style: const TextStyle(color: Colors.black54, fontSize: 20),
          decoration: const InputDecoration(
            border: InputBorder.none,
            hintText: 'Monto de la transacción',
            prefixIconConstraints: BoxConstraints(minWidth: 0, minHeight: 0),
            hintStyle: TextStyle(fontSize: 20, color: Colors.black54),
          ),
        ),
      ),
    );
  }

  Widget _descriptionInput() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.black, width: 1),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
        child: TextField(
          controller: _descripcionController,
          maxLines: null,
          minLines: 3,
          maxLength: 100,
          style: const TextStyle(color: Colors.black54, fontSize: 20),
          decoration: const InputDecoration(
            border: InputBorder.none,
            hintText: 'Descripción de la transacción',
            hintStyle: TextStyle(fontSize: 20, color: Colors.black54),
          ),
        ),
      ),
    );
  }

  Widget _buttonRegister() {
    return InkWell(
      onTap: _registerTransaction,
      child: Container(
        height: 60,
        decoration: BoxDecoration(
          color: const Color(0xFF65C1F7),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: Colors.black, width: 1),
        ),
        child: const Center(
          child: Text(
            "Registrar transacción",
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F2F2),
      body: Center(
        child: SizedBox(
          width: 360,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 150),
              Text(
                "Registra una transacción",
                textAlign: TextAlign.left,
                style: TextStyle(fontSize: 30, fontWeight: FontWeight.normal),
              ),
              const SizedBox(height: 30),
              _amountInput(),
              const SizedBox(height: 30),
              _categoryDropdown(),
              const SizedBox(height: 15),
              _typeDropdown(),
              const SizedBox(height: 15),
              _descriptionInput(),
              const SizedBox(height: 15),
              _buttonRegister(),
            ],
          ),
        ),
      ),

      floatingActionButton: const CustomFloatingButton(),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: const CustomNavigationBar(),
    );
  }
}
