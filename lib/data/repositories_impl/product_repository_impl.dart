import '../../core/errors/exceptions.dart';
import '../../core/errors/failure.dart';
import '../datasources/product_remote_ds.dart';
import '../datasources/product_upload_ds.dart';
import '../models/product/product_model.dart';
import '../../domain/entities/product/product.dart';
import '../../domain/repositories/product_repository.dart';

class ProductRepositoryImpl implements ProductRepository {
  final ProductRemoteDataSource remoteDataSource;
  final ProductUploadDataSource uploadDataSource;

  ProductRepositoryImpl({
    required this.remoteDataSource,
    required this.uploadDataSource,
  });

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
  Future<Product> updateBasicInfo(String id, Map<String, dynamic> data) async {
    try {
      final model = await remoteDataSource.updateBasicInfo(id, data);
      return _toEntity(model);
    } on ServerException catch (e) {
      throw ServerFailure(e.message);
    } catch (e) {
      throw ServerFailure('Unexpected error occurred');
    }
  }

  @override
  Future<Product> updateMedia(String id, Map<String, dynamic> data) async {
    try {
      final model = await remoteDataSource.updateMedia(id, data);
      return _toEntity(model);
    } on ServerException catch (e) {
      throw ServerFailure(e.message);
    } catch (e) {
      throw ServerFailure('Unexpected error occurred');
    }
  }

  @override
  Future<Product> updatePricing(String id, Map<String, dynamic> data) async {
    try {
      final model = await remoteDataSource.updatePricing(id, data);
      return _toEntity(model);
    } on ServerException catch (e) {
      throw ServerFailure(e.message);
    } catch (e) {
      throw ServerFailure('Unexpected error occurred');
    }
  }

  @override
  Future<Product> updateSpecifications(
    String id,
    Map<String, dynamic> data,
  ) async {
    try {
      final model = await remoteDataSource.updateSpecifications(id, data);
      return _toEntity(model);
    } on ServerException catch (e) {
      throw ServerFailure(e.message);
    } catch (e) {
      throw ServerFailure('Unexpected error occurred');
    }
  }

  @override
  Future<Product> updateActivation(
    String id,
    bool isActive,
    bool isVisible,
  ) async {
    try {
      final model = await remoteDataSource.updateActivation(
        id,
        isActive,
        isVisible,
      );
      return _toEntity(model);
    } on ServerException catch (e) {
      throw ServerFailure(e.message);
    } catch (e) {
      throw ServerFailure('Unexpected error occurred');
    }
  }

  @override
  Future<String> uploadImage(String filePath) async {
    try {
      return await uploadDataSource.uploadImage(filePath);
    } on ServerException catch (e) {
      throw ServerFailure(e.message);
    } catch (e) {
      throw ServerFailure('Failed to upload image');
    }
  }

  @override
  Future<String> uploadVideo(String filePath) async {
    try {
      return await uploadDataSource.uploadVideo(filePath);
    } on ServerException catch (e) {
      throw ServerFailure(e.message);
    } catch (e) {
      throw ServerFailure('Failed to upload video');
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
      status: model.status,
      description: model.description,
      features: model.features ?? [],
      brand: model.brand,
      manufacturer: model.manufacturer,
      warrantyInfo: model.warrantyInfo,
      shippingInfo: model.shippingInfo,
      tags: model.tags ?? [],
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
      status: entity.status,
      description: entity.description,
      features: entity.features,
      brand: entity.brand,
      manufacturer: entity.manufacturer,
      warrantyInfo: entity.warrantyInfo,
      shippingInfo: entity.shippingInfo,
      tags: entity.tags,
    );
  }
}
