import 'package:flutter/material.dart';
import 'package:flutter_produits/add_produit.dart';
import 'package:flutter_produits/produit_box.dart';

class ProduitsListe extends StatefulWidget {
  const ProduitsListe({super.key});

  @override
  State<ProduitsListe> createState() => _ProduitsListeState();
}

class _ProduitsListeState extends State<ProduitsListe> {
  final TextEditingController nomController = TextEditingController();

  List<List<dynamic>> liste = [
    ["Produit 1", false],
    ["Produit 2", true],
    ["Produit 3", false],
    ["Produit 4", false],
    ["Produit 5", false]
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Produits')),
      floatingActionButton: FloatingActionButton(
        onPressed: addProduit,
        child: const Icon(Icons.add),
      ),
      body: ListView.builder(
        itemCount: liste.length,
        itemBuilder: (context, index) {
          return ProduitBox(
            nomProduit: liste[index][0],
            selProduit: liste[index][1],
            onChanged: (value) => onChanged(value, index),
            delProduit: () => delProduit(index),
          );
        },
      ),
    );
  }

  void onChanged(bool? value, int index) {
    setState(() {
      liste[index][1] = value ?? false;
    });
  }

  void saveProduit() {
    if (nomController.text.trim().isNotEmpty) {
      setState(() {
        liste.add([nomController.text.trim(), false]);
        nomController.clear();
        Navigator.of(context).pop();
      });
    }
  }

  void addProduit() {
    showDialog(
      context: context,
      builder: (context) {
        return AddProduit(
          nomController: nomController,
          onAdd: saveProduit,
          onCancel: () {
            nomController.clear();
            Navigator.pop(context);
          },
        );
      },
    );
  }

  void delProduit(int index) {
    setState(() {
      liste.removeAt(index);
    });
  }

  @override
  void dispose() {
    nomController.dispose();
    super.dispose();
  }
}
