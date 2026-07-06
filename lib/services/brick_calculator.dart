import '../models/brick_result.dart';

class BrickCalculator {
  static BrickResult calculate({
    required double length,
    required double height,
    required double thicknessMm,

    required bool isFeet,

    required String brickType,
    required String mortarRatio,

    // Custom Brick Size (mm)
    double customBrickLength = 190,
    double customBrickWidth = 90,
    double customBrickHeight = 90,

    // Cost
    double brickRate = 0,
    double cementRate = 0,
    double sandRate = 0,
    double labourCost = 0,
  }) {

    //----------------------------------
    // Unit Conversion
    //----------------------------------

    if (isFeet) {
      length *= 0.3048;
      height *= 0.3048;
    }

    double thickness = thicknessMm / 1000;

    //----------------------------------
    // Wall Volume
    //----------------------------------

    double wallVolume =
        length * height * thickness;

    //----------------------------------
    // Brick Size
    //----------------------------------

    double brickLength;
    double brickWidth;
    double brickHeight;

    switch (brickType) {

      case "Modular":
        brickLength = 0.19;
        brickWidth = 0.09;
        brickHeight = 0.09;
        break;

      case "Non Modular":
        brickLength = 0.23;
        brickWidth = 0.11;
        brickHeight = 0.07;
        break;

      case "Custom":
        brickLength = customBrickLength / 1000;
        brickWidth = customBrickWidth / 1000;
        brickHeight = customBrickHeight / 1000;
        break;

      default:
        brickLength = 0.19;
        brickWidth = 0.09;
        brickHeight = 0.09;
    }

    //----------------------------------
    // Actual Brick Volume
    //----------------------------------

    double actualBrickVolume =
        brickLength *
        brickWidth *
        brickHeight;

    //----------------------------------
    // Brick Volume with Mortar
    //----------------------------------

    double brickVolume =
        (brickLength + 0.01) *
        (brickWidth + 0.01) *
        (brickHeight + 0.01);

    //----------------------------------
    // Total Bricks
    //----------------------------------

    double brickQty = wallVolume / brickVolume;

int totalBricks = brickQty.round();

    //----------------------------------
    // Mortar Volume
    //----------------------------------

    double mortarVolume =
        wallVolume -
        (actualBrickVolume * totalBricks);

    if (mortarVolume < 0) {
      mortarVolume = 0;
    }

    //----------------------------------
    // Dry Mortar
    //----------------------------------

    double dryMortar =
        mortarVolume * 1.33;

    //----------------------------------
    // Mortar Ratio
    //----------------------------------

    int cementPart = 1;
    int sandPart = 6;

    switch (mortarRatio) {

      case "1:4":
        cementPart = 1;
        sandPart = 4;
        break;

      case "1:5":
        cementPart = 1;
        sandPart = 5;
        break;

      case "1:6":
        cementPart = 1;
        sandPart = 6;
        break;
    }

    double totalRatio =
    (cementPart + sandPart).toDouble();

    //----------------------------------
    // Cement
    //----------------------------------

    double cementVolume =
        dryMortar *
        cementPart /
        totalRatio;

    double cementBags =
        cementVolume / 0.035;

    double cementKg =
        cementBags * 50;

    //----------------------------------
    // Sand
    //----------------------------------

    double sandVolume =
        dryMortar *
        sandPart /
        totalRatio;

    double sandCft =
        sandVolume * 35.3147;

    //----------------------------------
    // Cost
    //----------------------------------

    double brickCost =
        totalBricks * brickRate;

    double cementCost =
        cementBags * cementRate;

    double sandCost =
        isFeet
            ? sandCft * sandRate
            : sandVolume * sandRate;

    double totalCost =
        brickCost +
        cementCost +
        sandCost +
        labourCost;

    //----------------------------------
    // Return
    //----------------------------------

double wallArea = length * height;

return BrickResult(
  wallVolume: wallVolume,
  wallArea: wallArea,

  totalBricks: totalBricks,
  brickVolume: brickVolume,

  mortarVolume: mortarVolume,

  cementBags: cementBags,
  cementKg: cementKg,

  sandVolume: sandVolume,
  sandCft: sandCft,

  brickCost: brickCost,
  cementCost: cementCost,
  sandCost: sandCost,
  labourCost: labourCost,
  totalCost: totalCost,
);
  }
}