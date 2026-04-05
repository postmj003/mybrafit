import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import '../../state/favorite_state.dart';
import '../../services/fit_diagnosis_service.dart';
import '../../models/product_model.dart';

class FavoritesPage extends StatelessWidget {
  const FavoritesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final favState = context.watch<FavoriteState>();
    final allProducts = FitDiagnosisService.getRecommendations('basic'); // 전체 목록 대용
    final List<ProductModel> favProducts = allProducts.where((p) => favState.isFavorite(p.id)).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('찜한 상품')),
      body: favProducts.isEmpty
          ? const Center(child: Text('아직 찜한 상품이 없습니다.'))
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: favProducts.length,
              itemBuilder: (context, index) {
                final product = favProducts[index];
                return ListTile(
                  contentPadding: const EdgeInsets.symmetric(vertical: 8),
                  leading: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.network(product.imageUrl, width: 60, height: 60, fit: BoxFit.cover),
                  ),
                  title: Text(product.productName, style: const TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Text('${product.price}원', style: TextStyle(color: Theme.of(context).colorScheme.primary)),
                  trailing: IconButton(
                    icon: const Icon(Icons.favorite, color: Colors.red),
                    onPressed: () => context.read<FavoriteState>().toggleFavorite(product.id),
                  ),
                  onTap: () => context.push('/product_detail', extra: product.id),
                );
              },
            ),
    );
  }
}
