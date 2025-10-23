import 'package:flutter/material.dart';

class AddProduit extends StatelessWidget {
  final TextEditingController nomController ;
  final void Function()? onAdd;
  final void Function()? onCancel;
   AddProduit({super.key,
   required this.nomController,
   this.onAdd,
   this.onCancel});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Ajouter un produit'),
      content: SizedBox(
        height: 120,
        child: Column(
          children: [
            TextField(
              controller: nomController,
            ),
            Row(children: [
              MaterialButton(
              onPressed: onAdd,
              child: const Text('Add'),
              ),
              MaterialButton(
              onPressed: onCancel,
              child: const Text('Cancel'), 
              ), 
            ]),
          ],
        ),
      ),
    );
  }
}