import 'package:flutter/material.dart';

import '../models/brick_result.dart';
import '../services/brick_calculator.dart';

import '../widgets/dimension_input.dart';
import '../widgets/brick_result_card.dart';
import '../widgets/brick_cost_card.dart';

class BrickScreen extends StatefulWidget {
  const BrickScreen({super.key});

  @override
  State<BrickScreen> createState() => _BrickScreenState();
}

class _BrickScreenState extends State<BrickScreen> {

  //-----------------------------
  // Dimension Controllers
  //-----------------------------

  final TextEditingController lengthFeetController =
      TextEditingController();

  final TextEditingController lengthInchController =
      TextEditingController();

  final TextEditingController heightFeetController =
      TextEditingController();

  final TextEditingController heightInchController =
      TextEditingController();

  final TextEditingController lengthMeterController =
      TextEditingController();

  final TextEditingController heightMeterController =
      TextEditingController();

  //-----------------------------
  // Thickness
  //-----------------------------

  final TextEditingController thicknessController =
      TextEditingController();

  //-----------------------------
  // Brick Size
  //-----------------------------

  final TextEditingController brickLengthController =
      TextEditingController();

  final TextEditingController brickWidthController =
      TextEditingController();

  final TextEditingController brickHeightController =
      TextEditingController();

  //-----------------------------
  // Custom Mortar
  //-----------------------------

  final TextEditingController customSandController =
      TextEditingController();

  //-----------------------------
  // Cost Controllers
  //-----------------------------

  final TextEditingController brickRateController =
      TextEditingController();

  final TextEditingController cementRateController =
      TextEditingController();

  final TextEditingController sandRateController =
      TextEditingController();

  final TextEditingController labourController =
      TextEditingController();

  //-----------------------------
  // Dropdown Values
  //-----------------------------

  String unit = "Feet";

  String wallThickness = '4"';

  String brickType = "Modular";

  String mortarRatio = "1:6";

  //-----------------------------
  // Result
  //-----------------------------

  bool estimateCost = false;

  BrickResult? result;

  //-----------------------------
  // Dispose
  //-----------------------------

  @override
  void dispose() {

    lengthFeetController.dispose();
    lengthInchController.dispose();

    heightFeetController.dispose();
    heightInchController.dispose();

    lengthMeterController.dispose();
    heightMeterController.dispose();

    thicknessController.dispose();

    brickLengthController.dispose();
    brickWidthController.dispose();
    brickHeightController.dispose();

    customSandController.dispose();

    brickRateController.dispose();
    cementRateController.dispose();
    sandRateController.dispose();
    labourController.dispose();

    super.dispose();
  }
  
    //-----------------------------
  // Calculate
  //-----------------------------
void _showError(String message) {
  ScaffoldMessenger.of(context).hideCurrentSnackBar();

  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(message),
      backgroundColor: Colors.red,
      behavior: SnackBarBehavior.floating,
      duration: const Duration(seconds: 2),
    ),
  );
}
  void calculate() {

    double length = 0;
    double height = 0;

    if (unit == "Feet") {

      double lf =
          double.tryParse(lengthFeetController.text) ?? 0;

      double li =
          double.tryParse(lengthInchController.text) ?? 0;

      double hf =
          double.tryParse(heightFeetController.text) ?? 0;

      double hi =
          double.tryParse(heightInchController.text) ?? 0;

      length = lf + (li / 12);

      height = hf + (hi / 12);

    } else {

      length =
          double.tryParse(lengthMeterController.text) ?? 0;

      height =
          double.tryParse(heightMeterController.text) ?? 0;
    }
    //-------------------------
    //Validation
    //-------------------------
    if (length <= 0) {
    _showError("Please enter valid wall length.");
    return;
  }

  if (height <= 0) {
    _showError("Please enter valid wall height.");
    return;
  }

    //-------------------------
    // Wall Thickness
    //-------------------------

    double thickness = 115;

    if (unit == "Feet") {

      switch (wallThickness) {

        case '4"':
          thickness = 115;
          break;

        case '8"':
          thickness = 230;
          break;

        case '12"':
          thickness = 345;
          break;

        case 'Custom':
          thickness =
              double.tryParse(
                    thicknessController.text,
                  ) ??
                  115;
          break;
      }

    } else {

      switch (wallThickness) {

        case "100 mm":
          thickness = 100;
          break;

        case "200 mm":
          thickness = 200;
          break;

        case "300 mm":
          thickness = 300;
          break;

        case "Custom":
          thickness =
              double.tryParse(
                    thicknessController.text,
                  ) ??
                  100;
          break;
      }
    }

    //-------------------------
    // Brick Size
    //-------------------------

    double brickLength = 190;
    double brickWidth = 90;
    double brickHeight = 90;

    if (brickType == "Non Modular") {

      brickLength = 230;
      brickWidth = 110;
      brickHeight = 70;

    } else if (brickType == "Custom") {

      brickLength =
          double.tryParse(
                brickLengthController.text,
              ) ??
              190;

      brickWidth =
          double.tryParse(
                brickWidthController.text,
              ) ??
              90;

      brickHeight =
          double.tryParse(
                brickHeightController.text,
              ) ??
              90;
    }

    //-------------------------
    // Mortar Ratio
    //-------------------------

    String ratio = mortarRatio;

    if (ratio == "Custom") {

      int sand =
          int.tryParse(
                customSandController.text,
              ) ??
              6;

      ratio = "1:$sand";
    }

    //-------------------------
    // Cost
    //-------------------------

    double brickRate =
        double.tryParse(brickRateController.text) ?? 0;

    double cementRate =
        double.tryParse(cementRateController.text) ?? 0;

    double sandRate =
        double.tryParse(sandRateController.text) ?? 0;

    double labour =
        double.tryParse(labourController.text) ?? 0;

    //-------------------------
    // Calculate
    //-------------------------

    setState(() {

      result = BrickCalculator.calculate(

        length: length,

        height: height,

        thicknessMm: thickness,

        isFeet: unit == "Feet",

        brickType: brickType,

        mortarRatio: ratio,

        customBrickLength: brickLength,

        customBrickWidth: brickWidth,

        customBrickHeight: brickHeight,

        brickRate: estimateCost ? brickRate : 0,

        cementRate: estimateCost ? cementRate : 0,

        sandRate: estimateCost ? sandRate : 0,

        labourCost: estimateCost ? labour : 0,
      );

    });
  }

  //-----------------------------
  // Reset
  //-----------------------------

  void reset() {

    lengthFeetController.clear();
    lengthInchController.clear();

    heightFeetController.clear();
    heightInchController.clear();

    lengthMeterController.clear();
    heightMeterController.clear();

    thicknessController.clear();

    brickLengthController.clear();
    brickWidthController.clear();
    brickHeightController.clear();

    customSandController.clear();

    brickRateController.clear();
    cementRateController.clear();
    sandRateController.clear();
    labourController.clear();

    setState(() {

      unit = "Feet";

      wallThickness = '4"';

      brickType = "Modular";

      mortarRatio = "1:6";

      estimateCost = false;

      result = null;

    });
  }
    //-----------------------------
  // UI
  //-----------------------------

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Brick Calculator"),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [

            //----------------------------------
            // Unit
            //----------------------------------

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

                  if (unit == "Feet") {
                    wallThickness = '4"';
                  } else {
                    wallThickness = "100 mm";
                  }

                });

              },
            ),

            const SizedBox(height: 20),

            //----------------------------------
            // Length
            //----------------------------------

            DimensionInput(
              label: "Length",
              isFeet: unit == "Feet",
              feetController: lengthFeetController,
              inchController: lengthInchController,
              meterController: lengthMeterController,
            ),

            const SizedBox(height: 15),

            //----------------------------------
            // Height
            //----------------------------------

            DimensionInput(
              label: "Height",
              isFeet: unit == "Feet",
              feetController: heightFeetController,
              inchController: heightInchController,
              meterController: heightMeterController,
            ),

            const SizedBox(height: 20),

            //----------------------------------
            // Wall Thickness
            //----------------------------------

            DropdownButtonFormField<String>(
              value: wallThickness,

              decoration: const InputDecoration(
                labelText: "Wall Thickness",
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.view_sidebar),
              ),

              items: unit == "Feet"
                  ? const [

                      DropdownMenuItem(
                        value: '4"',
                        child: Text('4"'),
                      ),

                      DropdownMenuItem(
                        value: '8"',
                        child: Text('8"'),
                      ),

                      DropdownMenuItem(
                        value: '12"',
                        child: Text('12"'),
                      ),

                      DropdownMenuItem(
                        value: "Custom",
                        child: Text("Custom"),
                      ),

                    ]
                  : const [

                      DropdownMenuItem(
                        value: "100 mm",
                        child: Text("100 mm"),
                      ),

                      DropdownMenuItem(
                        value: "200 mm",
                        child: Text("200 mm"),
                      ),

                      DropdownMenuItem(
                        value: "300 mm",
                        child: Text("300 mm"),
                      ),

                      DropdownMenuItem(
                        value: "Custom",
                        child: Text("Custom"),
                      ),

                    ],

              onChanged: (value) {

                setState(() {

                  wallThickness = value!;

                });

              },
              
            ),

            if (wallThickness == "Custom") ...[

              const SizedBox(height: 15),

              TextField(
                controller: thicknessController,
                keyboardType:
                    const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: const InputDecoration(
                  labelText: "Thickness (mm)",
                  border: OutlineInputBorder(),
                ),
              ),

            ],

            const SizedBox(height: 20),
            
                        //----------------------------------
            // Brick Size
            //----------------------------------

            DropdownButtonFormField<String>(
              value: brickType,
              decoration: const InputDecoration(
                labelText: "Brick Size",
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.grid_on),
              ),
              items: const [
                DropdownMenuItem(
                  value: "Modular",
                  child: Text("Modular (200×100×100mm)"),
                ),
                DropdownMenuItem(
                  value: "Non Modular",
                  child: Text("Non Modular (230×110×80mm)"),
                ),
                DropdownMenuItem(
                  value: "Custom",
                  child: Text("Custom"),
                ),
              ],
              onChanged: (value) {
                setState(() {
                  brickType = value!;
                });
              },
            ),

            if (brickType == "Custom") ...[

              const SizedBox(height: 15),

              TextField(
                controller: brickLengthController,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: const InputDecoration(
                  labelText: "Brick Length (mm)",
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 12),

              TextField(
                controller: brickWidthController,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: const InputDecoration(
                  labelText: "Brick Width (mm)",
                  border: OutlineInputBorder(),
                
                ),
              ),

              const SizedBox(height: 12),

              TextField(
                controller: brickHeightController,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: const InputDecoration(
                  labelText: "Brick Height (mm)",
                  border: OutlineInputBorder(),
                ),
              ),

            ],

            const SizedBox(height: 20),

            //----------------------------------
            // Mortar Ratio
            //----------------------------------

            DropdownButtonFormField<String>(
              value: mortarRatio,
              decoration: const InputDecoration(
                labelText: "Mortar Ratio",
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.category),
              ),
              items: const [

                DropdownMenuItem(
                  value: "1:4",
                  child: Text("1 : 4"),
                ),

                DropdownMenuItem(
                  value: "1:5",
                  child: Text("1 : 5"),
                ),

                DropdownMenuItem(
                  value: "1:6",
                  child: Text("1 : 6"),
                ),

                DropdownMenuItem(
                  value: "Custom",
                  child: Text("Custom"),
                ),

              ],
              onChanged: (value) {
                setState(() {
                  mortarRatio = value!;
                });
              },
            ),

            if (mortarRatio == "Custom") ...[

              const SizedBox(height: 15),

              TextField(
                controller: customSandController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: "Sand Part",
                  hintText: "Example : 7",
                  border: OutlineInputBorder(),
                ),
              ),

            ],

            const SizedBox(height: 20),

            //----------------------------------
            // Cost Estimation
            //----------------------------------

            SwitchListTile(
              title: const Text("Estimate Cost"),
              value: estimateCost,
              contentPadding: EdgeInsets.zero,
              onChanged: (value) {
                setState(() {
                  estimateCost = value;
                });
              },
            ),

            if (estimateCost) ...[

              const SizedBox(height: 10),

              TextField(
                controller: brickRateController,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: const InputDecoration(
                  labelText: "Brick Rate (₹ / Brick)",
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 12),

              TextField(
                controller: cementRateController,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: const InputDecoration(
                  labelText: "Cement Rate (₹ / Bag)",
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 12),

              TextField(
                controller: sandRateController,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: InputDecoration(
                  labelText: unit == "Feet"
                      ? "Sand Rate (₹ / ft³)"
                      : "Sand Rate (₹ / m³)",
                  border: const OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 12),

              TextField(
                controller: labourController,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: const InputDecoration(
                  labelText: "Labour Cost (₹)",
                  border: OutlineInputBorder(),
                ),
              ),

            ],

            const SizedBox(height: 25),
                        //----------------------------------
            // Buttons
            //----------------------------------

            Row(
              children: [

                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: calculate,
                    icon: const Icon(Icons.calculate),
                    label: const Text("CALCULATE"),
                    style: ElevatedButton.styleFrom(
                      minimumSize: const Size.fromHeight(52),
                    ),
                  ),
                ),

                const SizedBox(width: 15),

                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: reset,
                    icon: const Icon(Icons.refresh),
                    label: const Text("RESET"),
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size.fromHeight(52),
                    ),
                  ),
                ),

              ],
            ),

            const SizedBox(height: 25),

            //----------------------------------
            // Result
            //----------------------------------

            if (result != null)
              BrickResultCard(
                result: result!,
                isFeet: unit == "Feet",
              ),

            //----------------------------------
            // Cost Result
            //----------------------------------

            if (estimateCost && result != null)
              BrickCostCard(
                result: result!,
              ),

            const SizedBox(height: 20),

          ],
        ),
      ),
    );
  }
}