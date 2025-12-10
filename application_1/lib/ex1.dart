import 'dart:io';

void main() {
  // Step 1: Input Mission Details
  stdout.write("Enter Mission Name: ");
  String missionName = stdin.readLineSync()!;

  stdout.write("Enter Total Number of Stages: ");
  int totalStages = int.parse(stdin.readLineSync()!);

  // Lists to store stage data
  List<double> fuelUsed = [];
  List<double> thrustProduced = [];
  List<double> burnDuration = [];
  List<double> efficiency = [];

  double totalFuel = 0;
  double totalBurnTime = 0;

  print("\n--- Enter Stage Details ---");
  // Step 2: Collect Data for Each Stage
  for (int i = 0; i < totalStages; i++) {
    print("\nStage ${i + 1}:");
    stdout.write("Fuel Consumed (liters): ");
    double fuel = double.parse(stdin.readLineSync()!);

    stdout.write("Thrust Produced (kN): ");
    double thrust = double.parse(stdin.readLineSync()!);

    stdout.write("Burn Duration (seconds): ");
    double burn = double.parse(stdin.readLineSync()!);

    fuelUsed.add(fuel);
    thrustProduced.add(thrust);
    burnDuration.add(burn);

    double eff = thrust / fuel;
    efficiency.add(eff);

    totalFuel += fuel;
    totalBurnTime += burn;
  }

  print("\n=== Stage-wise Performance Report ===");
  int underperformingStages = 0;
  double totalEfficiency = 0;

  for (int i = 0; i < totalStages; i++) {
    print("\nStage ${i + 1}:");
    print("  Efficiency: ${efficiency[i].toStringAsFixed(2)}");
    print("  Burn Duration: ${burnDuration[i]}s");

    bool isEfficient = efficiency[i] >= 0.8;
    bool isBurnValid = burnDuration[i] >= 30;

    if (!isEfficient || !isBurnValid) {
      print("Underperforming Stage");
      underperformingStages++;
    } else {
      print("Stage Passed");
    }

    totalEfficiency += efficiency[i];
  }

  // Step 4: Mission-wide Stats
  double avgEfficiency = totalEfficiency / totalStages;

  print("\n=== Mission Summary: $missionName ===");
  print("Total Burn Time: ${totalBurnTime}s");
  print("Average Efficiency: ${avgEfficiency.toStringAsFixed(2)}");

  if (totalFuel > 10000) {
    print("Warning: Excessive fuel usage (${totalFuel.toStringAsFixed(2)} liters)");
  }

  // Step 5: Final Qualification
  if (totalBurnTime >= 120 && avgEfficiency >= 1.0) {
    print("Mission Status: QUALIFIED for Orbital Insertion");
  } else {
    print("Mission Status: NOT Qualified for Orbital Insertion");
  }
}
