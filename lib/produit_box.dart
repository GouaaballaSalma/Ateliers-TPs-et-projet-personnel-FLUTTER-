import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';

class ProduitBox extends StatelessWidget {
  final String nomProduit;
  final bool selProduit;
  final ValueChanged<bool?>? onChanged;
  final VoidCallback? delProduit;

  const ProduitBox({
    super.key,
    required this.nomProduit,
    this.selProduit = false,
    this.onChanged,
    this.delProduit,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      child: Slidable(
        endActionPane: ActionPane(
          motion: const StretchMotion(),
          children: [
            SlidableAction(
              onPressed: (_) => delProduit?.call(),
              icon: Icons.delete,
              backgroundColor: Colors.red,
            ),
          ],
        ),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.yellow,
            borderRadius: BorderRadius.circular(20),
          ),
          height: 80,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [
              Checkbox(value: selProduit, onChanged: onChanged),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  nomProduit,
                  style: const TextStyle(fontSize: 18),
                ),
              ),
              // 🔹 Bouton delete visible toujours
              IconButton(
                onPressed: delProduit,
                icon: const Icon(Icons.delete, color: Colors.red),
                tooltip: 'Supprimer ce produit',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
