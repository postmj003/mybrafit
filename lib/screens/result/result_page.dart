import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../state/app_state.dart';
import '../../services/fit_diagnosis_service.dart';

class ResultPage extends StatelessWidget {
  const ResultPage({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final typeName = state.currentFitType != null ? FitDiagnosisService.getFitTypeName(state.currentFitType!) : '분석 중...';
    final desc = state.currentFitType != null ? FitDiagnosisService.getFitTypeDescription(state.currentFitType!) : '';

    return Scaffold(
      appBar: AppBar(
        title: const Text('진단 결과'),
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => context.go('/'),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              '회원님의 체형/핏 타입은',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 20),
            ),
            const SizedBox(height: 16),
            Text(
              typeName,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: Theme.of(context).colorScheme.primary,
              ),
            ),
            const SizedBox(height: 24),
            Text(
              desc,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 16, height: 1.5),
            ),
            const SizedBox(height: 48),
            ElevatedButton(
              onPressed: () => context.pushReplacement('/recommendation'),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
                backgroundColor: Theme.of(context).colorScheme.primary,
                foregroundColor: Colors.white,
              ),
              child: const Text('맞춤 추천 상품 보기', style: TextStyle(fontSize: 18)),
            )
          ],
        ),
      ),
    );
  }
}
