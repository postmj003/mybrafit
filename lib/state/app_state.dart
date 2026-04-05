import 'package:flutter/material.dart';
import '../services/fit_diagnosis_service.dart';
import '../models/product_model.dart';

class AppState extends ChangeNotifier {
  String? currentFitType;
  List<ProductModel> recommendedProducts = [];

  bool cupGaps = false;
  bool bandTight = false;
  bool shoulderPain = false;
  bool wireUncomfortable = false;
  
  void updateAnswer({
    bool? cupGaps,
    bool? bandTight,
    bool? shoulderPain,
    bool? wireUncomfortable,
  }) {
    if (cupGaps != null) this.cupGaps = cupGaps;
    if (bandTight != null) this.bandTight = bandTight;
    if (shoulderPain != null) this.shoulderPain = shoulderPain;
    if (wireUncomfortable != null) this.wireUncomfortable = wireUncomfortable;
    notifyListeners();
  }

  void submitDiagnosis() {
    currentFitType = FitDiagnosisService.analyzeFitType(
      cupGaps: cupGaps,
      bandTight: bandTight,
      shoulderPain: shoulderPain,
      wireUncomfortable: wireUncomfortable,
    );
    recommendedProducts = FitDiagnosisService.getRecommendations(currentFitType!);
    notifyListeners();
  }

  void resetDiagnosis() {
    currentFitType = null;
    recommendedProducts = [];
    cupGaps = false;
    bandTight = false;
    shoulderPain = false;
    wireUncomfortable = false;
    notifyListeners();
  }
}
