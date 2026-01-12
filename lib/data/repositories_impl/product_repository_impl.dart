import '/core/errors/exceptions.dart';
import '/core/errors/failure.dart';
import '/data/datasources/product_remote_ds.dart';
import '/data/models/product/product_model.dart';
import '/domain/entities/product/product.dart';
import '/domain/repositories/product_repository.dart';

class ProductRepositoryImpl implements ProductRepository {
  final ProductRemoteDataSource remoteDataSource;

  ProductRepositoryImpl({required this.remoteDataSource});

  @override
  Future<List<Product>> getProducts() async {
    try {
      final models = await remoteDataSource.getProducts();
      return models.map((m) => _toEntity(m)).toList();
    } on ServerException catch (e) {
      throw ServerFailure(e.message);
    } catch (e) {
      throw ServerFailure('Unexpected error occurred');
    }
  }

  @override
  Future<Product> createProduct(Product product) async {
    try {
      final model = await remoteDataSource.createProduct(_toModel(product));
      return _toEntity(model);
    } on ServerException catch (e) {
      throw ServerFailure(e.message);
    } catch (e) {
      throw ServerFailure('Unexpected error occurred');
    }
  }

  @override
  Future<Product> updateProduct(String id, Product product) async {
    try {
      final model = await remoteDataSource.updateProduct(id, _toModel(product));
      return _toEntity(model);
    } on ServerException catch (e) {
      throw ServerFailure(e.message);
    } catch (e) {
      throw ServerFailure('Unexpected error occurred');
    }
  }

  @override
  Future<void> deleteProduct(String id) async {
    try {
      await remoteDataSource.deleteProduct(id);
    } on ServerException catch (e) {
      throw ServerFailure(e.message);
    } catch (e) {
      throw ServerFailure('Unexpected error occurred');
    }
  }

  @override
  Future<void> updatePricing(
    String id,
    Map<String, dynamic> pricingData,
  ) async {
    try {
      await remoteDataSource.updatePricing(id, pricingData);
    } on ServerException catch (e) {
      throw ServerFailure(e.message);
    } catch (e) {
      throw ServerFailure('Unexpected error occurred');
    }
  }

  Product _toEntity(ProductModel model) {
    return Product(
      id: model.id,
      name: model.name,
      sku: model.sku,
      price: model.price,
      moq: model.moq,
      stockQuantity: model.stockQuantity,
      specifications: model.specifications,
      category: model.category,
      images: model.images,
    );
  }

  ProductModel _toModel(Product entity) {
    return ProductModel(
      id: entity.id,
      name: entity.name,
      sku: entity.sku,
      price: entity.price,
      moq: entity.moq,
      stockQuantity: entity.stockQuantity,
      specifications: entity.specifications,
      category: entity.category,
      images: entity.images,
    );
  }
}
