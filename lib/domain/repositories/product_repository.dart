import '../entities/product/product.dart';

abstract class ProductRepository {
  Future<List<Product>> getProducts();
  Future<Product> createProduct(Product product);
  Future<Product> updateProduct(String id, Product product);
  Future<void> deleteProduct(String id);

  // Granular updates
  Future<Product> updateBasicInfo(String id, Map<String, dynamic> data);
  Future<Product> updateMedia(String id, Map<String, dynamic> data);
  Future<Product> updatePricing(String id, Map<String, dynamic> data);
  Future<Product> updateSpecifications(String id, Map<String, dynamic> data);
  Future<Product> updateActivation(String id, bool isActive, bool isVisible);

  // Image upload
  Future<String> uploadImage(String filePath);
  Future<String> uploadVideo(String filePath);
}
