import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:omabhinay_finance/common/theme/color.dart';
import 'package:omabhinay_finance/common/responsive/responsive.dart';
import 'package:omabhinay_finance/features/transaction/bloc/transaction_bloc.dart';
import 'package:omabhinay_finance/features/transaction/bloc/transaction_event.dart';
import 'package:omabhinay_finance/features/transaction/bloc/transaction_state.dart';

class TransactionScreen extends StatefulWidget {
  const TransactionScreen({super.key});

  @override
  State<TransactionScreen> createState() => _TransactionScreenState();
}

class _TransactionScreenState extends State<TransactionScreen> {
  List<String> filterOptions = ['All', 'Sent', 'Received', 'Pending'];
  int _selectedFilter = 0;

  final List<Map<String, dynamic>> transactions = [
    {
      'name': 'Spotify Premium',
      'date': 'Today at 9:30 AM',
      'amount': '-₹00.00',
      'icon': Icons.music_note,
      'color': Colors.green,
      'isDebit': true,
    },
    {
      'name': 'John Doe',
      'date': 'Yesterday at 5:20 PM',
      'amount': '+₹00.00',
      'icon': Icons.person,
      'color': Colors.blue,
      'isDebit': false,
    },
    {
      'name': 'Amazon Purchase',
      'date': '2 days ago',
      'amount': '-₹00.00',
      'icon': Icons.shopping_bag,
      'color': Colors.orange,
      'isDebit': true,
    },
    {
      'name': 'Salary Deposit',
      'date': 'Last week',
      'amount': '+₹00.00',
      'icon': Icons.account_balance,
      'color': Colors.green,
      'isDebit': false,
    },
    {
      'name': 'Netflix Subscription',
      'date': '5 days ago',
      'amount': '-₹00.00',
      'icon': Icons.tv,
      'color': Colors.red,
      'isDebit': true,
    },
    {
      'name': 'Electricity Bill',
      'date': '1 week ago',
      'amount': '-₹00.00',
      'icon': Icons.bolt,
      'color': Colors.amber,
      'isDebit': true,
    },
  ];

  @override
  void initState() {
    super.initState();
    // Fetch transactions when screen initializes
    context.read<TransactionBloc>().add(FetchTransactionsEvent());
  }

  @override
  Widget build(BuildContext context) {
    final horizontalPadding = ResponsiveHelper.getResponsiveWidth(
      context,
      mobile: 24,
      tablet: 40,
      desktop: 60,
    );

    return BlocBuilder<TransactionBloc, TransactionState>(
      builder: (context, state) {
        return Scaffold(
          backgroundColor: Colors.white,
          body: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.fromLTRB(
                    0,
                    context.isMobile ? 48 : 60,
                    0,
                    24,
                  ),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        const Color(0xFF4F6EF7).withValues(alpha: 0.1),
                        const Color(0xFF2D5A8C).withValues(alpha: 0.05),
                      ],
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        'Transactions',
                        style: TextStyle(
                          fontSize: context.isMobile ? 28 : 36,
                          fontWeight: FontWeight.w800,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'View your recent transactions',
                        style: TextStyle(
                          fontSize: context.isMobile ? 14 : 16,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
                // Filter Chips
                Padding(
                  padding: EdgeInsets.all(horizontalPadding),
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: List.generate(
                        filterOptions.length,
                        (index) => Padding(
                          padding: const EdgeInsets.only(right: 12),
                          child: FilterChip(
                            label: Text(filterOptions[index]),
                            selected: _selectedFilter == index,
                            onSelected: (selected) {
                              setState(() {
                                _selectedFilter = index;
                              });
                              // Filter transactions
                              context.read<TransactionBloc>().add(
                                    FilterTransactionsEvent(filterOptions[index]),
                                  );
                            },
                            backgroundColor: Colors.transparent,
                            selectedColor: const Color(0xFF4F6EF7),
                            side: BorderSide(
                              color: _selectedFilter == index
                                  ? const Color(0xFF4F6EF7)
                                  : const Color(0xFFE0E0E0),
                            ),
                            labelStyle: TextStyle(
                              color: _selectedFilter == index
                                  ? Colors.white
                                  : AppColors.textSecondary,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                // Transactions List
                if (state is TransactionLoadingState)
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 40, horizontal: horizontalPadding),
                    child: const Center(
                      child: CircularProgressIndicator(),
                    ),
                  )
                else if (state is TransactionLoadedState && state.transactions.isEmpty)
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 40, horizontal: horizontalPadding),
                    child: Center(
                      child: Text(
                        'No transaction',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Colors.grey[600],
                        ),
                      ),
                    ),
                  )
                else if (state is TransactionErrorState)
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 40, horizontal: horizontalPadding),
                    child: Center(
                      child: Text(
                        'Error: ${state.message}',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Colors.red[600],
                        ),
                      ),
                    ),
                  )
                else
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
                    child: Center(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 40),
                        child: Text(
                          'No transaction',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: Colors.grey[600],
                          ),
                        ),
                      ),
                    ),
                  ),
                const SizedBox(height: 32),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildTransactionItem(
    BuildContext context,
    Map<String, dynamic> transaction,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: const Color(0xFFE0E0E0),
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            // Icon
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                color: transaction['color'].withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                transaction['icon'],
                color: transaction['color'],
                size: 28,
              ),
            ),
            const SizedBox(width: 16),
            // Details
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    transaction['name'],
                    style: TextStyle(
                      fontSize: context.isMobile ? 15 : 16,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    transaction['date'],
                    style: TextStyle(
                      fontSize: context.isMobile ? 13 : 14,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 16),
            // Amount
            Text(
              transaction['amount'],
              style: TextStyle(
                fontSize: context.isMobile ? 16 : 18,
                fontWeight: FontWeight.w700,
                color: transaction['isDebit'] ? Colors.red : Colors.green,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
