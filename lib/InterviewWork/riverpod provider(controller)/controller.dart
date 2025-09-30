// lib/data/providers/api_provider.dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpodd/InterviewWork/model/shapelist.dart';

import '../model/product.dart';
import '../service/service.dart';

final apiServiceProvider = Provider<EyeApiService>((ref) {
  return EyeApiService();
});

final productsProvider = FutureProvider<List<Productt>>((ref) async {
  final apiService = ref.read(apiServiceProvider);
  return await apiService.getHomeProducts();
});

final categoriesProvider = FutureProvider<List<ShapeList>>((ref) async {
  final apiService = ref.read(apiServiceProvider);
  return await apiService.getCategories();
});