import '../models/product_model.dart';
import '../models/review_model.dart';

class FitDiagnosisService {
  // Dummy DB
  static final List<ProductModel> _dummyProducts = [
    ProductModel(
      id: 'p1',
      imageUrl: 'https://via.placeholder.com/400x400/FFB6C1/000000?text=Comfort+Bra',
      brandName: '컴포트랩',
      productName: '노와이어 심리스 릴렉스 브라',
      price: 29000,
      rating: 4.8,
      features: ['노와이어', '심리스', '풀커버'],
      recommendationReason: '와이어가 없어 편안하며 밴드 압박이 적어 편안함을 선호하는 분께 추천합니다.',
      purchaseUrl: 'https://shopping.naver.com',
      targetFitType: 'wire_uncomfortable',
      reviews: [
        ReviewModel(
          userType: '와이어 민감형',
          size: '85C',
          text: '진짜 너무 편해요. 와이어 없는데도 잘 잡아주네요.',
          tags: ['편안함', '와이어 불편 적음'],
        ),
      ],
    ),
    ProductModel(
      id: 'p2',
      imageUrl: 'https://via.placeholder.com/400x400/FFC0CB/000000?text=Volume+Bra',
      brandName: '비비안',
      productName: '볼륨업 입체 패턴 커버 브라',
      price: 35000,
      rating: 4.6,
      features: ['볼륨업', '컵 들뜸 방지', '와이어'],
      recommendationReason: '가슴 윗부분이 들뜨는 체형을 위한 입체 패턴으로 빈틈없이 예쁜 핏을 만들어줍니다.',
      purchaseUrl: 'https://shopping.naver.com',
      targetFitType: 'cup_gap',
      reviews: [
        ReviewModel(
          userType: '컵 상단 들뜸형',
          size: '75B',
          text: '항상 윗가슴이 떠서 고민이었는데 이건 착 붙어요.',
          tags: ['핏이 예쁨', '컵 들뜸 없음'],
        ),
      ],
    ),
    ProductModel(
      id: 'p3',
      imageUrl: 'https://via.placeholder.com/400x400/FFE4E1/000000?text=Big+Size+Bra',
      brandName: '에블린',
      productName: '빅사이즈 전용 풀커버 안정 브라',
      price: 42000,
      rating: 4.9,
      features: ['빅사이즈', '넓은 어깨끈', '강한 보정력'],
      recommendationReason: '넓은 어깨끈이 무게를 분산시켜 큰 컵 사용자의 어깨 부담을 효과적으로 줄여줍니다.',
      purchaseUrl: 'https://shopping.naver.com',
      targetFitType: 'shoulder_pain',
      reviews: [
        ReviewModel(
          userType: '어깨 부담형',
          size: '85E',
          text: '어깨끈이 넓어서 파고들지 않아 하루종일 편해요.',
          tags: ['어깨 부담 적음', '큰 컵 추천'],
        ),
      ],
    ),
    ProductModel(
      id: 'p4',
      imageUrl: 'https://via.placeholder.com/400x400/FFF0F5/000000?text=Relax+Bra',
      brandName: '비너스',
      productName: '와이드 밴드 보정 브라',
      price: 38000,
      rating: 4.7,
      features: ['와이드 밴드', '옆구리 보정', '부드러운 소재'],
      recommendationReason: '넓고 부드러운 밴드가 옆구리 군살을 잡아주면서도 조이지 않아 답답함을 덜어줍니다.',
      purchaseUrl: 'https://shopping.naver.com',
      targetFitType: 'band_tight',
      reviews: [
        ReviewModel(
          userType: '밴드 압박형',
          size: '80D',
          text: '밴드가 넒어서 등살이 안 튀어나오고 소화도 잘 돼요.',
          tags: ['밴드 여유', '옆볼륨 보정형'],
        ),
      ],
    ),
    ProductModel(
      id: 'p5',
      imageUrl: 'https://via.placeholder.com/400x400/FFDAB9/000000?text=Basic+Bra',
      brandName: '애니바디',
      productName: '데일리 베이직 브라',
      price: 19900,
      rating: 4.5,
      features: ['베이직', '부드러운 터치', '데일리'],
      recommendationReason: '모든 체형에 무난하게 어울리며 편안하게 착용하기 좋은 베이직 디자인입니다.',
      purchaseUrl: 'https://shopping.naver.com',
      targetFitType: 'basic',
      reviews: [
        ReviewModel(
          userType: '기본형',
          size: '80B',
          text: '가성비 좋고 무난하게 매일 입기 좋아요.',
          tags: ['데일리', '가성비'],
        ),
      ],
    ),
  ];

  static String analyzeFitType({
    required bool cupGaps,
    required bool bandTight,
    required bool shoulderPain,
    required bool wireUncomfortable,
  }) {
    if (bandTight) return 'band_tight';
    if (shoulderPain) return 'shoulder_pain';
    if (wireUncomfortable) return 'wire_uncomfortable';
    if (cupGaps) return 'cup_gap';
    return 'basic';
  }

  static String getFitTypeName(String type) {
    switch (type) {
      case 'band_tight': return '밴드 압박형';
      case 'shoulder_pain': return '어깨 부담형';
      case 'wire_uncomfortable': return '와이어 민감형';
      case 'cup_gap': return '컵 상단 들뜸형';
      default: return '기본/안정형';
    }
  }

  static String getFitTypeDescription(String type) {
    switch (type) {
      case 'band_tight': return '가슴 둘레를 옥죄어 답답함을 자주 느끼는 체형입니다. 와이드 밴드나 심리스 제품이 적합해요.';
      case 'shoulder_pain': return '가슴 무게로 인해 어깨끈이 파고드는 체형입니다. 넓은 어깨끈과 튼튼한 하단 지지가 필요해요.';
      case 'wire_uncomfortable': return '와이어가 명치나 가슴골을 눌러 아픈 체형입니다. 노와이어나 유연한 와이어 제품을 추천해요.';
      case 'cup_gap': return '가슴 아래쪽은 맞으나 윗부분이 비어 뜨는 체형입니다. 윗가슴을 채워주는 입체 패턴이 잘 맞아요.';
      default: return '전반적으로 무난한 핏을 가졌습니다. 데일리로 편안한 브라를 추천합니다.';
    }
  }

  static List<ProductModel> getRecommendations(String fitType) {
    final recommended = _dummyProducts.where((p) => p.targetFitType == fitType).toList();
    if (recommended.isEmpty) {
      recommended.addAll(_dummyProducts);
    } else if (recommended.length < 2) {
      final others = _dummyProducts.where((p) => p.targetFitType != fitType).take(2);
      recommended.addAll(others);
    }
    return recommended;
  }
}
