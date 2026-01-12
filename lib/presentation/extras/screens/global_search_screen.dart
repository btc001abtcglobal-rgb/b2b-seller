import 'package:flutter/material.dart';
import '../../../config/app_colors.dart';
import '../../../config/app_text_styles.dart';
import '../../../routes/route_names.dart';

class GlobalSearchScreen extends StatefulWidget {
  const GlobalSearchScreen({super.key});

  @override
  State<GlobalSearchScreen> createState() => _GlobalSearchScreenState();
}

class _GlobalSearchScreenState extends State<GlobalSearchScreen> {
  final _searchController = TextEditingController();
  bool _isSearching = false;

  final List<String> _recentSearches = [
    'Heavy Duty Lathe Machine',
    'CNC Milling',
    'Amit Buyer',
  ];

  final Map<String, List<Map<String, String>>> _searchResults = {
    'Products': [
      {'name': 'Heavy Duty Lathe Machine', 'subtitle': '₹6,50,000'},
      {'name': 'CNC Milling Machine', 'subtitle': '₹8,20,000'},
    ],
    'Leads': [
      {'name': 'Amit Buyer', 'subtitle': 'Mumbai, Maharashtra'},
      {'name': 'Raj Industries', 'subtitle': 'Delhi, NCR'},
    ],
    'Buyers': [
      {'name': 'ABC Manufacturing', 'subtitle': '15 enquiries'},
    ],
  };

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.textPrimary),
          onPressed: () => Navigator.pop(context),
        ),
        title: TextField(
          controller: _searchController,
          autofocus: true,
          decoration: InputDecoration(
            hintText: 'Search products, leads, buyers...',
            border: InputBorder.none,
            hintStyle: TextStyle(color: AppColors.textTertiary),
          ),
          onChanged: (value) {
            setState(() {
              _isSearching = value.isNotEmpty;
            });
          },
        ),
        actions: [
          if (_searchController.text.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.clear),
              onPressed: () {
                _searchController.clear();
                setState(() => _isSearching = false);
              },
            ),
        ],
      ),
      body: _isSearching ? _buildSearchResults() : _buildRecentSearches(),
    );
  }

  Widget _buildRecentSearches() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Recent Searches',
                style: AppTextStyles.h3.copyWith(fontWeight: FontWeight.w900),
              ),
              TextButton(
                onPressed: () {
                  setState(() => _recentSearches.clear());
                },
                child: const Text('Clear All'),
              ),
            ],
          ),
          const SizedBox(height: 16),
          ..._recentSearches.map((search) => _buildRecentSearchItem(search)),
        ],
      ),
    );
  }

  Widget _buildRecentSearchItem(String search) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: const Icon(Icons.history, color: AppColors.textTertiary),
        title: Text(search),
        trailing: IconButton(
          icon: const Icon(Icons.close, size: 20),
          onPressed: () {
            setState(() {
              _recentSearches.remove(search);
            });
          },
        ),
        onTap: () {
          _searchController.text = search;
          setState(() => _isSearching = true);
        },
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        tileColor: Colors.white,
      ),
    );
  }

  Widget _buildSearchResults() {
    if (_searchController.text.isEmpty) {
      return const SizedBox();
    }

    return ListView(
      padding: const EdgeInsets.all(24),
      children: _searchResults.entries.map((entry) {
        return _buildResultCategory(entry.key, entry.value);
      }).toList(),
    );
  }

  Widget _buildResultCategory(
    String category,
    List<Map<String, String>> results,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 4, bottom: 12),
          child: Text(
            category,
            style: AppTextStyles.bodySmall.copyWith(
              color: AppColors.textSecondary,
              fontWeight: FontWeight.w900,
              fontSize: 12,
            ),
          ),
        ),
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: AppColors.softShadow,
          ),
          child: Column(
            children: results.asMap().entries.map((entry) {
              final index = entry.key;
              final result = entry.value;
              return Column(
                children: [
                  ListTile(
                    leading: Icon(
                      _getCategoryIcon(category),
                      color: AppColors.primary,
                    ),
                    title: Text(
                      result['name']!,
                      style: AppTextStyles.bodyMedium.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    subtitle: Text(
                      result['subtitle']!,
                      style: AppTextStyles.bodySmall.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                    trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                    onTap: () {
                      if (category == 'Products') {
                        Navigator.pushNamed(context, RouteNames.productPreview);
                      } else if (category == 'Leads' || category == 'Buyers') {
                        Navigator.pushNamed(context, RouteNames.leadDetail);
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('Opening ${result['name']}...'),
                          ),
                        );
                      }
                    },
                  ),
                  if (index < results.length - 1) const Divider(height: 1),
                ],
              );
            }).toList(),
          ),
        ),
        const SizedBox(height: 24),
      ],
    );
  }

  IconData _getCategoryIcon(String category) {
    switch (category) {
      case 'Products':
        return Icons.inventory;
      case 'Leads':
        return Icons.people;
      case 'Buyers':
        return Icons.business;
      default:
        return Icons.search;
    }
  }
}
