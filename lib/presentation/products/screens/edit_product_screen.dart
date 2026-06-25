import 'dart:io';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:image_picker/image_picker.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../config/app_colors.dart';
import '../../../config/app_text_styles.dart';
import '../../../domain/entities/product/product.dart';
import '../providers/product_provider.dart';
import '../../../core/network/api_config.dart';

class EditProductScreen extends StatefulWidget {
  final Product product;
  const EditProductScreen({super.key, required this.product});

  @override
  State<EditProductScreen> createState() => _EditProductScreenState();
}

class _EditProductScreenState extends State<EditProductScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final _formKey = GlobalKey<FormState>();

  // Basic Info
  late TextEditingController _nameCtrl;
  late TextEditingController _skuCtrl;
  late TextEditingController _descCtrl;
  late TextEditingController _brandCtrl;
  late TextEditingController _manufacturerCtrl;
  String _selectedCategory = '';

  // Pricing & Stock
  late TextEditingController _priceCtrl;
  late TextEditingController _moqCtrl;
  late TextEditingController _stockCtrl;
  late TextEditingController _shippingCtrl;
  late TextEditingController _warrantyCtrl;

  // Media
  List<String> _images = [];
  bool _isUploadingImage = false;

  // Specs
  final Map<String, String> _specs = {};
  late TextEditingController _specKeyCtrl;
  late TextEditingController _specValCtrl;
  List<String> _features = [];
  late TextEditingController _featureCtrl;
  List<String> _tags = [];
  late TextEditingController _tagCtrl;

  // Status
  bool _isActive = true;

  bool _isSaving = false;

  final List<String> _categories = [
    'Industrial Machinery',
    'Machine Tools',
    'Power Tools',
    'Safety Gear',
    'Electronics',
    'Construction Materials',
    'Chemicals',
    'Textiles',
    'Other',
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);

    final p = widget.product;
    _nameCtrl = TextEditingController(text: p.name);
    _skuCtrl = TextEditingController(text: p.sku ?? '');
    _descCtrl = TextEditingController(text: p.description ?? '');
    _brandCtrl = TextEditingController(text: p.brand ?? '');
    _manufacturerCtrl = TextEditingController(text: p.manufacturer ?? '');
    _selectedCategory = p.category ?? 'Other';
    if (!_categories.contains(_selectedCategory)) {
      _categories.add(_selectedCategory);
    }

    _priceCtrl = TextEditingController(text: p.price.toString());
    _moqCtrl = TextEditingController(text: p.moq.toString());
    _stockCtrl = TextEditingController(text: p.stockQuantity.toString());
    _shippingCtrl = TextEditingController(text: p.shippingInfo ?? '');
    _warrantyCtrl = TextEditingController(text: p.warrantyInfo ?? '');

    _images = List.from(p.images ?? []);

    // Specs map
    if (p.specifications != null) {
      p.specifications!.forEach((key, value) {
        _specs[key] = value.toString();
      });
    }

    _specKeyCtrl = TextEditingController();
    _specValCtrl = TextEditingController();

    _features = List.from(p.features);
    _featureCtrl = TextEditingController();

    _tags = List.from(p.tags);
    _tagCtrl = TextEditingController();

    _isActive = p.status == 'active';
  }

  @override
  void dispose() {
    _tabController.dispose();
    _nameCtrl.dispose();
    _skuCtrl.dispose();
    _descCtrl.dispose();
    _brandCtrl.dispose();
    _manufacturerCtrl.dispose();
    _priceCtrl.dispose();
    _moqCtrl.dispose();
    _stockCtrl.dispose();
    _shippingCtrl.dispose();
    _warrantyCtrl.dispose();
    _specKeyCtrl.dispose();
    _specValCtrl.dispose();
    _featureCtrl.dispose();
    _tagCtrl.dispose();
    super.dispose();
  }

  Future<void> _saveProduct() async {
    if (!_formKey.currentState!.validate()) return;

    if (_images.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('At least 1 image is required')),
      );
      _tabController.animateTo(1);
      return;
    }

    setState(() => _isSaving = true);

    try {
      final updatedProduct = Product(
        id: widget.product.id,
        name: _nameCtrl.text.trim(),
        sku: _skuCtrl.text.trim().isEmpty ? null : _skuCtrl.text.trim(),
        price: double.tryParse(_priceCtrl.text) ?? 0,
        moq: int.tryParse(_moqCtrl.text) ?? 1,
        stockQuantity: int.tryParse(_stockCtrl.text) ?? 0,
        category: _selectedCategory,
        description: _descCtrl.text.trim(),
        brand: _brandCtrl.text.trim().isEmpty ? null : _brandCtrl.text.trim(),
        manufacturer: _manufacturerCtrl.text.trim().isEmpty
            ? null
            : _manufacturerCtrl.text.trim(),
        images: _images,
        specifications: _specs,
        features: _features,
        tags: _tags,
        status: _isActive ? 'active' : 'inactive',
        shippingInfo: _shippingCtrl.text.trim().isEmpty
            ? null
            : _shippingCtrl.text.trim(),
        warrantyInfo: _warrantyCtrl.text.trim().isEmpty
            ? null
            : _warrantyCtrl.text.trim(),
      );

      final result = await context.read<ProductViewModel>().updateProduct(
        widget.product.id!,
        updatedProduct,
      );

      if (mounted) {
        setState(() => _isSaving = false);
        if (result != null) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Product updated successfully'),
              backgroundColor: Colors.green,
            ),
          );
          Navigator.pop(context, result);
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Failed to update product'),
              backgroundColor: Colors.red,
            ),
          );
        }
      }
    } catch (e) {
      if (mounted) {
        setState(() => _isSaving = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: $e'), backgroundColor: Colors.red),
        );
      }
    }
  }

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 80,
    );

    if (pickedFile != null) {
      setState(() => _isUploadingImage = true);

      if (!mounted) return;
      final url = await context.read<ProductViewModel>().uploadImage(
        File(pickedFile.path),
      );

      if (mounted) {
        setState(() => _isUploadingImage = false);
        if (url != null) {
          setState(() => _images.add(url));
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Failed to upload image')),
          );
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        title: Text(
          'Edit Product',
          style: AppTextStyles.h2.copyWith(fontWeight: FontWeight.w900),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close_rounded, color: AppColors.textPrimary),
          onPressed: () => Navigator.pop(context),
        ),
        bottom: TabBar(
          controller: _tabController,
          labelColor: AppColors.primary,
          unselectedLabelColor: AppColors.textTertiary,
          labelStyle: const TextStyle(fontWeight: FontWeight.w700),
          indicatorColor: AppColors.primary,
          isScrollable: true,
          tabs: const [
            Tab(text: 'Basic Info'),
            Tab(text: 'Media'),
            Tab(text: 'Pricing & Stock'),
            Tab(text: 'Specs & More'),
          ],
        ),
        actions: [
          if (_isSaving)
            const Center(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(strokeWidth: 2),
                ),
              ),
            )
          else
            TextButton(
              onPressed: _saveProduct,
              child: const Text(
                'SAVE',
                style: TextStyle(fontWeight: FontWeight.w900, fontSize: 16),
              ),
            ),
        ],
      ),
      body: Form(
        key: _formKey,
        child: TabBarView(
          controller: _tabController,
          children: [
            _buildBasicTab(),
            _buildMediaTab(),
            _buildPricingTab(),
            _buildSpecsTab(),
          ],
        ),
      ),
    );
  }

  Widget _buildBasicTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        children: [
          _buildTextField(
            'Product Name *',
            _nameCtrl,
            required: true,
            icon: Icons.inventory_2_outlined,
          ),
          const SizedBox(height: 16),
          _buildTextField('SKU', _skuCtrl, icon: Icons.qr_code),
          const SizedBox(height: 16),
          DropdownButtonFormField<String>(
            initialValue: _selectedCategory,
            decoration: _inputDecoration('Category *', Icons.category_outlined),
            items: _categories
                .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                .toList(),
            onChanged: (val) => setState(() => _selectedCategory = val!),
          ),
          const SizedBox(height: 16),
          _buildTextField(
            'Brand',
            _brandCtrl,
            icon: Icons.branding_watermark_outlined,
          ),
          const SizedBox(height: 16),
          _buildTextField(
            'Manufacturer',
            _manufacturerCtrl,
            icon: Icons.factory_outlined,
          ),
          const SizedBox(height: 16),
          _buildTextField('Description', _descCtrl, maxLines: 5),
          const SizedBox(height: 16),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text(
              'Active Status',
              style: TextStyle(fontWeight: FontWeight.w700),
            ),
            subtitle: const Text('Make product visible to buyers'),
            value: _isActive,
            onChanged: (val) => setState(() => _isActive = val),
            activeThumbColor: AppColors.primary,
          ),
        ],
      ),
    );
  }

  Widget _buildMediaTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Product Images',
            style: AppTextStyles.h3.copyWith(fontWeight: FontWeight.w900),
          ),
          const SizedBox(height: 8),
          const Text(
            'Add or remove images. First image is used as the main cover.',
            style: TextStyle(color: AppColors.textTertiary),
          ),
          const SizedBox(height: 24),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
            ),
            itemCount: _images.length + 1,
            itemBuilder: (context, index) {
              if (index == _images.length) {
                return GestureDetector(
                  onTap: _isUploadingImage ? null : _pickImage,
                  child: Container(
                    decoration: BoxDecoration(
                      color: const Color(0xFFF1F5F9),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: const Color(0xFFE2E8F0)),
                    ),
                    child: _isUploadingImage
                        ? const Center(child: CircularProgressIndicator())
                        : Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(
                                Icons.add_photo_alternate_outlined,
                                color: AppColors.primary,
                              ),
                              const SizedBox(height: 4),
                              Text(
                                'Add',
                                style: TextStyle(
                                  color: AppColors.primary,
                                  fontWeight: FontWeight.w700,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                  ),
                );
              }
              final url = _images[index];
              return Stack(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: const Color(0xFFE2E8F0)),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: CachedNetworkImage(
                        imageUrl:
                            !url.startsWith('http') &&
                                url.startsWith('/uploads/')
                            ? '${Uri.parse(ApiConfig.baseUrl).origin}$url'
                            : url,
                        fit: BoxFit.cover,
                        width: double.infinity,
                        height: double.infinity,
                        placeholder: (context, url) =>
                            const Center(child: CircularProgressIndicator()),
                        errorWidget: (context, url, error) =>
                            const Icon(Icons.error),
                      ),
                    ),
                  ),
                  Positioned(
                    top: 4,
                    right: 4,
                    child: GestureDetector(
                      onTap: () => setState(() => _images.removeAt(index)),
                      child: Container(
                        padding: const EdgeInsets.all(4),
                        decoration: const BoxDecoration(
                          color: Colors.red,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.close,
                          color: Colors.white,
                          size: 12,
                        ),
                      ),
                    ),
                  ),
                  if (index == 0)
                    Positioned(
                      top: 4,
                      left: 4,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.primary,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: const Text(
                          'MAIN',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildPricingTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: _buildTextField(
                  'Price *',
                  _priceCtrl,
                  required: true,
                  isNumber: true,
                  prefix: '₹',
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: _buildTextField(
                  'MOQ *',
                  _moqCtrl,
                  required: true,
                  isNumber: true,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          _buildTextField(
            'Stock Quantity *',
            _stockCtrl,
            required: true,
            isNumber: true,
            icon: Icons.inventory,
          ),
          const SizedBox(height: 32),
          Text(
            'Shipping & Warranty',
            style: AppTextStyles.h3.copyWith(fontWeight: FontWeight.w900),
          ),
          const SizedBox(height: 16),
          _buildTextField(
            'Shipping Info',
            _shippingCtrl,
            icon: Icons.local_shipping_outlined,
          ),
          const SizedBox(height: 16),
          _buildTextField(
            'Warranty Info',
            _warrantyCtrl,
            icon: Icons.verified_user_outlined,
          ),
        ],
      ),
    );
  }

  Widget _buildSpecsTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Features
          Text(
            'Key Features',
            style: AppTextStyles.h3.copyWith(fontWeight: FontWeight.w900),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _featureCtrl,
                  decoration: _inputDecoration(
                    'Add Feature',
                    Icons.star_outline,
                  ),
                  onSubmitted: (val) => _addFeature(),
                ),
              ),
              const SizedBox(width: 8),
              IconButton(
                onPressed: _addFeature,
                icon: const Icon(Icons.add_circle, color: AppColors.primary),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: _features
                .map(
                  (f) => Chip(
                    label: Text(f),
                    onDeleted: () => setState(() => _features.remove(f)),
                    backgroundColor: Colors.white,
                    side: const BorderSide(color: Color(0xFFE2E8F0)),
                  ),
                )
                .toList(),
          ),
          const Divider(height: 32),

          // Specs
          Text(
            'Technical Specifications',
            style: AppTextStyles.h3.copyWith(fontWeight: FontWeight.w900),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _specKeyCtrl,
                  decoration: _inputDecoration('Key (e.g. Color)', null),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: TextField(
                  controller: _specValCtrl,
                  decoration: _inputDecoration('Value (e.g. Red)', null),
                ),
              ),
              IconButton(
                onPressed: _addSpec,
                icon: const Icon(Icons.add_circle, color: AppColors.primary),
              ),
            ],
          ),
          const SizedBox(height: 16),
          ...(_specs.entries
              .map(
                (e) => Container(
                  margin: const EdgeInsets.only(bottom: 8),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: const Color(0xFFF1F5F9)),
                  ),
                  child: Row(
                    children: [
                      Text(
                        e.key,
                        style: const TextStyle(
                          fontWeight: FontWeight.w700,
                          color: AppColors.textSecondary,
                        ),
                      ),
                      const Text(': '),
                      Expanded(child: Text(e.value)),
                      IconButton(
                        icon: const Icon(
                          Icons.close,
                          size: 16,
                          color: Colors.red,
                        ),
                        onPressed: () => setState(() => _specs.remove(e.key)),
                      ),
                    ],
                  ),
                ),
              )
              .toList()),
          const Divider(height: 32),

          // Tags
          Text(
            'Tags',
            style: AppTextStyles.h3.copyWith(fontWeight: FontWeight.w900),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _tagCtrl,
                  decoration: _inputDecoration('Add Tag', Icons.tag),
                  onSubmitted: (val) => _addTag(),
                ),
              ),
              const SizedBox(width: 8),
              IconButton(
                onPressed: _addTag,
                icon: const Icon(Icons.add_circle, color: AppColors.primary),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: _tags
                .map(
                  (t) => Chip(
                    label: Text(t),
                    onDeleted: () => setState(() => _tags.remove(t)),
                    backgroundColor: AppColors.iconBgLeads,
                  ),
                )
                .toList(),
          ),
        ],
      ),
    );
  }

  void _addFeature() {
    final val = _featureCtrl.text.trim();
    if (val.isNotEmpty && !_features.contains(val)) {
      setState(() => _features.add(val));
      _featureCtrl.clear();
    }
  }

  void _addTag() {
    final val = _tagCtrl.text.trim();
    if (val.isNotEmpty && !_tags.contains(val)) {
      setState(() => _tags.add(val));
      _tagCtrl.clear();
    }
  }

  void _addSpec() {
    final k = _specKeyCtrl.text.trim();
    final v = _specValCtrl.text.trim();
    if (k.isNotEmpty && v.isNotEmpty) {
      setState(() => _specs[k] = v);
      _specKeyCtrl.clear();
      _specValCtrl.clear();
    }
  }

  Widget _buildTextField(
    String label,
    TextEditingController controller, {
    bool required = false,
    bool isNumber = false,
    String? prefix,
    IconData? icon,
    int maxLines = 1,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: isNumber ? TextInputType.number : TextInputType.text,
      maxLines: maxLines,
      validator: required
          ? (val) => val?.isEmpty ?? true ? '$label is required' : null
          : null,
      decoration: _inputDecoration(label, icon, prefix: prefix),
    );
  }

  InputDecoration _inputDecoration(
    String label,
    IconData? icon, {
    String? prefix,
  }) {
    return InputDecoration(
      labelText: label,
      prefixText: prefix,
      prefixIcon: icon != null
          ? Icon(icon, color: AppColors.textTertiary)
          : null,
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
      ),
    );
  }
}
