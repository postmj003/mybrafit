import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../services/fit_diagnosis_service.dart';
import '../../state/favorite_state.dart';

class ProductDetailPage extends StatelessWidget {
  final String productId;

  const ProductDetailPage({super.key, required this.productId});

  Future<void> _launchUrl(String url) async {
    if (!await launchUrl(Uri.parse(url))) {
      throw Exception('Could not launch $url');
    }
  }

  @override
  Widget build(BuildContext context) {
    // 더미 서비스에서 가져오기 (실제론 Provider나 API 요청 사용)
    final product = FitDiagnosisService.getRecommendations('basic').firstWhere((p) => p.id == productId, orElse: () => FitDiagnosisService.getRecommendations('basic').first);
    
    final favState = context.watch<FavoriteState>();
    final isFav = favState.isFavorite(product.id);

    return Scaffold(
      appBar: AppBar(
        title: const Text('상품 상세'),
        actions: [
          IconButton(
            icon: Icon(isFav ? Icons.favorite : Icons.favorite_border),
            color: isFav ? Colors.red : null,
            onPressed: () => context.read<FavoriteState>().toggleFavorite(product.id),
          )
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Image.network(product.imageUrl, height: 300, fit: BoxFit.cover),
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(product.brandName, style: TextStyle(color: Colors.grey.shade600)),
                  const SizedBox(height: 8),
                  Text(product.productName, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(Icons.star, color: Colors.amber, size: 20),
                      const SizedBox(width: 4),
                      Text('${product.rating}', style: const TextStyle(fontSize: 16)),
                      const Spacer(),
                      Text('${product.price}원', style: TextStyle(fontSize: 22, color: Theme.of(context).colorScheme.primary, fontWeight: FontWeight.bold)),
                    ],
                  ),
                  const Divider(height: 48),
                  const Text('주요 특징', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    children: product.features.map((f) => Chip(
                      label: Text(f),
                      backgroundColor: Theme.of(context).colorScheme.surfaceContainerHighest,
                    )).toList(),
                  ),
                  const SizedBox(height: 32),
                  const Text('사용자 후기', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 12),
                  ...product.reviews.map((r) => Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade100,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text('${r.userType} • ${r.size}', style: const TextStyle(fontWeight: FontWeight.bold)),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(r.text),
                        const SizedBox(height: 8),
                        Wrap(
                          spacing: 8,
                          children: r.tags.map((t) => Text('#$t', style: TextStyle(color: Theme.of(context).colorScheme.primary, fontSize: 12))).toList(),
                        )
                      ],
                    ),
                  )).toList(),
                  const SizedBox(height: 100),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomSheet: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 10, offset: const Offset(0, -2))],
        ),
        child: SafeArea(
          child: ElevatedButton(
            onPressed: () => _launchUrl(product.purchaseUrl),
            style: ElevatedButton.styleFrom(
              minimumSize: const Size(double.infinity, 54),
              backgroundColor: Theme.of(context).colorScheme.primary,
              foregroundColor: Colors.white,
            ),
            child: const Text('쇼핑몰에서 구매하기', style: TextStyle(fontSize: 16)),
          ),
        ),
      ),
    );
  }
}
