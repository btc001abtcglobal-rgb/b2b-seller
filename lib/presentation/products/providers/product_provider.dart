import 'dart:io';
import 'package:flutter/material.dart';
import '../../../core/errors/failure.dart';
import '../../../domain/entities/product/product.dart';
import '../../../domain/repositories/product_repository.dart';

class ProductViewModel extends ChangeNotifier {
  final ProductRepository _productRepository;

  ProductViewModel({required ProductRepository productRepository})
    : _productRepository = productRepository;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _error;
  String? get error => _error;

  List<Product> _products = [];
  List<Product> get products => _products;

  void _setLoading(bool value) {
    _isLoading = value;
    if (value) _error = null;
    notifyListeners();
  }

  void _setError(String message) {
    _error = message;
    _isLoading = false;
    notifyListeners();
  }

  Future<void> fetchProducts() async {
    _setLoading(true);
    try {
      _products = await _productRepository.getProducts();
      _setLoading(false);
    } on Failure catch (e) {
      _setError(e.message);
    } catch (e) {
      _setError(e.toString());
    }
  }

  Future<bool> addProduct(Product product) async {
    debugPrint('\n🚀 ========== ADD PRODUCT START ==========');
    debugPrint('📦 Product Data:');
    debugPrint('  Name: ${product.name}');
    debugPrint('  Category: ${product.category}');
    debugPrint('  Price: ₹${product.price}');
    debugPrint('  MOQ: ${product.moq}');
    debugPrint('  Stock: ${product.stockQuantity}');
    debugPrint('  Images: ${product.images?.length ?? 0}');
    if (product.description != null && product.description!.isNotEmpty) {
      final desc = product.description!;
      debugPrint(
        '  Description: ${desc.substring(0, desc.length > 50 ? 50 : desc.length)}...',
      );
    }

    _setLoading(true);
    try {
      debugPrint('📡 Calling API: createProduct...');
      final newProduct = await _productRepository.createProduct(product);
      debugPrint('✅ API Success! Product created:');
      debugPrint('  ID: ${newProduct.id}');
      debugPrint('  Name: ${newProduct.name}');

      _products.add(newProduct);
      _setLoading(false);
      debugPrint(
        '🎉 Product added to list. Total products: ${_products.length}',
      );
      debugPrint('========== ADD PRODUCT SUCCESS ==========\n');
      return true;
    } on Failure catch (e) {
      debugPrint('❌ API Failure: ${e.message}');
      debugPrint('========== ADD PRODUCT FAILED ==========\n');
      _setError(e.message);
      return false;
    } catch (e) {
      debugPrint('❌ Error: $e');
      debugPrint('========== ADD PRODUCT ERROR ==========\n');
      _setError(e.toString());
      return false;
    }
  }

  Future<Product?> updateProduct(String id, Product product) async {
    _setLoading(true);
    try {
      final updatedProduct = await _productRepository.updateProduct(
        id,
        product,
      );
      final index = _products.indexWhere((p) => p.id == id);
      if (index != -1) {
        _products[index] = updatedProduct;
      }
      _setLoading(false);
      return updatedProduct;
    } on Failure catch (e) {
      _setError(e.message);
      return null;
    } catch (e) {
      _setError(e.toString());
      return null;
    }
  }

  Future<bool> deleteProduct(String id) async {
    _setLoading(true);
    try {
      await _productRepository.deleteProduct(id);
      _products.removeWhere((p) => p.id == id);
      _setLoading(false);
      return true;
    } on Failure catch (e) {
      _setError(e.message);
      return false;
    } catch (e) {
      _setError(e.toString());
      return false;
    }
  }

  Future<String?> uploadImage(File file) async {
    try {
      return await _productRepository.uploadImage(file.path);
    } catch (e) {
      debugPrint('Upload failed: $e');
      return null;
    }
  }
}
