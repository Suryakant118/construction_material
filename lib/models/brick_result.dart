class BrickResult {
  //=========================
  // Wall Details
  //=========================

  final double wallVolume;
  final double wallArea;

  //=========================
  // Brick Details
  //=========================

  final int totalBricks;
  final double brickVolume;

  //=========================
  // Mortar
  //=========================

  final double mortarVolume;

  //=========================
  // Cement & Sand
  //=========================

  final double cementBags;
  final double cementKg;

  final double sandVolume;
  final double sandCft;

  //=========================
  // Cost
  //=========================

  final double brickCost;
  final double cementCost;
  final double sandCost;
  final double labourCost;
  final double totalCost;

  const BrickResult({
    required this.wallVolume,
    required this.wallArea,

    required this.totalBricks,
    required this.brickVolume,

    required this.mortarVolume,

    required this.cementBags,
    required this.cementKg,

    required this.sandVolume,
    required this.sandCft,

    this.brickCost = 0,
    this.cementCost = 0,
    this.sandCost = 0,
    this.labourCost = 0,
    this.totalCost = 0,
  });

  bool get hasResult => totalBricks > 0;

  BrickResult copyWith({
    double? wallVolume,
    double? wallArea,

    int? totalBricks,
    double? brickVolume,

    double? mortarVolume,

    double? cementBags,
    double? cementKg,

    double? sandVolume,
    double? sandCft,

    double? brickCost,
    double? cementCost,
    double? sandCost,
    double? labourCost,
    double? totalCost,
  }) {
    return BrickResult(
      wallVolume: wallVolume ?? this.wallVolume,
      wallArea: wallArea ?? this.wallArea,

      totalBricks: totalBricks ?? this.totalBricks,
      brickVolume: brickVolume ?? this.brickVolume,

      mortarVolume: mortarVolume ?? this.mortarVolume,

      cementBags: cementBags ?? this.cementBags,
      cementKg: cementKg ?? this.cementKg,

      sandVolume: sandVolume ?? this.sandVolume,
      sandCft: sandCft ?? this.sandCft,

      brickCost: brickCost ?? this.brickCost,
      cementCost: cementCost ?? this.cementCost,
      sandCost: sandCost ?? this.sandCost,
      labourCost: labourCost ?? this.labourCost,
      totalCost: totalCost ?? this.totalCost,
    );
  }

  factory BrickResult.empty() {
    return const BrickResult(
      wallVolume: 0,
      wallArea: 0,

      totalBricks: 0,
      brickVolume: 0,

      mortarVolume: 0,

      cementBags: 0,
      cementKg: 0,

      sandVolume: 0,
      sandCft: 0,

      brickCost: 0,
      cementCost: 0,
      sandCost: 0,
      labourCost: 0,
      totalCost: 0,
    );
  }
}