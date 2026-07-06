class CementResult {
  //=========================
  // Volume
  //=========================

  final double concreteVolume;
  final double dryVolume;

  //=========================
  // Cement
  //=========================

  final double cementVolume;
  final double cementBags;
  final double cementKg;

  //=========================
  // Sand
  //=========================

  final double sandVolume;
  final double sandCft;

  //=========================
  // Aggregate
  //=========================

  final double aggregateVolume;
  final double aggregateCft;

  //=========================
  // Concrete
  //=========================

  final double concreteCft;

  //=========================
  // Cost
  //=========================

  final double cementCost;
  final double sandCost;
  final double aggregateCost;
  final double labourCost;
  final double totalCost;

  const CementResult({
    required this.concreteVolume,
    required this.dryVolume,

    required this.cementVolume,
    required this.cementBags,
    required this.cementKg,

    required this.sandVolume,
    required this.sandCft,

    required this.aggregateVolume,
    required this.aggregateCft,

    required this.concreteCft,

    this.cementCost = 0,
    this.sandCost = 0,
    this.aggregateCost = 0,
    this.labourCost = 0,
    this.totalCost = 0,
  });

  bool get hasResult => concreteVolume > 0;

  CementResult copyWith({
    double? concreteVolume,
    double? dryVolume,

    double? cementVolume,
    double? cementBags,
    double? cementKg,

    double? sandVolume,
    double? sandCft,

    double? aggregateVolume,
    double? aggregateCft,

    double? concreteCft,

    double? cementCost,
    double? sandCost,
    double? aggregateCost,
    double? labourCost,
    double? totalCost,
  }) {
    return CementResult(
      concreteVolume: concreteVolume ?? this.concreteVolume,
      dryVolume: dryVolume ?? this.dryVolume,

      cementVolume: cementVolume ?? this.cementVolume,
      cementBags: cementBags ?? this.cementBags,
      cementKg: cementKg ?? this.cementKg,

      sandVolume: sandVolume ?? this.sandVolume,
      sandCft: sandCft ?? this.sandCft,

      aggregateVolume: aggregateVolume ?? this.aggregateVolume,
      aggregateCft: aggregateCft ?? this.aggregateCft,

      concreteCft: concreteCft ?? this.concreteCft,

      cementCost: cementCost ?? this.cementCost,
      sandCost: sandCost ?? this.sandCost,
      aggregateCost: aggregateCost ?? this.aggregateCost,
      labourCost: labourCost ?? this.labourCost,
      totalCost: totalCost ?? this.totalCost,
    );
  }

  factory CementResult.empty() {
    return const CementResult(
      concreteVolume: 0,
      dryVolume: 0,

      cementVolume: 0,
      cementBags: 0,
      cementKg: 0,

      sandVolume: 0,
      sandCft: 0,

      aggregateVolume: 0,
      aggregateCft: 0,

      concreteCft: 0,

      cementCost: 0,
      sandCost: 0,
      aggregateCost: 0,
      labourCost: 0,
      totalCost: 0,
    );
  }
}