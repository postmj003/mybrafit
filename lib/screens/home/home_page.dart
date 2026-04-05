import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('MyBraFit'),
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite_border),
            onPressed: () => context.push('/favorites'),
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 48),
            const Text(
              '내게 꼭 맞는\n편안함을 찾아서',
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            const Text('간단한 진단으로 나만의 브라 핏을 확인해보세요.'),
            const SizedBox(height: 48),
            ElevatedButton(
              onPressed: () => context.push('/diagnosis'),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
                backgroundColor: Theme.of(context).colorScheme.primary,
                foregroundColor: Colors.white,
              ),
              child: const Text('핏 진단 시작하기', style: TextStyle(fontSize: 18) ,),
            ),
            const SizedBox(height: 32),
            OutlinedButton(
              onPressed: () => context.push('/recommendation'),
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              child: const Text('추천 상품 먼저 보기'),
            ),
          ],
        ),
      ),
    );
  }
}
