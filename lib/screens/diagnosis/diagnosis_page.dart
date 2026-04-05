import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../state/app_state.dart';

class DiagnosisPage extends StatelessWidget {
  const DiagnosisPage({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();

    return Scaffold(
      appBar: AppBar(title: const Text('핏 진단')),
      body: ListView(
        padding: const EdgeInsets.all(24.0),
        children: [
          const Text(
            '평소 브라 착용 시\n어떤 불편함이 있으신가요?',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 32),
          _buildCheckbox(
            context,
            title: '가슴 윗부분이 비어 컵이 들떠요',
            value: state.cupGaps,
            onChanged: (v) => context.read<AppState>().updateAnswer(cupGaps: v),
          ),
          _buildCheckbox(
            context,
            title: '가슴 밑둘레 밴드가 조여 답답해요',
            value: state.bandTight,
            onChanged: (v) => context.read<AppState>().updateAnswer(bandTight: v),
          ),
          _buildCheckbox(
            context,
            title: '어깨끈이 살을 파고들어 아파요',
            value: state.shoulderPain,
            onChanged: (v) => context.read<AppState>().updateAnswer(shoulderPain: v),
          ),
          _buildCheckbox(
            context,
            title: '와이어가 가슴골이나 명치를 눌러요',
            value: state.wireUncomfortable,
            onChanged: (v) => context.read<AppState>().updateAnswer(wireUncomfortable: v),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: ElevatedButton(
            onPressed: () {
              context.read<AppState>().submitDiagnosis();
              context.pushReplacement('/result');
            },
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 16),
              backgroundColor: Theme.of(context).colorScheme.primary,
              foregroundColor: Colors.white,
            ),
            child: const Text('결과 확인하기', style: TextStyle(fontSize: 18)),
          ),
        ),
      ),
    );
  }

  Widget _buildCheckbox(BuildContext context, {required String title, required bool value, required Function(bool?) onChanged}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: CheckboxListTile(
        title: Text(title, style: const TextStyle(fontSize: 16)),
        value: value,
        onChanged: onChanged,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        tileColor: value ? Theme.of(context).colorScheme.primaryContainer : Colors.grey.shade100,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      ),
    );
  }
}
