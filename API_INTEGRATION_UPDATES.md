# 🔄 API Integration Updates Required

**Date**: 2026-01-12  
**Status**: Action Required

---

## 🎯 **Critical API Mismatches to Fix**

### **1. Order Status Update** ⚠️ **CRITICAL**

**Current Implementation:**
```dart
// In order_remote_ds.dart
await dioClient.patch(
  ApiConfig.updateOrderStatus(id),
  data: {'status': status},  // ❌ WRONG - Using body
);
```

**Correct Implementation (Per API Docs):**
```dart
// Should use query parameters
await dioClient.patch(
  '${ApiConfig.updateOrderStatus(id)}?status=$status',  // ✅ CORRECT
);
```

**Action**: Update `order_remote_ds.dart` line ~75

---

### **2. Product Creation** ⚠️ **NEEDS ENHANCEMENT**

**Current**: Basic product creation
**API Supports**:
- ✅ Complete product with all fields
- ✅ Bulk pricing tiers
- ✅ Variants (Color, Size, etc.)
- ✅ Features array
- ✅ Warranty info
- ✅ Shipping info
- ✅ SEO meta fields
- ✅ Tags

**Action**: Enhance product model and creation flow

---

### **3. Image Upload** ⚠️ **NOT IMPLEMENTED**

**API Provides**:
- `POST /api/v1/products/upload/image` - Multipart file upload
- `POST /api/v1/products/upload/video` - Video upload

**Current**: We're storing local file paths

**Action**: Implement actual file upload to server

---

### **4. Product Update Endpoints** ℹ️ **AVAILABLE BUT NOT USED**

**API Provides Granular Updates**:
- `PATCH /products/{id}/basic` - Update basic details
- `PATCH /products/{id}/media` - Update images/video
- `PATCH /products/{id}/pricing` - Update pricing
- `PATCH /products/{id}/specifications` - Update specs
- `PATCH /products/{id}/activation` - Activate/deactivate
- `PUT /products/{id}` - Full update

**Current**: We only use full update

**Action**: Implement granular update methods for better UX

---

### **5. Dashboard Metrics** ℹ️ **AVAILABLE BUT NOT FULLY USED**

**API Provides**:
- ✅ `GET /dashboard/metrics?days=30` - Comprehensive metrics
- ✅ `GET /dashboard/order-statistics` - Order breakdown
- ✅ `GET /dashboard/profile-completion` - Profile status
- ✅ `GET /dashboard/notifications` - Notifications
- ✅ `GET /dashboard/announcements` - Announcements

**Current**: We fetch some but not all

**Action**: Enhance dashboard with all available metrics

---

### **6. Onboarding Steps** ℹ️ **UI EXISTS, API NOT CONNECTED**

**API Provides**:
- `POST /onboarding/account-type` - Set user type
- `POST /onboarding/step1` - Basic business details
- `POST /onboarding/step2` - Address & location

**Current**: UI exists but not connected to API

**Action**: Connect onboarding screens to API

---

## 🔧 **Immediate Fixes Required**

### **Priority 1: Order Status Update** (5 minutes)

Update `lib/data/datasources/order_remote_ds.dart`:

```dart
@override
Future<void> updateOrderStatus(String id, String status) async {
  try {
    final response = await dioClient.patch(
      '${ApiConfig.updateOrderStatus(id)}?status=$status',  // Use query param
    );
    if (response.statusCode != 200) {
      throw ServerException(message: 'Failed to update order status');
    }
  } catch (e) {
    throw ServerException(
      message: _handleError(e, 'Failed to update order status'),
    );
  }
}
```

---

### **Priority 2: Product Image Upload** (30 minutes)

Create new file `lib/data/datasources/product_upload_ds.dart`:

```dart
import 'package:dio/dio.dart';
import 'package:http_parser/http_parser.dart';

abstract class ProductUploadDataSource {
  Future<String> uploadImage(String filePath);
  Future<String> uploadVideo(String filePath);
}

class ProductUploadDataSourceImpl implements ProductUploadDataSource {
  final DioClient dioClient;

  ProductUploadDataSourceImpl({required this.dioClient});

  @override
  Future<String> uploadImage(String filePath) async {
    try {
      final fileName = filePath.split('/').last;
      final formData = FormData.fromMap({
        'file': await MultipartFile.fromFile(
          filePath,
          filename: fileName,
          contentType: MediaType('image', 'jpeg'),
        ),
      });

      final response = await dioClient.post(
        '/api/v1/products/upload/image',
        data: formData,
      );

      if (response.statusCode == 200) {
        return response.data['file_url'];
      } else {
        throw ServerException(message: 'Failed to upload image');
      }
    } catch (e) {
      throw ServerException(message: 'Failed to upload image: $e');
    }
  }

  @override
  Future<String> uploadVideo(String filePath) async {
    // Similar implementation for video
  }
}
```

---

### **Priority 3: Enhanced Product Model** (15 minutes)

Update `lib/domain/entities/product/product.dart` to include:

```dart
class Product {
  // Existing fields...
  
  // New fields from API
  final String? brand;
  final String? manufacturer;
  final String? productType; // "product", "service", "digital"
  final String? primaryImage;
  final String? videoUrl;
  final String? currency;
  final double? taxRate;
  final bool? taxInclusive;
  final String? moqUnit;
  final List<BulkPricing>? bulkPricing;
  final int? lowStockThreshold;
  final bool? trackInventory;
  final List<Variant>? variants;
  final List<String>? features;
  final String? warrantyInfo;
  final String? shippingInfo;
  final String? metaTitle;
  final String? metaDescription;
  final List<String>? tags;
  
  // ... constructor and methods
}

class BulkPricing {
  final int minQty;
  final int? maxQty;
  final double price;
}

class Variant {
  final String name;
  final List<String> values;
}
```

---

## 📊 **API Coverage Status**

### **Fully Integrated** ✅
- Authentication (Login, Register, OTP)
- Product List
- Product Create (basic)
- Product Delete
- Order List
- RFQ List
- RFQ Submit Quote
- Dashboard Summary

### **Partially Integrated** ⚠️
- **Order Status Update** - Wrong implementation (uses body instead of query param)
- **Product Create** - Missing advanced fields
- **Product Update** - Only full update, missing granular endpoints
- **Dashboard** - Not using all available metrics

### **Not Integrated** ❌
- **Product Image Upload** - Using local paths instead of server upload
- **Product Video Upload** - Not implemented
- **Product Activation/Deactivation** - Not implemented
- **Onboarding Steps** - UI exists but not connected
- **Profile Completion** - Not fetching
- **Notifications** - Not implemented
- **Announcements** - Not implemented

---

## 🎯 **Recommended Action Plan**

### **Immediate (Today)**
1. ✅ Fix order status update (query param)
2. ✅ Test order management with correct API

### **Short Term (This Week)**
1. Implement product image upload
2. Connect onboarding screens to API
3. Enhance product model with all fields
4. Add product activation/deactivation

### **Medium Term (Next Week)**
1. Implement granular product updates
2. Add notifications system
3. Add announcements display
4. Enhance dashboard with all metrics

### **Long Term (Future)**
1. Product variants support
2. Bulk pricing tiers
3. Video upload
4. Advanced analytics

---

## 📝 **Files to Update**

1. `lib/data/datasources/order_remote_ds.dart` - Fix status update
2. `lib/data/datasources/product_upload_ds.dart` - NEW - Image upload
3. `lib/domain/entities/product/product.dart` - Enhance model
4. `lib/data/models/product/product_model.dart` - Update model
5. `lib/core/network/api_config.dart` - Add upload endpoints
6. `lib/presentation/products/screens/add_product_media_screen.dart` - Use upload API

---

**Last Updated**: 2026-01-12 14:40 IST
