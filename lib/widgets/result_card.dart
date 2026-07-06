import 'package:flutter/material.dart';
import '../models/cement_result.dart';

class ResultCard extends StatelessWidget {
  final CementResult result;
   final bool isFeet;

  const ResultCard({
    super.key,
    required this.result,
    required this.isFeet,
  });

  Widget buildRow(
    String title,
    String value,
    IconData icon,
    Color color,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [

          CircleAvatar(
            radius: 20,
            backgroundColor: color.withOpacity(.12),
            child: Icon(
              icon,
              color: color,
            ),
          ),

          const SizedBox(width: 15),

          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 16,
              ),
            ),
          ),

          Text(
            value,
            style: const TextStyle(
              fontSize: 16,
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

      elevation: 6,

      shadowColor: Colors.black26,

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

            buildRow(
   "Concrete Volume",

   isFeet
       ? "${result.concreteCft.toStringAsFixed(2)} ft³"
       : "${result.concreteVolume.toStringAsFixed(3)} m³",
              Icons.foundation,
              Colors.blue,
            ),

            const Divider(),

          
            buildRow(
              "Cement Bags",
              "${result.cementBags.toStringAsFixed(2)} Bags",
              Icons.inventory,
              Colors.brown,
            ),

            const Divider(),

            buildRow(
              "Cement Weight",
              "${result.cementKg.toStringAsFixed(0)} Kg",
              Icons.scale,
              Colors.red,
            ),

            const Divider(),

            buildRow(
   "Sand",

   isFeet
       ? "${result.sandCft.toStringAsFixed(2)} ft³"
       : "${result.sandVolume.toStringAsFixed(3)} m³",

   Icons.landscape,

   Colors.orange,
),

            const Divider(),

            buildRow(
   "Aggregate",

   isFeet
       ? "${result.aggregateCft.toStringAsFixed(2)} ft³"
       : "${result.aggregateVolume.toStringAsFixed(3)} m³",

   Icons.grain,

   Colors.grey,
),

          ],
        ),
      ),
    );
  }
}