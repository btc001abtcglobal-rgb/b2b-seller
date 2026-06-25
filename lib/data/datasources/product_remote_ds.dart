import 'package:dio/dio.dart';
import '../../core/errors/exceptions.dart';
import '../../core/network/api_config.dart';
import '../../core/network/dio_client.dart';
import '../models/product/product_model.dart';

abstract class ProductRemoteDataSource {
  Future<List<ProductModel>> getProducts();
  Future<ProductModel> createProduct(ProductModel product);
  Future<ProductModel> updateProduct(String id, ProductModel product);
  Future<void> deleteProduct(String id);

  // Granular updates
  Future<ProductModel> updateBasicInfo(String id, Map<String, dynamic> data);
  Future<ProductModel> updateMedia(String id, Map<String, dynamic> data);
  Future<ProductModel> updatePricing(String id, Map<String, dynamic> data);
  Future<ProductModel> updateSpecifications(
    String id,
    Map<String, dynamic> data,
  );
  Future<ProductModel> updateActivation(
    String id,
    bool isActive,
    bool isVisible,
  );
}

class ProductRemoteDataSourceImpl implements ProductRemoteDataSource {
  final DioClient dioClient;

  ProductRemoteDataSourceImpl({required this.dioClient});

  @override
  Future<List<ProductModel>> getProducts() async {
    try {
      final response = await dioClient.get(ApiConfig.products);
      if (response.statusCode == 200) {
        final dynamic responseData = response.data;
        final List data;
        if (responseData is List) {
          data = responseData;
        } else if (responseData is Map && responseData['items'] != null) {
          data = responseData['items'];
        } else if (responseData is Map && responseData['data'] != null) {
          data = responseData['data'];
        } else {
          data = [];
        }
        return data.map((json) => ProductModel.fromJson(json)).toList();
      } else {
        throw ServerException(message: 'Failed to fetch products');
      }
    } catch (e) {
      throw ServerException(
        message: _handleError(e, 'Failed to fetch products'),
      );
    }
  }

  @override
  Future<ProductModel> createProduct(ProductModel product) async {
    try {
      final response = await dioClient.post(
        ApiConfig.products,
        data: product.toJson(),
      );
      if (response.statusCode == 201 || response.statusCode == 200) {
        return ProductModel.fromJson(response.data);
      } else {
        throw ServerException(message: 'Failed to create product');
      }
    } catch (e) {
      throw ServerException(
        message: _handleError(e, 'Failed to create product'),
      );
    }
  }

  @override
  Future<ProductModel> updateProduct(String id, ProductModel product) async {
    try {
      final response = await dioClient.put(
        ApiConfig.productById(id),
        data: product.toJson(),
      );
      if (response.statusCode == 200) {
        return ProductModel.fromJson(response.data);
      } else {
        throw ServerException(message: 'Failed to update product');
      }
    } catch (e) {
      throw ServerException(
        message: _handleError(e, 'Failed to update product'),
      );
    }
  }

  @override
  Future<void> deleteProduct(String id) async {
    try {
      final response = await dioClient.delete(ApiConfig.productById(id));
      if (response.statusCode != 200 && response.statusCode != 204) {
        throw ServerException(message: 'Failed to delete product');
      }
    } catch (e) {
      throw ServerException(
        message: _handleError(e, 'Failed to delete product'),
      );
    }
  }

  @override
  Future<ProductModel> updatePricing(
    String id,
    Map<String, dynamic> data,
  ) async {
    try {
      final response = await dioClient.patch(
        '/products/$id/pricing',
        data: data,
      );
      if (response.statusCode == 200) {
        return ProductModel.fromJson(response.data);
      } else {
        throw ServerException(message: 'Failed to update pricing');
      }
    } catch (e) {
      throw ServerException(
        message: _handleError(e, 'Failed to update pricing'),
      );
    }
  }

  @override
  Future<ProductModel> updateBasicInfo(
    String id,
    Map<String, dynamic> data,
  ) async {
    try {
      final response = await dioClient.patch('/products/$id/basic', data: data);
      if (response.statusCode == 200) {
        return ProductModel.fromJson(response.data);
      } else {
        throw ServerException(message: 'Failed to update basic info');
      }
    } catch (e) {
      throw ServerException(
        message: _handleError(e, 'Failed to update basic info'),
      );
    }
  }

  @override
  Future<ProductModel> updateMedia(String id, Map<String, dynamic> data) async {
    try {
      final response = await dioClient.patch('/products/$id/media', data: data);
      if (response.statusCode == 200) {
        return ProductModel.fromJson(response.data);
      } else {
        throw ServerException(message: 'Failed to update media');
      }
    } catch (e) {
      throw ServerException(message: _handleError(e, 'Failed to update media'));
    }
  }

  @override
  Future<ProductModel> updateSpecifications(
    String id,
    Map<String, dynamic> data,
  ) async {
    try {
      final response = await dioClient.patch(
        '/products/$id/specifications',
        data: data,
      );
      if (response.statusCode == 200) {
        return ProductModel.fromJson(response.data);
      } else {
        throw ServerException(message: 'Failed to update specifications');
      }
    } catch (e) {
      throw ServerException(
        message: _handleError(e, 'Failed to update specifications'),
      );
    }
  }

  @override
  Future<ProductModel> updateActivation(
    String id,
    bool isActive,
    bool isVisible,
  ) async {
    try {
      final response = await dioClient.patch(
        '/products/$id/activation',
        data: {'is_active': isActive, 'is_visible': isVisible},
      );
      if (response.statusCode == 200) {
        return ProductModel.fromJson(response.data);
      } else {
        throw ServerException(message: 'Failed to update activation');
      }
    } catch (e) {
      throw ServerException(
        message: _handleError(e, 'Failed to update activation'),
      );
    }
  }

  String _handleError(dynamic e, String defaultMessage) {
    if (e is DioException) {
      if (e.response?.data != null) {
        final data = e.response!.data;
        if (data is Map<String, dynamic>) {
          if (data['detail'] != null) {
            final detail = data['detail'];
            if (detail is List && detail.isNotEmpty) {
              return detail[0]['msg'] ?? defaultMessage;
            } else if (detail is String) {
              return detail;
            }
          }
          return data['message'] ??
              data['error'] ??
              data['detail']?.toString() ??
              defaultMessage;
        }
      }
      return e.message ?? defaultMessage;
    }
    return e.toString();
  }
}
