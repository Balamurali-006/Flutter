import 'dart:io';
import 'dart:math';

void main() {
  // Step 1: Input ship details
  stdout.write("Enter Ship ID: ");
  String shipId = stdin.readLineSync()!;

  // Step 2: Input cargo weights
  Map<String, double> compartments = {};
  List<String> keys = ["Front", "Rear", "Port", "Starboard"];

  for (var key in keys) {
    stdout.write("Enter weight for $key compartment (in tons): ");
    compartments[key] = double.parse(stdin.readLineSync()!);
  }

  // Step 3: Compute total and average
  double totalWeight = compartments.values.reduce((a, b) => a + b);
  double avgWeight = totalWeight / compartments.length;
  double tolerance = avgWeight * 0.10;

  print("\n=== Cargo Weight Report for Ship: $shipId ===");
  compartments.forEach((key, value) {
    print("$key: ${value.toStringAsFixed(2)} tons");
  });

  // Step 4: Check for imbalance
  print("\n=== Imbalance Check ===");
  bool balanced = true;
  Map<String, double> imbalance = {};

  compartments.forEach((key, weight) {
    double diff = weight - avgWeight;
    if (diff.abs() > tolerance) {
      balanced = false;
      if (diff > 0) {
        print("$key is OVERLOADED by ${diff.toStringAsFixed(2)} tons");
      } else {
        print("$key is UNDERLOADED by ${diff.abs().toStringAsFixed(2)} tons");
      }
      imbalance[key] = diff;
    }
  });

  // Step 5: Suggest actions to rebalance
  if (!balanced) {
    print("\n=== Suggested Rebalancing Actions ===");
    imbalance.forEach((key, diff) {
      double adjust = diff.abs();
      if (diff > 0) {
        print(" Move ${adjust.toStringAsFixed(2)} tons OUT of $key");
      } else {
        print(" Add ${adjust.toStringAsFixed(2)} tons TO $key");
      }
    });
  } else {
    print("✅ All compartments are well balanced.");
  }
}
