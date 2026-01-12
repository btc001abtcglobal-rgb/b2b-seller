import '../entities/product/product.dart';

abstract class ProductRepository {
  Future<List<Product>> getProducts();
  Future<Product> createProduct(Product product);
  Future<Product> updateProduct(String id, Product product);
  Future<void> deleteProduct(String id);
  Future<void> updatePricing(String id, Map<String, dynamic> pricingData);
}
