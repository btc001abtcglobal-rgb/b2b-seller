import 'dart:io';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../config/app_colors.dart';
import '../../../config/app_text_styles.dart';
import '../../common/widgets/image_picker_widget.dart';
import '../providers/business_provider.dart';

class UploadLogoBannerScreen extends StatefulWidget {
  const UploadLogoBannerScreen({super.key});

  @override
  State<UploadLogoBannerScreen> createState() => _UploadLogoBannerScreenState();
}

class _UploadLogoBannerScreenState extends State<UploadLogoBannerScreen> {
  File? _logoFile;
  File? _bannerFile;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.textPrimary),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Logo & Banner',
          style: AppTextStyles.h2.copyWith(fontWeight: FontWeight.w900),
        ),
        centerTitle: true,
      ),
      body: Consumer<BusinessViewModel>(
        builder: (context, viewModel, child) {
          return SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (viewModel.isLoading) const LinearProgressIndicator(),
                Text(
                  'Upload Images',
                  style: AppTextStyles.h1.copyWith(
                    fontSize: 28,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Make your profile stand out with professional images.',
                  style: AppTextStyles.bodyMedium.copyWith(
                    color: AppColors.textTertiary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 32),
                ImagePickerWidget(
                  label: 'Business Logo',
                  height: 200,
                  isRequired: true,
                  onImageSelected: (file) => setState(() => _logoFile = file),
                ),
                const SizedBox(height: 12),
                _buildGuideline('Square format (1:1 ratio)', Icons.crop_square),
                _buildGuideline(
                  'Recommended: 512x512 pixels',
                  Icons.photo_size_select_large,
                ),
                _buildGuideline('Max size: 2MB', Icons.file_present),
                const SizedBox(height: 32),
                ImagePickerWidget(
                  label: 'Banner Image',
                  height: 180,
                  aspectRatio: 16 / 9,
                  onImageSelected: (file) => setState(() => _bannerFile = file),
                ),
                const SizedBox(height: 12),
                _buildGuideline('Wide format (16:9 ratio)', Icons.crop_16_9),
                _buildGuideline(
                  'Recommended: 1920x1080 pixels',
                  Icons.photo_size_select_large,
                ),
                _buildGuideline('Max size: 5MB', Icons.file_present),
                const SizedBox(height: 40),
              ],
            ),
          );
        },
      ),
      bottomNavigationBar: Consumer<BusinessViewModel>(
        builder: (context, viewModel, child) => _buildBottomBar(viewModel),
      ),
    );
  }

  Widget _buildGuideline(String text, IconData icon) {
    return Padding(
      padding: const EdgeInsets.only(top: 6),
      child: Row(
        children: [
          Icon(icon, size: 16, color: AppColors.textTertiary),
          const SizedBox(width: 8),
          Text(
            text,
            style: AppTextStyles.bodySmall.copyWith(
              color: AppColors.textTertiary,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomBar(BusinessViewModel viewModel) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: SizedBox(
        width: double.infinity,
        child: ElevatedButton(
          onPressed:
              viewModel.isLoading || (_logoFile == null && _bannerFile == null)
              ? null
              : () => _uploadImages(viewModel),
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primary,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 18),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            elevation: 8,
            shadowColor: AppColors.primary.withValues(alpha: 0.3),
            disabledBackgroundColor: AppColors.textTertiary,
          ),
          child: Text(
            viewModel.isLoading ? 'Uploading...' : 'Upload Images',
            style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 16),
          ),
        ),
      ),
    );
  }

  Future<void> _uploadImages(BusinessViewModel viewModel) async {
    bool logoSuccess = true;
    bool bannerSuccess = true;

    if (_logoFile != null) {
      final url = await viewModel.uploadLogo(_logoFile!.path);
      logoSuccess = url != null;
    }
    if (_bannerFile != null) {
      final url = await viewModel.uploadBanner(_bannerFile!.path);
      bannerSuccess = url != null;
    }

    if (logoSuccess && bannerSuccess && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Images uploaded successfully!'),
          backgroundColor: AppColors.success,
        ),
      );
      Navigator.pop(context);
    } else if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Upload failed: ${viewModel.error}'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }
}
