import 'package:flutter/material.dart';
import '../models/brick_result.dart';

class BrickResultCard extends StatelessWidget {
  final BrickResult result;
  final bool isFeet;

  const BrickResultCard({
    super.key,
    required this.result,
    required this.isFeet,
  });

  Widget _row({
    required IconData icon,
    required String title,
    required String value,
    required Color color,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          CircleAvatar(
            radius: 18,
            backgroundColor: color.withOpacity(.12),
            child: Icon(
              icon,
              color: color,
              size: 20,
            ),
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),

          Text(
            value,
            style: const TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    if (!result.hasResult) {
      return const SizedBox();
    }

    return Card(
      margin: const EdgeInsets.only(top: 20),
      elevation: 6,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),

      child: Padding(
        padding: const EdgeInsets.all(18),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            const Center(
              child: Text(
                "Calculation Result",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 20),

            _row(
              icon: Icons.crop_square,
              title: "Wall Area",
              value:
                  "${result.wallArea.toStringAsFixed(2)} ${isFeet ? "ft²" : "m²"}",
              color: Colors.blue,
            ),

            const Divider(),

            _row(
              icon: Icons.view_in_ar,
              title: "Wall Volume",
              value:
                  "${result.wallVolume.toStringAsFixed(2)} ${isFeet ? "ft³" : "m³"}",
              color: Colors.deepPurple,
            ),

            const Divider(),

            _row(
              icon: Icons.grid_view,
              title: "Total Bricks",
              value: "${result.totalBricks} Nos",
              color: Colors.deepOrange,
            ),

            const Divider(),

            _row(
              icon: Icons.layers,
              title: "Mortar Volume",
              value:
                  "${result.mortarVolume.toStringAsFixed(2)} ${isFeet ? "ft³" : "m³"}",
              color: Colors.brown,
            ),

            const Divider(),

            _row(
              icon: Icons.inventory,
              title: "Cement",
              value:
                  "${result.cementBags.toStringAsFixed(2)} Bags",
              color: Colors.green,
            ),

            const SizedBox(height: 6),

            Align(
              alignment: Alignment.centerRight,
              child: Text(
                "${result.cementKg.toStringAsFixed(1)} kg",
                style: TextStyle(
                  color: Colors.grey.shade700,
                  fontSize: 15,
                ),
              ),
            ),

            const Divider(),

            _row(
              icon: Icons.landscape,
              title: "Sand Volume",
              value:
                  "${(isFeet ? result.sandCft : result.sandVolume).toStringAsFixed(2)} ${isFeet ? "ft³" : "m³"}",
              color: Colors.orange,
            ),

          ],
        ),
      ),
    );
  }
}