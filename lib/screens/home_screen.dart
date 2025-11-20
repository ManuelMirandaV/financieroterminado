import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:financiero/widgets/custom_floating_button.dart';
import 'package:financiero/widgets/custom_navigation_bar.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  Widget _listTransactions() {
    String uid = FirebaseAuth.instance.currentUser!.uid;

    return StreamBuilder(
      stream: FirebaseFirestore.instance
          .collection("usuarios")
          .doc(uid)
          .collection("transacciones")
          .snapshots(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Center(
            child: CircularProgressIndicator(color: const Color(0xFF65C1F7)),
          );
        }

        if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
          return Column(
            children: [
              SizedBox(height: 50),
              Icon(Icons.info_outline, size: 80, color: Colors.black26),
              SizedBox(height: 20),
              Text(
                "No hay transacciones registradas.",
                style: TextStyle(fontSize: 18, color: Colors.black26),
              ),
            ],
          );
        }

        final ingresos = snapshot.data!;

        return ListView.builder(
          itemCount: ingresos.size,
          itemBuilder: (context, index) {
            final item = ingresos.docs[index].data();
            return Padding(
              padding: EdgeInsets.only(left: 50, right: 50, bottom: 10),
              child: Container(
                height: 75,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: Colors.black, width: 1),
                ),
                child: ListTile(
                  leading: Icon(
                    item["tipo"].toString().toLowerCase() == "ingreso" ? Icons.add : Icons.remove,
                    weight: 40,
                    size: 30,
                    color: item["tipo"].toString().toLowerCase() == "ingreso"
                        ? Colors.green
                        : Colors.red,
                  ),
                  title: Text(
                    item["categoria"],
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
                  ),
                  subtitle: Text(
                    item["descripcion"],
                    style: TextStyle(fontSize: 17),
                    overflow: TextOverflow.ellipsis,
                  ),
                  trailing: Text(
                    "\$${item["monto"]}",
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.w500),
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _currentBalanceWidget() {
    String uid = FirebaseAuth.instance.currentUser!.uid;

    return StreamBuilder(
      stream: FirebaseFirestore.instance
          .collection("usuarios")
          .doc(uid)
          .collection("transacciones")
          .snapshots(),

      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return Text(
            "Cargando...",
            style: TextStyle(
              color: Colors.white,
              fontSize: 35,
              fontWeight: FontWeight.w600,
            ),
          );
        }

        final docs = snapshot.data!.docs;
        double balance = 0;

        for (var doc in docs) {
          final data = doc.data();
          final monto = (data["monto"] as num).toDouble();
          final tipo = data["tipo"];

          if (tipo.toString().toLowerCase() == "ingreso") {
            balance += monto;
          } else {
            balance -= monto;
          }
        }

        return Text(
          "\$${balance.toStringAsFixed(2)}",
          style: TextStyle(
            color: Colors.white,
            fontSize: 35,
            fontWeight: FontWeight.w600,
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F2F2),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            const SizedBox(height: 50),
            Container(
              width: 300,
              height: 120,
              decoration: BoxDecoration(
                color: const Color(0xFF65C1F7),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.black, width: 1),
              ),
              child: Center(
                child: Column(
                  children: [
                    SizedBox(height: 20),
                    Text(
                      "Balance Total:",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.normal,
                      ),
                    ),
                    _currentBalanceWidget(),
                  ],
                ),
              ),
            ),
            SizedBox(height: 80),
            SizedBox(
              width: 300,
              child: Text(
                "Transacciones",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.normal),
              ),
            ),
            SizedBox(height: 10),
            Expanded(child: _listTransactions()),
          ],
        ),
      ),
      floatingActionButton: const CustomFloatingButton(),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: const CustomNavigationBar()
    );
  }
}

