import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:omabhinay_finance/features/home/bloc/home_bloc.dart';
import 'package:omabhinay_finance/features/home/bloc/home_event.dart';
import 'package:omabhinay_finance/features/home/bloc/home_state.dart';

class HomePageScreen extends StatefulWidget {
  const HomePageScreen({super.key});

  @override
  State<HomePageScreen> createState() => _HomePageScreenState();
}

class _HomePageScreenState extends State<HomePageScreen> {
  late List<Map<String, dynamic>> categories;

  @override
  void initState() {
    super.initState();
    _initializeCategories();
    // Fetch home data when the screen initializes
    context.read<HomeBloc>().add(FetchHomeDataEvent());
  }

  void _initializeCategories() {
    categories = [
      {
        'imagePath': 'assets/cat_icon/earning.png',
        'label': 'Properties Investments',
        'color': const Color(0xFF795548),
        'iconPadding': 8,
        'iconWidth': 40.0,
        'iconHeight': 40.0,
        'url': 'https://invportal.omabhinayconstruction.in/',
        'isWebview': true,
      },
      {
        'imagePath': 'assets/cat_icon/earning1.png',
        'label': 'UPI & Money\nTransfer',
        'color': const Color(0xFF1ABC9C),
        'iconPadding': 8,
        'iconWidth': 32.0,
        'iconHeight': 32.0,
        'isWebview': false,
      },
      {
        'imagePath': 'assets/cat_icon/recharge.png',
        'label': 'Mobile Prepaid',
        'color': const Color(0xFF4F6EF7),
        'iconPadding': 8,
        'iconWidth': 38.0,
        'iconHeight': 38.0,
        'isWebview': false,
      },
      {
        'imagePath': 'assets/cat_icon/mobile-banking.png',
        'label': 'Mobile Postpaid',
        'color': const Color(0xFF00C9B7),
        'iconPadding': 8,
        'iconWidth': 36.0,
        'iconHeight': 36.0,
        'isWebview': false,
      },
      {
        'imagePath': 'assets/cat_icon/electricity_bill.png',
        'label': 'Electricity\nBill Payment',
        'color': const Color(0xFFF39C12),
        'iconPadding': 8,
        'iconWidth': 42.0,
        'iconHeight': 42.0,
        'isWebview': false,
      },
      {
        'imagePath': 'assets/cat_icon/payment.png',
        'label': 'Credit Card\nBill Payment',
        'color': const Color(0xFFE74C3C),
        'iconPadding': 8,
        'iconWidth': 34.0,
        'iconHeight': 34.0,
        'isWebview': false,
      },
      {
        'imagePath': 'assets/cat_icon/DTH_Recharge.png',
        'label': 'DTH Recharge',
        'color': const Color(0xFF9B59B6),
        'iconPadding': 8,
        'iconWidth': 39.0,
        'iconHeight': 39.0,
        'isWebview': false,
      },
      {
        'imagePath': 'assets/cat_icon/fast_tag.png',
        'label': 'Fast \n Tag',
        'color': const Color(0xFFE91E63),
        'iconPadding': 8,
        'iconWidth': 35.0,
        'iconHeight': 35.0,
        'isWebview': false,
      },
      {
        'imagePath': 'assets/cat_icon/amortized.png',
        'label': 'Loan Repayment',
        'color': const Color(0xFF3F51B5),
        'iconPadding': 8,
        'iconWidth': 41.0,
        'iconHeight': 41.0,
        'isWebview': false,
      },
      {
        'imagePath': 'assets/cat_icon/gas_bill_pay.png',
        'label': 'Gas Bill Pay',
        'color': const Color(0xFFFF6B35),
        'iconPadding': 8,
        'iconWidth': 43.0,
        'iconHeight': 43.0,
        'isWebview': false,
      },
      {
        'imagePath': 'assets/cat_icon/wifi_router.png',
        'label': 'Broadband',
        'color': const Color(0xFF00BCD4),
        'iconPadding': 8,
        'iconWidth': 37.0,
        'iconHeight': 37.0,
        'isWebview': false,
      },
    ];
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeBloc, HomeState>(
      builder: (context, state) {
        return Scaffold(
          backgroundColor: const Color(0xFFFAFAFA),
          body: SafeArea(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Minimalist Header
                  Padding(
                    padding: const EdgeInsets.fromLTRB(24, 20, 24, 24),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Hi, USER',
                              style: TextStyle(
                                fontSize: 28,
                                fontWeight: FontWeight.w700,
                                color: Colors.grey[900],
                                letterSpacing: -0.5,
                                height: 1.2,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Welcome back',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w400,
                                color: Colors.grey[500],
                                letterSpacing: 0.1,
                              ),
                            ),
                          ],
                        ),
                        Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: Colors.grey[200]!,
                              width: 1,
                            ),
                          ),
                          child: Icon(
                            Icons.notifications_outlined,
                            size: 20,
                            color: Colors.grey[700],
                          ),
                        ),
                      ],
                    ),
                  ),
                  // Minimalist Banner
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: _buildImageBanner(
                      'assets/cat_icon/banner.png',
                    ),
                  ),
                  const SizedBox(height: 32),
                  // Categories Section Header
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Text(
                      'Services',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                        color: Colors.grey[900],
                        letterSpacing: -0.3,
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  // Minimalist Categories Grid
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Column(
                      children: [
                        for (int i = 0; i < (categories.length / 4).ceil(); i++) ...[
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              for (int j = 0; j < 4; j++)
                                if ((i * 4 + j) < categories.length)
                                  Expanded(
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(horizontal: 4),
                                      child: _buildCategoryCard(
                                        imagePath: categories[i * 4 + j]['imagePath'],
                                        label: categories[i * 4 + j]['label'],
                                        color: categories[i * 4 + j]['color'],
                                        iconPadding: categories[i * 4 + j]['iconPadding'].toDouble(),
                                        iconWidth: categories[i * 4 + j]['iconWidth'],
                                        iconHeight: categories[i * 4 + j]['iconHeight'],
                                        onTap: () {
                                          if (categories[i * 4 + j]['isWebview']) {
                                            _openWebview(
                                              categories[i * 4 + j]['label'],
                                              categories[i * 4 + j]['url'],
                                            );
                                          } else {
                                            _showComingSoon(categories[i * 4 + j]['label']);
                                          }
                                        },
                                      ),
                                    ),
                                  )
                                else
                                  const Expanded(child: SizedBox()),
                            ],
                          ),
                          if (i < (categories.length / 4).ceil() - 1) const SizedBox(height: 16),
                        ]
                      ],
                    ),
                  ),
                  const SizedBox(height: 40),
                  // Popular Transactions Section
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Popular',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w600,
                            color: Colors.grey[900],
                            letterSpacing: -0.3,
                          ),
                        ),
                        TextButton(
                          onPressed: () {},
                          style: TextButton.styleFrom(
                            padding: EdgeInsets.zero,
                            minimumSize: Size.zero,
                            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                'View all',
                                style: TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w500,
                                  color: Colors.grey[600],
                                ),
                              ),
                              const SizedBox(width: 4),
                              Icon(
                                Icons.arrow_forward_ios,
                                size: 12,
                                color: Colors.grey[600],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 32),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Center(
                        child: Text(
                          'No transactions yet',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                            color: Colors.grey[400],
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 32),
                  // Recent Transactions Section
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Recent',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w600,
                            color: Colors.grey[900],
                            letterSpacing: -0.3,
                          ),
                        ),
                        TextButton(
                          onPressed: () {},
                          style: TextButton.styleFrom(
                            padding: EdgeInsets.zero,
                            minimumSize: Size.zero,
                            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                'View all',
                                style: TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w500,
                                  color: Colors.grey[600],
                                ),
                              ),
                              const SizedBox(width: 4),
                              Icon(
                                Icons.arrow_forward_ios,
                                size: 12,
                                color: Colors.grey[600],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 32),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Center(
                        child: Text(
                          'No transactions yet',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                            color: Colors.grey[400],
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 32),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildImageBanner(String imagePath) {
    return Container(
      width: MediaQuery.of(context).size.width - 48,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: AspectRatio(
          aspectRatio: 16 / 9,
          child: Image.asset(
            imagePath,
            fit: BoxFit.cover,
            filterQuality: FilterQuality.high,
            errorBuilder: (context, error, stackTrace) {
              return Container(
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Center(
                  child: Icon(
                    Icons.image_outlined,
                    size: 40,
                    color: Colors.grey[300],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildCategoryCard({
    String? imagePath,
    required String label,
    Color color = const Color(0xFF4F6EF7),
    double iconPadding = 11.0,
    double iconWidth = 36.0,
    double iconHeight = 36.0,
    VoidCallback? onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: Colors.grey[100]!,
            width: 1,
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(14),
              ),
              child: imagePath != null
                  ? Padding(
                      padding: EdgeInsets.all(iconPadding),
                      child: Image.asset(
                        imagePath,
                        fit: BoxFit.contain,
                        width: iconWidth,
                        height: iconHeight,
                      ),
                    )
                  : const SizedBox.shrink(),
            ),
            const SizedBox(height: 10),
            Text(
              label,
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w500,
                color: Colors.grey[700],
                letterSpacing: 0.1,
                height: 1.3,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _openWebview(String title, String url) {
    Navigator.pushNamed(
      context,
      '/webview',
      arguments: {
        'title': title,
        'url': url,
      },
    );
  }

  void _showComingSoon(String featureName) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(featureName),
        content: const Text('Coming soon!'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }
}
