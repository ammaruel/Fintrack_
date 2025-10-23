import 'package:fintrack/saving.dart';
import 'package:fintrack/expense.dart';
import 'package:fintrack/income.dart';
import 'package:flutter/material.dart';
import 'profile.dart';
import 'history.dart';
import 'category.dart';
import 'statistic.dart';
import 'package:intl/intl.dart';

class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

// ===================== ANIMATED ITEM =====================
class _AnimatedTransactionItem extends StatefulWidget {
  final Widget child;
  final int index;

  const _AnimatedTransactionItem({
    required this.child,
    required this.index,
  });

  @override
  State<_AnimatedTransactionItem> createState() =>
      _AnimatedTransactionItemState();
}

class _AnimatedTransactionItemState extends State<_AnimatedTransactionItem>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _offsetAnimation;
  late Animation<double> _opacityAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: Duration(milliseconds: 500 + widget.index * 100),
      vsync: this,
    );
    _offsetAnimation = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));
    _opacityAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    );
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SlideTransition(
      position: _offsetAnimation,
      child: FadeTransition(opacity: _opacityAnimation, child: widget.child),
    );
  }
}

// ===================== HOME PAGE =====================
class _HomePageState extends State<HomePage> {
  int currentIndex = 2;
  String selectedFilter = 'All';

  final List<Map<String, dynamic>> transactions = [
    {
      'icon': Icons.fastfood,
      'title': 'Fried Chicken',
      'desc': 'Lunch',
      'amount': -23000,
      'datetime': DateTime(2025, 10, 21, 11, 2)
    },
    {
      'icon': Icons.directions_car,
      'title': 'Grab Car',
      'desc': 'Go to Campus',
      'amount': -42000,
      'datetime': DateTime(2025, 10, 21, 10, 50)
    },
    {
      'icon': Icons.bolt,
      'title': 'Electricity Tokens',
      'desc': 'Pay Bills',
      'amount': -105400,
      'datetime': DateTime(2025, 10, 20, 10, 20)
    },
    {
      'icon': Icons.account_balance_wallet,
      'title': 'Salary',
      'desc': 'September Salary',
      'amount': 1600000,
      'datetime': DateTime(2025, 10, 19, 13, 0)
    },
  ];

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;

    List<Map<String, dynamic>> filteredTransactions = transactions.where((tx) {
      if (selectedFilter == 'All') return true;
      if (selectedFilter == 'Expense') return tx['amount'] < 0;
      if (selectedFilter == 'Income') return tx['amount'] > 0;
      return true;
    }).toList();

    return Scaffold(
      extendBody: true,
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Column(
            children: [
              // ===================== HEADER =====================
              Container(
                padding: const EdgeInsets.all(20),
                width: double.infinity,
                decoration: const BoxDecoration(
                  color: Color(0xFF008C8C),
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(25),
                    bottomRight: Radius.circular(25),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Top bar
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Flexible(
                          child: Row(
                            children: [
                              const CircleAvatar(
                                backgroundImage:
                                    AssetImage('assets/profile.jpg'),
                              ),
                              const SizedBox(width: 10),
                              Flexible(
                                child: Text(
                                  'Kim Min-Juu',
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        InkWell(
                          borderRadius: BorderRadius.circular(30),
                          onTap: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('No new notifications'),
                                duration: Duration(seconds: 2),
                                behavior: SnackBarBehavior.floating,
                              ),
                            );
                          },
                          child: Container(
                            padding: const EdgeInsets.all(8),
                            decoration: const BoxDecoration(
                              color: Colors.white24,
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.notifications_none,
                              color: Colors.white,
                              size: 28,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    // Balance
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.white24,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(
                            Icons.account_balance_wallet,
                            color: Colors.white,
                            size: 30,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: const [
                            Text(
                              '12.000.000',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 30,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              'The Remaining Balance',
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    // Action buttons
                    LayoutBuilder(
                      builder: (context, constraints) {
                        double spacing = screenWidth < 350 ? 6 : 20;
                        return Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            ActionButton(
                                icon: Icons.add,
                                label: 'Income',
                                page: AddIncomePage()),
                            SizedBox(width: spacing),
                            ActionButton(
                                icon: Icons.remove,
                                label: 'Expense',
                                page: AddExpensePage()),
                            SizedBox(width: spacing),
                            ActionButton(
                                icon: Icons.account_balance_wallet,
                                label: 'Savings',
                                page: AddSavingPage()),
                            SizedBox(width: spacing),
                            const ActionButton(
                                icon: Icons.qr_code, label: 'Scanning'),
                          ],
                        );
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // ===================== FILTER CHIP =====================
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'New Transaction',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15, // 🔹 Ukuran diperkecil dari 18 → 15
                      ),
                    ),
                    Flexible(
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: [
                            FilterChipWidget(
                              label: 'All',
                              selected: selectedFilter == 'All',
                              onTap: () =>
                                  setState(() => selectedFilter = 'All'),
                            ),
                            const SizedBox(width: 5),
                            FilterChipWidget(
                              label: 'Expense',
                              selected: selectedFilter == 'Expense',
                              onTap: () =>
                                  setState(() => selectedFilter = 'Expense'),
                            ),
                            const SizedBox(width: 5),
                            FilterChipWidget(
                              label: 'Income',
                              selected: selectedFilter == 'Income',
                              onTap: () =>
                                  setState(() => selectedFilter = 'Income'),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 15),

              // ===================== TRANSACTION LIST =====================
              Column(
                children: filteredTransactions.asMap().entries.map((entry) {
                  int index = entry.key;
                  var tx = entry.value;

                  Color iconColor = const Color(0xFF008C8C);
                  Color amountColor =
                      tx['amount'] > 0 ? Colors.green : Colors.red;
                  DateTime dateTime = tx['datetime'];
                  String formattedDate =
                      DateFormat('dd MMM yyyy, HH:mm').format(dateTime);

                  return _AnimatedTransactionItem(
                    index: index,
                    child: Container(
                      margin: const EdgeInsets.symmetric(
                          vertical: 8, horizontal: 20),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 14),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: const [
                          BoxShadow(
                            color: Colors.black12,
                            offset: Offset(5, 5),
                            blurRadius: 10,
                          ),
                          BoxShadow(
                            color: Colors.white,
                            offset: Offset(-5, -5),
                            blurRadius: 10,
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: iconColor.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child:
                                Icon(tx['icon'], color: iconColor, size: 28),
                          ),
                          const SizedBox(width: 15),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  tx['title'],
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  tx['desc'],
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    color: Colors.grey[600],
                                    fontSize: 13,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  formattedDate,
                                  style: TextStyle(
                                    color: Colors.grey[400],
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 10),
                          Text(
                            (tx['amount'] > 0 ? '+ ' : '- ') +
                                NumberFormat('#,###')
                                    .format(tx['amount'].abs()),
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: amountColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 80),
            ],
          ),
        ),
      ),

      // ===================== BOTTOM NAVIGATION =====================
      bottomNavigationBar: Container(
        margin: const EdgeInsets.only(left: 20, right: 20, bottom: 15),
        decoration: BoxDecoration(
          color: const Color(0xFF008C8C),
          borderRadius: BorderRadius.circular(40),
          boxShadow: const [
            BoxShadow(color: Colors.black26, blurRadius: 12, offset: Offset(0, 5))
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(40),
          child: BottomNavigationBar(
            currentIndex: currentIndex,
            onTap: (index) {
              setState(() => currentIndex = index);
              switch (index) {
                case 0:
                  Navigator.pushReplacement(context,
                      MaterialPageRoute(builder: (_) => StatisticPage()));
                  break;
                case 1:
                  Navigator.pushReplacement(context,
                      MaterialPageRoute(builder: (_) => CategoryPage()));
                  break;
                case 2:
                  Navigator.pushReplacement(context,
                      MaterialPageRoute(builder: (_) => HomePage()));
                  break;
                case 3:
                  Navigator.pushReplacement(context,
                      MaterialPageRoute(builder: (_) => HistoryPage()));
                  break;
                case 4:
                  Navigator.pushReplacement(context,
                      MaterialPageRoute(builder: (_) => ProfilePage()));
                  break;
              }
            },
            type: BottomNavigationBarType.fixed,
            backgroundColor: const Color(0xFF008C8C),
            selectedItemColor: Colors.white,
            unselectedItemColor: Colors.white70,
            selectedLabelStyle:
                const TextStyle(fontWeight: FontWeight.w600),
            showUnselectedLabels: false,
            elevation: 0,
            items: const [
              BottomNavigationBarItem(icon: Icon(Icons.bar_chart), label: 'Statistic'),
              BottomNavigationBarItem(icon: Icon(Icons.category), label: 'Category'),
              BottomNavigationBarItem(icon: Icon(Icons.home_filled, size: 32), label: 'Home'),
              BottomNavigationBarItem(icon: Icon(Icons.history), label: 'History'),
              BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
            ],
          ),
        ),
      ),
    );
  }
}

// ===================== COMPONENTS =====================
class FilterChipWidget extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const FilterChipWidget({
    Key? key,
    required this.label,
    required this.selected,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding:
            const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          color: selected ? const Color(0xFF008C8C) : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: const Color(0xFF008C8C)),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: selected ? Colors.white : const Color(0xFF008C8C),
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}

class ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final Widget? page;

  const ActionButton({
    Key? key,
    required this.icon,
    required this.label,
    this.page,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        InkWell(
          borderRadius: BorderRadius.circular(50),
          onTap: () {
            if (page != null) {
              Navigator.push(
                  context, MaterialPageRoute(builder: (context) => page!));
            }
          },
          child: Container(
            padding: const EdgeInsets.all(12),
            decoration: const BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: const Color(0xFF008C8C), size: 26),
          ),
        ),
        const SizedBox(height: 6),
        Text(label, style: const TextStyle(color: Colors.white)),
      ],
    );
  }
}
