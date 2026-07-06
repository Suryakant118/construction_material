import 'package:flutter/material.dart';

import '../models/cement_result.dart';
import '../services/cement_calculator.dart';
import '../widgets/cost_card.dart';
import '../widgets/dimension_input.dart';
import '../widgets/result_card.dart';

class CementScreen extends StatefulWidget {
  const CementScreen({super.key});

  @override
  State<CementScreen> createState() => _CementScreenState();
}

class _CementScreenState extends State<CementScreen> {
  //====================================================
  // Controllers
  //====================================================

  final lengthFeetController = TextEditingController();
  final lengthInchController = TextEditingController();

  final widthFeetController = TextEditingController();
  final widthInchController = TextEditingController();

  final thicknessFeetController = TextEditingController();
  final thicknessInchController = TextEditingController();

  final lengthMeterController = TextEditingController();
  final widthMeterController = TextEditingController();
  final thicknessMeterController = TextEditingController();

  final cementRateController = TextEditingController();
  final sandRateController = TextEditingController();
  final aggregateRateController = TextEditingController();
  final labourRateController = TextEditingController();

  //====================================================
  // Variables
  //====================================================

  String unit = "Feet";
  String grade = "M20";

  bool showCost = false;

  CementResult result = CementResult.empty();

  //====================================================
  // Dispose
  //====================================================

  @override
  void dispose() {
    lengthFeetController.dispose();
    lengthInchController.dispose();

    widthFeetController.dispose();
    widthInchController.dispose();

    thicknessFeetController.dispose();
    thicknessInchController.dispose();

    lengthMeterController.dispose();
    widthMeterController.dispose();
    thicknessMeterController.dispose();

    cementRateController.dispose();
    sandRateController.dispose();
    aggregateRateController.dispose();
    labourRateController.dispose();

    super.dispose();
  }

  //====================================================
  // Reset
  //====================================================

  void resetCalculator() {
    lengthFeetController.clear();
    lengthInchController.clear();

    widthFeetController.clear();
    widthInchController.clear();

    thicknessFeetController.clear();
    thicknessInchController.clear();

    lengthMeterController.clear();
    widthMeterController.clear();
    thicknessMeterController.clear();

    cementRateController.clear();
    sandRateController.clear();
    aggregateRateController.clear();
    labourRateController.clear();

    setState(() {
      showCost = false;
      result = CementResult.empty();
    });
  }

  //====================================================
  // Calculate
  //====================================================

  void calculate() {
    double length = 0;
    double width = 0;
    double thickness = 0;

    if (unit == "Feet") {
      length =
          (double.tryParse(lengthFeetController.text) ?? 0) +
              (double.tryParse(lengthInchController.text) ?? 0) / 12;

      width =
          (double.tryParse(widthFeetController.text) ?? 0) +
              (double.tryParse(widthInchController.text) ?? 0) / 12;

      thickness =
          (double.tryParse(thicknessFeetController.text) ?? 0) +
              (double.tryParse(thicknessInchController.text) ?? 0) / 12;
    } else {
      length = double.tryParse(lengthMeterController.text) ?? 0;
      width = double.tryParse(widthMeterController.text) ?? 0;
      thickness = double.tryParse(thicknessMeterController.text) ?? 0;
    }

    result = CementCalculator.calculate(
      length: length,
      width: width,
      thickness: thickness,
      isFeet: unit == "Feet",
      grade: grade,
      cementRate:
          double.tryParse(cementRateController.text) ?? 0,
      sandRate:
          double.tryParse(sandRateController.text) ?? 0,
      aggregateRate:
          double.tryParse(aggregateRateController.text) ?? 0,
      labourCost:
          double.tryParse(labourRateController.text) ?? 0,
    );

    setState(() {});
  }
    @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Cement Calculator"),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [

              //--------------------------------------------------
              // UNIT
              //--------------------------------------------------

              DropdownButtonFormField<String>(
                value: unit,
                decoration: const InputDecoration(
                  labelText: "Select Unit",
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.straighten),
                ),
                items: const [
                  DropdownMenuItem(
                    value: "Feet",
                    child: Text("Feet + Inch"),
                  ),
                  DropdownMenuItem(
                    value: "Meter",
                    child: Text("Meter"),
                  ),
                ],
                onChanged: (value) {
                  setState(() {
                    unit = value!;
                  });
                },
              ),

              const SizedBox(height: 20),

              //--------------------------------------------------
              // LENGTH
              //--------------------------------------------------

              DimensionInput(
                label: "Length",
                isFeet: unit == "Feet",
                feetController: lengthFeetController,
                inchController: lengthInchController,
                meterController: lengthMeterController,
              ),

              //--------------------------------------------------
              // WIDTH
              //--------------------------------------------------

              DimensionInput(
                label: "Width",
                isFeet: unit == "Feet",
                feetController: widthFeetController,
                inchController: widthInchController,
                meterController: widthMeterController,
              ),

              //--------------------------------------------------
              // THICKNESS
              //--------------------------------------------------

              DimensionInput(
                label: "Thickness",
                isFeet: unit == "Feet",
                feetController: thicknessFeetController,
                inchController: thicknessInchController,
                meterController: thicknessMeterController,
              ),

              const SizedBox(height: 10),

              //--------------------------------------------------
              // GRADE
              //--------------------------------------------------

              DropdownButtonFormField<String>(
                value: grade,
                decoration: const InputDecoration(
                  labelText: "Concrete Grade",
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.foundation),
                ),
                items: const [

                  DropdownMenuItem(
                    value: "M10",
                    child: Text("M10 (1:3:6)"),
                  ),

                  DropdownMenuItem(
                    value: "M15",
                    child: Text("M15 (1:2:4)"),
                  ),

                  DropdownMenuItem(
                    value: "M20",
                    child: Text("M20 (1:1.5:3)"),
                  ),

                  DropdownMenuItem(
                    value: "M25",
                    child: Text("M25 (1:1:2)"),
                  ),
                ],
                onChanged: (value) {
                  setState(() {
                    grade = value!;
                  });
                },
              ),

              const SizedBox(height: 20),

              //--------------------------------------------------
              // COST SWITCH
              //--------------------------------------------------

              SwitchListTile(
                value: showCost,
                title: const Text("Estimate Cost"),
                subtitle: const Text(
                  "Enable material cost estimation",
                ),
                secondary: const Icon(
                  Icons.currency_rupee,
                ),
                onChanged: (value) {
                  setState(() {
                    showCost = value;
                  });
                },
              ),

              const SizedBox(height: 15),

              if (showCost) ...[
                                TextField(
                  controller: cementRateController,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  decoration: const InputDecoration(
                    labelText: "Cement Rate (₹/Bag)",
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.inventory),
                  ),
                ),

                const SizedBox(height: 15),

                TextField(
                  controller: sandRateController,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  decoration: InputDecoration(
                    labelText: unit == "Feet"
                        ? "Sand Rate (₹/ft³)"
                        : "Sand Rate (₹/m³)",
                    border: const OutlineInputBorder(),
                    prefixIcon: const Icon(Icons.landscape),
                  ),
                ),

                const SizedBox(height: 15),

                TextField(
                  controller: aggregateRateController,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  decoration: InputDecoration(
                    labelText: unit == "Feet"
                        ? "Aggregate Rate (₹/ft³)"
                        : "Aggregate Rate (₹/m³)",
                    border: const OutlineInputBorder(),
                    prefixIcon: const Icon(Icons.grain),
                  ),
                ),

                const SizedBox(height: 15),

                TextField(
                  controller: labourRateController,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  decoration: const InputDecoration(
                    labelText: "Labour Cost (₹)",
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.engineering),
                  ),
                ),

                const SizedBox(height: 20),
              ],

              //--------------------------------------------------
              // BUTTONS
              //--------------------------------------------------

              Row(
                children: [
                  Expanded(
                    child: FilledButton.icon(
                      onPressed: calculate,
                      icon: const Icon(Icons.calculate),
                      label: const Text("CALCULATE"),
                    ),
                  ),

                  const SizedBox(width: 12),

                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: resetCalculator,
                      icon: const Icon(Icons.refresh),
                      label: const Text("RESET"),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 25),
                            //--------------------------------------------------
              // RESULT
              //--------------------------------------------------

              if (result.hasResult) ...[
                ResultCard(
  result: result,
  isFeet: unit == "Feet",
),

                const SizedBox(height: 20),

                if (showCost)
                  CostCard(result: result),
              ],

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}