import 'package:flutter/material.dart';
import '../../../config/app_colors.dart';
import '../../../config/app_text_styles.dart';
import '../../../routes/route_names.dart';
import '../widgets/welcome_card.dart';
import '../widgets/stat_card.dart';
import '../widgets/lead_preview_list.dart';
import '../widgets/business_insight_card.dart';
import '../widgets/ai_assistant_card.dart';
import '../widgets/main_drawer.dart';

class SellerHomeScreen extends StatefulWidget {
  const SellerHomeScreen({super.key});

  @override
  State<SellerHomeScreen> createState() => _SellerHomeScreenState();
}

class _SellerHomeScreenState extends State<SellerHomeScreen> {
  int _currentIndex = 0;
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: const Color(0xFFF8FAFC),
      drawer: const MainDrawer(),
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
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 140),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const WelcomeCard(sellerName: 'Elite Seller'),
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
                onTap: () =>
                    Navigator.pushNamed(context, RouteNames.analyticsDashboard),
                child: Text(
                  'View All',
                  style: AppTextStyles.bodySmall.copyWith(
                    color: AppColors.primary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 2,
            mainAxisSpacing: 16,
            crossAxisSpacing: 16,
            childAspectRatio: 1.15,
            children: [
              StatCard(
                title: 'Add Product',
                value: '',
                icon: Icons.add_box_rounded,
                iconColor: AppColors.primary,
                bgColor: AppColors.primary.withValues(alpha: 0.1),
                subtitle: 'Listing is free',
                isAction: true,
                onTap: () =>
                    Navigator.pushNamed(context, RouteNames.addProductBasic),
              ),
              StatCard(
                title: 'New Enquiries',
                value: '3',
                icon: Icons.mail_rounded,
                iconColor: AppColors.iconLeads,
                bgColor: AppColors.iconBgLeads,
                subtitle: '📨 New Leads',
                isAction: false,
                onTap: () => Navigator.pushNamed(context, RouteNames.leadList),
              ),
              StatCard(
                title: 'Total Products',
                value: '12',
                icon: Icons.inventory_2_rounded,
                iconColor: AppColors.iconSales,
                bgColor: AppColors.iconBgSales,
                subtitle: '📦 Listed',
                isAction: false,
                onTap: () =>
                    Navigator.pushNamed(context, RouteNames.productList),
              ),
              StatCard(
                title: 'Active Orders',
                value: '5',
                icon: Icons.local_shipping_rounded,
                iconColor: AppColors.iconOrders,
                bgColor: AppColors.iconBgOrders,
                subtitle: '🚚 In Transit',
                isAction: false,
                onTap: () => Navigator.pushNamed(context, RouteNames.orderList),
              ),
            ],
          ),
          const SizedBox(height: 24),
          LeadPreviewList(
            leads: const [
              {
                'buyer_name': 'Ramesh Kumar',
                'requirement': 'Looking for PVC pipes – 500 units',
                'time': 'Received 2 hrs ago',
              },
            ],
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
    final leads = [
      {
        'buyer': 'Rahul Khanna',
        'product': 'Precision Lathe',
        'qty': '5 Units',
        'time': '2 mins ago',
        'status': 'New',
        'hot': true,
      },
      {
        'buyer': 'Sneha Enterprises',
        'product': 'Copper Wire Spools',
        'qty': '50 Units',
        'time': '3 hrs ago',
        'status': 'New',
        'hot': true,
      },
      {
        'buyer': 'Amit Malhotra',
        'product': 'Industrial PVC Pipes',
        'qty': '1000 Meters',
        'time': '45 mins ago',
        'status': 'Active',
        'hot': false,
      },
      {
        'buyer': 'Vikram Singh',
        'product': 'Steel Bearings',
        'qty': '500 Pcs',
        'time': 'Yesterday',
        'status': 'Closed',
        'hot': false,
      },
    ].where((l) => l['status'] == status).toList();

    if (leads.isEmpty) {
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
              'No $status Enquiries',
              style: AppTextStyles.bodyMedium.copyWith(
                color: AppColors.textTertiary,
              ),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(20),
      itemCount: leads.length,
      itemBuilder: (context, index) {
        final lead = leads[index];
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
              RouteNames.leadDetail,
              arguments: lead,
            ),
            borderRadius: BorderRadius.circular(20),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      CircleAvatar(
                        backgroundColor: AppColors.primary.withValues(
                          alpha: 0.1,
                        ),
                        child: Text(
                          (lead['buyer'] as String)[0],
                          style: TextStyle(
                            color: AppColors.primary,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              lead['buyer'] as String,
                              style: const TextStyle(
                                fontWeight: FontWeight.w900,
                                fontSize: 15,
                              ),
                            ),
                            Text(
                              lead['time'] as String,
                              style: TextStyle(
                                color: AppColors.textTertiary,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                      if (lead['hot'] as bool)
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
                    'Interest in ${lead['product']}',
                    style: TextStyle(
                      color: AppColors.textTertiary,
                      fontSize: 12,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Requirement: ${lead['qty']}',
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
          ),
        );
      },
    );
  }

  Widget _buildProductsTab() {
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
                Tab(text: 'ACTIVE (12)'),
                Tab(text: 'DRAFTS (2)'),
                Tab(text: 'OUT OF STOCK'),
              ],
            ),
          ),
          Expanded(child: _buildProductList()),
        ],
      ),
    );
  }

  Widget _buildProductList() {
    final products = [
      {
        'name': 'Sri Machinery Lathe Model-X',
        'category': 'Industrial Machinery',
        'price': '₹45,000',
        'stock': '12 Units',
      },
      {
        'name': 'CNC Precision Grinder',
        'category': 'Machine Tools',
        'price': '₹1,20,000',
        'stock': '8 Units',
      },
    ];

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
              RouteNames.productStatus,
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
                    child: Icon(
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
                            color: AppColors.primary.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            'Active',
                            style: TextStyle(
                              color: AppColors.primary,
                              fontSize: 10,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          product['name'] as String,
                          style: const TextStyle(
                            fontWeight: FontWeight.w900,
                            fontSize: 15,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          product['category'] as String,
                          style: TextStyle(
                            color: AppColors.textTertiary,
                            fontSize: 12,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          product['price'] as String,
                          style: TextStyle(
                            color: AppColors.primary,
                            fontSize: 18,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ],
                    ),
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
                const Text(
                  'Elite Seller',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                Text(
                  'Gold Plan Member',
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
            () => Navigator.pushNamed(context, RouteNames.verificationStatus),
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
        ],
      ),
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
              onTap: () =>
                  Navigator.pushNamed(context, RouteNames.addProductBasic),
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
                  Icons.add_rounded,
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
