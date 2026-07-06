import 'package:flutter/material.dart';
import '../models/cement_result.dart';

class CostCard extends StatelessWidget {
  final CementResult result;

  const CostCard({
    super.key,
    required this.result,
  });

  Widget _costRow({
    required String title,
    required double amount,
    required IconData icon,
    required Color color,
    bool bold = false,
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
              size: 20,
              color: color,
            ),
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Text(
              title,
              style: TextStyle(
                fontSize: bold ? 18 : 16,
                fontWeight:
                    bold ? FontWeight.bold : FontWeight.w500,
              ),
            ),
          ),

          Text(
            "₹ ${amount.toStringAsFixed(0)}",
            style: TextStyle(
              fontSize: bold ? 20 : 16,
              color: bold ? Colors.green : Colors.black87,
              fontWeight:
                  bold ? FontWeight.bold : FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    if (result.totalCost <= 0) {
      return const SizedBox();
    }

    return Card(
      margin: const EdgeInsets.only(top: 20),
      elevation: 6,
      shadowColor: Colors.green.withOpacity(.25),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),

      child: Padding(
        padding: const EdgeInsets.all(18),

        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,

          children: [

            const Center(
              child: Text(
                "Cost Estimation",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 20),

            _costRow(
              title: "Cement",
              amount: result.cementCost,
              icon: Icons.inventory,
              color: Colors.brown,
            ),

            const Divider(),

            _costRow(
              title: "Sand",
              amount: result.sandCost,
              icon: Icons.landscape,
              color: Colors.orange,
            ),

            const Divider(),

            _costRow(
              title: "Aggregate",
              amount: result.aggregateCost,
              icon: Icons.grain,
              color: Colors.grey,
            ),

            const Divider(),

            _costRow(
              title: "Labour",
              amount: result.labourCost,
              icon: Icons.engineering,
              color: Colors.blue,
            ),

            const Divider(
              height: 28,
              thickness: 1.2,
            ),

            _costRow(
              title: "TOTAL COST",
              amount: result.totalCost,
              icon: Icons.currency_rupee,
              color: Colors.green,
              bold: true,
            ),
          ],
        ),
      ),
    );
  }
}