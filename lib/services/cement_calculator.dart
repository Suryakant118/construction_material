import '../models/cement_result.dart';

class CementCalculator {
  static const double _dryVolumeFactor = 1.54;
  static const double _bagVolume = 0.035; // m³
  static const double _bagWeight = 50.0; // kg
  static const double _cft = 35.3147;

  static CementResult calculate({
    required double length,
    required double width,
    required double thickness,
    required bool isFeet,

    required String grade,

    double cementRate = 0,
    double sandRate = 0,
    double aggregateRate = 0,
    double labourCost = 0,
  }) {
    //---------------------------------------------------
    // Concrete Volume
    //---------------------------------------------------

    double concreteVolume;

    if (isFeet) {
      concreteVolume =
          (length * width * thickness) / _cft;
    } else {
      concreteVolume =
          length * width * thickness;
    }

    //---------------------------------------------------
    // Dry Volume
    //---------------------------------------------------

    double dryVolume =
        concreteVolume * _dryVolumeFactor;

    //---------------------------------------------------
    // Mix Ratio
    //---------------------------------------------------

    double cementRatio = 1;
    double sandRatio = 1.5;
    double aggregateRatio = 3;

    switch (grade) {
      case "M10":
        sandRatio = 3;
        aggregateRatio = 6;
        break;

      case "M15":
        sandRatio = 2;
        aggregateRatio = 4;
        break;

      case "M20":
        sandRatio = 1.5;
        aggregateRatio = 3;
        break;

      case "M25":
        sandRatio = 1;
        aggregateRatio = 2;
        break;
    }

    double totalRatio =
        cementRatio +
        sandRatio +
        aggregateRatio;

    //---------------------------------------------------
    // Cement
    //---------------------------------------------------

    double cementVolume =
        dryVolume * cementRatio / totalRatio;

    double cementBags =
        cementVolume / _bagVolume;

    double cementKg =
        cementBags * _bagWeight;

    //---------------------------------------------------
    // Sand
    //---------------------------------------------------

    double sandVolume =
        dryVolume * sandRatio / totalRatio;

    double sandCft =
        sandVolume * _cft;

    //---------------------------------------------------
    // Aggregate
    //---------------------------------------------------

    double aggregateVolume =
        dryVolume * aggregateRatio / totalRatio;

    double aggregateCft =
        aggregateVolume * _cft;

    //---------------------------------------------------
    // Concrete
    //---------------------------------------------------

    double concreteCft =
        concreteVolume * _cft;

    //---------------------------------------------------
    // Cost
    //---------------------------------------------------

    double cementCost =
        cementBags * cementRate;

    double sandCost =
        isFeet
            ? sandCft * sandRate
            : sandVolume * sandRate;

    double aggregateCost =
        isFeet
            ? aggregateCft * aggregateRate
            : aggregateVolume * aggregateRate;

    double totalCost =
        cementCost +
        sandCost +
        aggregateCost +
        labourCost;

    //---------------------------------------------------
    // Result
    //---------------------------------------------------

    return CementResult(
      concreteVolume: concreteVolume,
      dryVolume: dryVolume,

      cementVolume: cementVolume,
      cementBags: cementBags,
      cementKg: cementKg,

      sandVolume: sandVolume,
      sandCft: sandCft,

      aggregateVolume: aggregateVolume,
      aggregateCft: aggregateCft,

      concreteCft: concreteCft,

      cementCost: cementCost,
      sandCost: sandCost,
      aggregateCost: aggregateCost,
      labourCost: labourCost,
      totalCost: totalCost,
    );
  }
}