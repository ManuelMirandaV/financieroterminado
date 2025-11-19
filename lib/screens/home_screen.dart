import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  Stream<QuerySnapshot<Map<String, dynamic>>> getIncomes() {
    String uid = FirebaseAuth.instance.currentUser!.uid;

    return FirebaseFirestore.instance
        .collection("usuarios")
        .doc(uid)
        .collection("transacciones")
        .snapshots();
  }

  void _navigateToLogin() {
    Navigator.pushReplacementNamed(context, '/login');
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

                    Text(
                      "\$10000",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 35,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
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
            Expanded(
              child: StreamBuilder(
                stream: getIncomes(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return Center(child: CircularProgressIndicator());
                  }

                  if (!snapshot.hasData  || snapshot.data!.docs.isEmpty) {
                    return Text("No hay ingresos");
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
                              item["tipo"] == "ingreso"
                                  ? Icons.add
                                  : Icons.remove,
                              weight: 40,
                              size: 30,
                              color: item["tipo"] == "ingreso"
                                  ? Colors.green
                                  : Colors.red,
                            ),
                            title: Text(
                              item["categoria"],
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            subtitle: Text(
                              item["descripcion"],
                              style: TextStyle(fontSize: 17),
                              overflow: TextOverflow.ellipsis,
                            ),
                            trailing: Text(
                              "\$${item["monto"]}",
                              style: TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: SizedBox(
        width: 70,
        height: 70,
        child: FloatingActionButton(
          onPressed: () {
            print("Botón central presionado!");
          },
          backgroundColor: const Color(0xFF65C1F7),
          elevation: 0,
          shape: CircleBorder(side: BorderSide(color: Colors.black, width: 1)),
          child: Icon(Icons.add, color: Colors.white, size: 35),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: Material(
        color: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(0)),
          side: BorderSide(color: Colors.black, width: 1),
        ),
        child: BottomAppBar(
          color: Colors.transparent,
          // Material ya pinta el fondo
          notchMargin: 6,
          elevation: 0,
          shape: CircularNotchedRectangle(),
          child: SizedBox(
            height: 60,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                IconButton(icon: Icon(Icons.home), onPressed: () {}),
                SizedBox(width: 40),
                IconButton(
                  icon: Icon(Icons.logout),
                  onPressed: _navigateToLogin,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/**
 * ListTile(
    title: Text(item["categoria"]),
    subtitle: Text(item["descripcion"]),
    trailing: Text("\$${item["monto"]}"),
    ),
 */
