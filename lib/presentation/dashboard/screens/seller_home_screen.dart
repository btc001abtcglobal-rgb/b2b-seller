import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../config/app_colors.dart';
import '../../../config/app_text_styles.dart';
import '../../../routes/route_names.dart';
import '../../analytics/providers/analytics_provider.dart';
import '../../auth/providers/auth_provider.dart';
import '../../leads/providers/lead_provider.dart';
import '../../products/providers/product_provider.dart';
import '../../../domain/entities/product/product.dart';
import '../../rfq/providers/rfq_provider.dart';
import '../../business_profile/providers/business_provider.dart';
import '../widgets/welcome_card.dart';
import '../widgets/stat_card.dart';
import '../widgets/lead_preview_list.dart';
import '../../leads/screens/create_lead_screen.dart';
import '../widgets/business_insight_card.dart';
import '../widgets/ai_assistant_card.dart';
import '../widgets/main_drawer.dart';
import '../../../core/network/api_config.dart';

class SellerHomeScreen extends StatefulWidget {
  const SellerHomeScreen({super.key});

  @override
  State<SellerHomeScreen> createState() => _SellerHomeScreenState();
}

class _SellerHomeScreenState extends State<SellerHomeScreen> {
  int _currentIndex = 0;
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _fetchData();
    });
  }

  Future<void> _fetchData() async {
    context.read<AnalyticsViewModel>().fetchDashboardSummary();
    context.read<ProductViewModel>().fetchProducts();
    context.read<LeadViewModel>().fetchLeads();
    context.read<RfqViewModel>().fetchRfqs();
    context.read<BusinessViewModel>().fetchProfile();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: const Color(0xFFF8FAFC),
      drawer: const MainDrawer(),
      floatingActionButton: _currentIndex == 2
          ? Padding(
              padding: const EdgeInsets.only(bottom: 100),
              child: FloatingActionButton(
                onPressed: () {
                  Navigator.pushNamed(context, RouteNames.addProductBasic);
                },
                backgroundColor: AppColors.primary,
                elevation: 6,
                child: const Icon(
                  Icons.add_rounded,
                  color: Colors.white,
                  size: 28,
                ),
              ),
            )
          : _currentIndex == 1
          ? Padding(
              padding: const EdgeInsets.only(bottom: 100),
              child: FloatingActionButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const CreateLeadScreen(),
                    ),
                  );
                },
                backgroundColor: AppColors.primary,
                elevation: 6,
                child: const Icon(
                  Icons.add_rounded,
                  color: Colors.white,
                  size: 28,
                ),
              ),
            )
          : null,
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      body: Stack(
        children: [
          Column(
            children: [
              _buildAppBar(),
              Expanded(child: _buildTabContent()),
            ],
          ),
          Positioned(
            left: 20,
            right: 20,
            bottom: 24,
            child: _buildFloatingNavBar(),
          ),
        ],
      ),
    );
  }

  // UNIFIED BLUE GRADIENT APPBAR FOR ALL TABS
  Widget _buildAppBar() {
    String title;
    String subtitle;
    List<Widget> actions;

    switch (_currentIndex) {
      case 1:
        title = 'Buyer Enquiries';
        subtitle = 'Manage your leads';
        actions = [
          _buildHeaderAction(
            Icons.search_rounded,
            () => Navigator.pushNamed(context, RouteNames.globalSearch),
          ),
          _buildHeaderAction(Icons.filter_list_rounded, () {}),
        ];
        break;
      case 2:
        title = 'Your Inventory';
        subtitle = 'Manage products';
        actions = [
          _buildHeaderAction(
            Icons.search_rounded,
            () => Navigator.pushNamed(context, RouteNames.globalSearch),
          ),
          _buildHeaderAction(
            Icons.inventory_outlined,
            () => Navigator.pushNamed(context, RouteNames.stockManagement),
          ),
          _buildHeaderAction(Icons.filter_list_rounded, () {
            showModalBottomSheet(
              context: context,
              builder: (context) => _buildFilterSheet(context),
            );
          }),
        ];
        break;
      case 3:
        title = 'Profile';
        subtitle = 'Manage your account';
        actions = [
          _buildHeaderAction(
            Icons.settings_outlined,
            () => Navigator.pushNamed(context, RouteNames.accountSettings),
          ),
        ];
        break;
      default:
        title = 'Dashboard';
        subtitle = 'Good Morning!';
        actions = [
          _buildHeaderAction(
            Icons.notifications_none_rounded,
            () => Navigator.pushNamed(context, RouteNames.notifications),
          ),
          _buildHeaderAction(
            Icons.chat_bubble_outline_rounded,
            () => Navigator.pushNamed(context, RouteNames.chatInbox),
          ),
        ];
    }

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.primary, const Color(0xFF1E40AF)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
          child: Row(
            children: [
              if (_currentIndex == 0)
                GestureDetector(
                  onTap: () => _scaffoldKey.currentState?.openDrawer(),
                  child: Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(
                      Icons.menu_rounded,
                      color: Colors.white,
                      size: 24,
                    ),
                  ),
                ),
              if (_currentIndex == 0) const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.w900,
                        height: 1.2,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.9),
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
              ...actions,
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeaderAction(IconData icon, VoidCallback onTap) {
    return Padding(
      padding: const EdgeInsets.only(left: 12),
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.2),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: Colors.white, size: 22),
        ),
      ),
    );
  }

  Widget _buildTabContent() {
    switch (_currentIndex) {
      case 1:
        return _buildLeadsTab();
      case 2:
        return _buildProductsTab();
      case 3:
        return _buildProfileTab();
      default:
        return _buildDashboardTab();
    }
  }

  Widget _buildDashboardTab() {
    return RefreshIndicator(
      onRefresh: _fetchData,
      color: AppColors.primary,
      child: Consumer2<AuthViewModel, BusinessViewModel>(
        builder: (context, authVm, businessVm, child) {
          final businessName =
              businessVm.business?.name ??
              authVm.user?.business?.businessName ??
              'Elite Seller';
          return SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 140),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                WelcomeCard(sellerName: businessName),
                const SizedBox(height: 24),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Quick Overview',
                      style: AppTextStyles.h2.copyWith(
                        fontWeight: FontWeight.w900,
                        fontSize: 18,
                      ),
                    ),
                    GestureDetector(
                      onTap: () => Navigator.pushNamed(
                        context,
                        RouteNames.analyticsDashboard,
                      ),
                      child: Text(
                        'View All',
                        style: AppTextStyles.bodySmall.copyWith(
                          color: AppColors.primary,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Consumer3<AnalyticsViewModel, ProductViewModel, LeadViewModel>(
                  builder: (context, analyticsVm, productVm, leadVm, child) {
                    final summary = analyticsVm.summary;
                    return Column(
                      children: [
                        GridView.count(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          crossAxisCount: 2,
                          crossAxisSpacing: 16,
                          mainAxisSpacing: 16,
                          childAspectRatio: 1.1,
                          children: [
                            StatCard(
                              title: 'Total Enquiries',
                              value: '${summary?.totalLeads ?? 0}',
                              icon: Icons.chat_bubble_rounded,
                              iconColor: AppColors.iconLeads,
                              bgColor: AppColors.iconBgLeads,
                              subtitle: 'Manage Leads',
                              onTap: () => setState(() => _currentIndex = 1),
                            ),
                            StatCard(
                              title: 'Profile Views',
                              value: '${summary?.profileViews ?? 0}',
                              icon: Icons.remove_red_eye_rounded,
                              iconColor: AppColors.iconViews,
                              bgColor: AppColors.iconBgViews,
                              subtitle: 'Audience Insight',
                            ),
                            StatCard(
                              title: 'New Orders',
                              value: '${summary?.totalOrders ?? 0}',
                              icon: Icons.shopping_bag_rounded,
                              iconColor: AppColors.iconSales,
                              bgColor: AppColors.iconBgSales,
                              subtitle: 'Check Orders',
                              onTap: () => Navigator.pushNamed(
                                context,
                                RouteNames.orderList,
                              ),
                            ),
                            StatCard(
                              title: 'Active Products',
                              value: '${productVm.products.length}',
                              icon: Icons.inventory_2_rounded,
                              iconColor: AppColors.primary,
                              bgColor: AppColors.primary.withValues(alpha: 0.1),
                              subtitle: 'Total listed',
                              onTap: () => setState(() => _currentIndex = 2),
                            ),
                          ],
                        ),
                        const SizedBox(height: 24),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Recent Leads',
                              style: AppTextStyles.h2.copyWith(
                                fontWeight: FontWeight.w900,
                                fontSize: 18,
                              ),
                            ),
                            GestureDetector(
                              onTap: () => setState(() => _currentIndex = 1),
                              child: Text(
                                'See All',
                                style: AppTextStyles.bodySmall.copyWith(
                                  color: AppColors.primary,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        LeadPreviewList(
                          leads: leadVm.leads.take(3).map((l) {
                            return {
                              'buyer_name': l.buyerName,
                              'requirement': l.requirement,
                              'time': l.createdAt != null
                                  ? 'Received ${_formatTime(l.createdAt!)}'
                                  : 'Recently Received',
                            };
                          }).toList(),
                        ),
                      ],
                    );
                  },
                ),
                const SizedBox(height: 24),
                const BusinessInsightCard(
                  insights: [
                    'Your product "PVC Pipes" got 28 views today',
                    'Buyers searched for "Cement Suppliers" near you',
                  ],
                ),
                const SizedBox(height: 24),
                const AiAssistantCard(
                  tips: [
                    {'tip': 'Add price to get more enquiries', 'detail': null},
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildLeadsTab() {
    return DefaultTabController(
      length: 3,
      child: Column(
        children: [
          Container(
            color: Colors.white,
            child: TabBar(
              indicatorColor: AppColors.primary,
              indicatorWeight: 3,
              labelColor: AppColors.primary,
              unselectedLabelColor: AppColors.textTertiary,
              labelStyle: const TextStyle(
                fontWeight: FontWeight.w900,
                fontSize: 14,
              ),
              tabs: const [
                Tab(text: 'NEW'),
                Tab(text: 'ACTIVE'),
                Tab(text: 'CLOSED'),
              ],
            ),
          ),
          Expanded(
            child: TabBarView(
              children: [
                _buildLeadList('New'),
                _buildLeadList('Active'),
                _buildLeadList('Closed'),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLeadList(String status) {
    return Consumer<LeadViewModel>(
      builder: (context, leadVm, child) {
        final leads = leadVm.leads;
        final filteredLeads = leads.where((l) {
          if (status == 'New') return l.status == 'New' || l.status == 'new';
          if (status == 'Active') {
            return l.status == 'Active' || l.status == 'active';
          }
          if (status == 'Closed') {
            return l.status == 'Closed' || l.status == 'closed';
          }
          return false;
        }).toList();

        if (leadVm.isLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (filteredLeads.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.mail_outline,
                  size: 64,
                  color: AppColors.textTertiary.withValues(alpha: 0.3),
                ),
                const SizedBox(height: 16),
                Text(
                  'No $status Leads yet',
                  style: TextStyle(
                    color: AppColors.textTertiary,
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.all(20),
          itemCount: filteredLeads.length,
          itemBuilder: (context, index) {
            final lead = filteredLeads[index];
            return Container(
              margin: const EdgeInsets.only(bottom: 16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                lead.buyerName,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w900,
                                  fontSize: 15,
                                ),
                              ),
                              Text(
                                lead.createdAt != null
                                    ? _formatTime(lead.createdAt!)
                                    : 'Recently',
                                style: TextStyle(
                                  color: AppColors.textTertiary,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ),
                        if (lead.priority == 'High' || lead.priority == 'high')
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.red.withValues(alpha: 0.1),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: const Row(
                              children: [
                                Icon(Icons.bolt, color: Colors.red, size: 14),
                                SizedBox(width: 4),
                                Text(
                                  'HOT',
                                  style: TextStyle(
                                    color: Colors.red,
                                    fontSize: 10,
                                    fontWeight: FontWeight.w900,
                                  ),
                                ),
                              ],
                            ),
                          ),
                      ],
                    ),
                    const Divider(height: 32),
                    Text(
                      'Requirement',
                      style: TextStyle(
                        color: AppColors.textTertiary,
                        fontSize: 12,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      lead.requirement,
                      style: const TextStyle(
                        fontWeight: FontWeight.w900,
                        fontSize: 15,
                      ),
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () => Navigator.pushNamed(
                        context,
                        RouteNames.leadDetail,
                        arguments: lead,
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        foregroundColor: Colors.white,
                        minimumSize: const Size(double.infinity, 44),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text(
                        'Connect Now',
                        style: TextStyle(fontWeight: FontWeight.w900),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildProductsTab() {
    return Consumer<ProductViewModel>(
      builder: (context, productVm, child) {
        final products = productVm.products;
        final activeProducts = products
            .where((p) => p.status == 'active')
            .toList();
        final draftProducts = products
            .where((p) => p.status == 'draft')
            .toList();
        final outOfStockProducts = products
            .where((p) => p.stockQuantity == 0)
            .toList(); // Simple logic

        return DefaultTabController(
          length: 3,
          child: Column(
            children: [
              Container(
                color: Colors.white,
                child: TabBar(
                  indicatorColor: AppColors.primary,
                  indicatorWeight: 3,
                  labelColor: AppColors.primary,
                  unselectedLabelColor: AppColors.textTertiary,
                  labelStyle: const TextStyle(
                    fontWeight: FontWeight.w900,
                    fontSize: 14,
                  ),
                  tabs: [
                    Tab(text: 'ACTIVE (${activeProducts.length})'),
                    Tab(text: 'DRAFTS (${draftProducts.length})'),
                    Tab(text: 'OUT OF STOCK'),
                  ],
                ),
              ),
              Expanded(
                child: TabBarView(
                  children: [
                    productVm.isLoading
                        ? const Center(child: CircularProgressIndicator())
                        : _buildProductList(activeProducts),
                    productVm.isLoading
                        ? const Center(child: CircularProgressIndicator())
                        : _buildProductList(draftProducts),
                    productVm.isLoading
                        ? const Center(child: CircularProgressIndicator())
                        : _buildProductList(outOfStockProducts),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildProductList(List<Product> products) {
    if (products.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.inventory_2_outlined,
              size: 64,
              color: AppColors.textTertiary.withValues(alpha: 0.3),
            ),
            const SizedBox(height: 16),
            const Text(
              'No products found',
              style: TextStyle(
                color: AppColors.textTertiary,
                fontSize: 16,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(20),
      itemCount: products.length,
      itemBuilder: (context, index) {
        final product = products[index];
        return Container(
          margin: const EdgeInsets.only(bottom: 16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.05),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: InkWell(
            onTap: () => Navigator.pushNamed(
              context,
              RouteNames.productDetail,
              arguments: product,
            ),
            borderRadius: BorderRadius.circular(20),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      color: AppColors.primary.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: product.images != null && product.images!.isNotEmpty
                        ? ClipRRect(
                            borderRadius: BorderRadius.circular(16),
                            child: Image.network(
                              () {
                                String url = product.images![0];
                                if (!url.startsWith('http') &&
                                    url.startsWith('/uploads/')) {
                                  final baseUri = Uri.parse(ApiConfig.baseUrl);
                                  return '${baseUri.origin}$url';
                                }
                                return url;
                              }(),
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) =>
                                  const Icon(
                                    Icons.image_not_supported_rounded,
                                    color: AppColors.primary,
                                    size: 32,
                                  ),
                            ),
                          )
                        : const Icon(
                            Icons.settings_suggest,
                            color: AppColors.primary,
                            size: 40,
                          ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color:
                                (product.status == 'active'
                                        ? AppColors.primary
                                        : (product.status == 'inactive'
                                              ? AppColors.error
                                              : AppColors.textTertiary))
                                    .withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            (product.status ?? 'Active').toUpperCase(),
                            style: TextStyle(
                              color: product.status == 'active'
                                  ? AppColors.primary
                                  : (product.status == 'inactive'
                                        ? AppColors.error
                                        : AppColors.textTertiary),
                              fontSize: 10,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          product.name,
                          style: const TextStyle(
                            fontWeight: FontWeight.w900,
                            fontSize: 16,
                          ),
                        ),
                        Text(
                          product.category ?? 'Uncategorized',
                          style: TextStyle(
                            color: AppColors.textTertiary,
                            fontSize: 12,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          '₹${product.price}',
                          style: TextStyle(
                            color: AppColors.primary,
                            fontWeight: FontWeight.w900,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Icon(
                    Icons.chevron_right,
                    color: AppColors.textTertiary,
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildProfileTab() {
    return Consumer<AuthViewModel>(
      builder: (context, authVm, child) {
        final user = authVm.user;
        final businessName = user?.business?.businessName ?? 'Elite Seller';
        final planName = 'Gold Plan Member'; // Placeholder for now

        return SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 140),
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [AppColors.primary, const Color(0xFF1E40AF)],
                  ),
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Column(
                  children: [
                    CircleAvatar(
                      radius: 40,
                      backgroundColor: Colors.white,
                      child: Icon(
                        Icons.business,
                        size: 40,
                        color: AppColors.primary,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      businessName,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.w900,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    Text(
                      planName,
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.9),
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              _buildProfileAction(
                Icons.person,
                'View Profile',
                () => Navigator.pushNamed(context, RouteNames.viewProfile),
              ),
              _buildProfileAction(
                Icons.edit,
                'Edit Profile',
                () => Navigator.pushNamed(context, RouteNames.editProfile),
              ),
              _buildProfileAction(
                Icons.verified,
                'Verification',
                () =>
                    Navigator.pushNamed(context, RouteNames.verificationStatus),
              ),
              _buildProfileAction(
                Icons.card_membership,
                'Subscription',
                () => Navigator.pushNamed(context, RouteNames.currentPlan),
              ),
              _buildProfileAction(
                Icons.settings,
                'Settings',
                () => Navigator.pushNamed(context, RouteNames.accountSettings),
              ),
              _buildProfileAction(Icons.logout_rounded, 'Logout', () async {
                final navigator = Navigator.of(context);
                final success = await authVm.logout();

                if (success) {
                  navigator.pushNamedAndRemoveUntil(
                    RouteNames.login,
                    (route) => false,
                  );
                }
              }),
            ],
          ),
        );
      },
    );
  }

  Widget _buildProfileAction(IconData icon, String title, VoidCallback onTap) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
          ),
        ],
      ),
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: AppColors.primary.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: AppColors.primary),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w900)),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: onTap,
      ),
    );
  }

  Widget _buildFloatingNavBar() {
    return Container(
      height: 72,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(36),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildNavItem(0, Icons.dashboard_rounded, 'Dashboard'),
          _buildNavItem(1, Icons.people_alt_rounded, 'Leads'),
          Transform.translate(
            offset: const Offset(0, -8),
            child: GestureDetector(
              onTap: () => Navigator.pushNamed(context, RouteNames.aiAssistant),
              child: Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [AppColors.primary, const Color(0xFF1E40AF)],
                  ),
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.primary.withValues(alpha: 0.4),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.auto_awesome_rounded, // AI/Sparkles icon
                  color: Colors.white,
                  size: 28,
                ),
              ),
            ),
          ),
          _buildNavItem(2, Icons.inventory_2_rounded, 'Products'),
          _buildNavItem(3, Icons.person_rounded, 'Profile'),
        ],
      ),
    );
  }

  Widget _buildNavItem(int index, IconData icon, String label) {
    final isSelected = _currentIndex == index;
    return GestureDetector(
      onTap: () => setState(() => _currentIndex = index),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              color: isSelected ? AppColors.primary : AppColors.textTertiary,
              size: 24,
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                color: isSelected ? AppColors.primary : AppColors.textTertiary,
                fontSize: 11,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _formatTime(DateTime time) {
    final diff = DateTime.now().difference(time);
    if (diff.inMinutes < 60) return '${diff.inMinutes}m ago';
    if (diff.inHours < 24) return '${diff.inHours}h ago';
    return '${diff.inDays}d ago';
  }

  Widget _buildFilterSheet(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Filter & Sort',
            style: AppTextStyles.h2.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 24),
          ListTile(
            leading: const Icon(Icons.sort_by_alpha, color: AppColors.primary),
            title: const Text('Name (A-Z)'),
            onTap: () => Navigator.pop(context),
          ),
          ListTile(
            leading: const Icon(Icons.date_range, color: AppColors.primary),
            title: const Text('Newest First'),
            onTap: () => Navigator.pop(context),
          ),
          ListTile(
            leading: const Icon(Icons.star_outline, color: AppColors.primary),
            title: const Text('Top Rated'),
            onTap: () => Navigator.pop(context),
          ),
        ],
      ),
    );
  }
}
