import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'dart:async';

import 'home.dart';
import 'profile.dart';
import 'category.dart';
import 'statistic.dart';

class HistoryPage extends StatefulWidget {
  const HistoryPage({Key? key}) : super(key: key);

  @override
  State<HistoryPage> createState() => _HistoryPageState();
}

class _HistoryPageState extends State<HistoryPage> {
  final Color mainColor = const Color(0xFF008C8C);

  String searchQuery = '';
  String filterType = 'All';
  DateTime? selectedDate;

  int _currentIndex = 3; // History tab index

  List<Map<String, dynamic>> transactions = [
    {'icon': Icons.fastfood, 'title': 'Fried Chicken', 'desc': 'Lunch', 'amount': -23000, 'datetime': DateTime(2025,10,21,11,30)},
    {'icon': Icons.directions_car, 'title': 'Grab Car', 'desc': 'Go to Campus', 'amount': -45000, 'datetime': DateTime(2025,10,21,8,15)},
    {'icon': Icons.attach_money, 'title': 'Salary', 'desc': 'October Salary', 'amount': 5000000, 'datetime': DateTime(2025,10,20,9,0)},
    {'icon': Icons.shopping_cart, 'title': 'Groceries', 'desc': 'Weekly shopping', 'amount': -120000, 'datetime': DateTime(2025,10,20,17,45)},
    {'icon': Icons.coffee, 'title': 'Coffee', 'desc': 'Morning coffee', 'amount': -15000, 'datetime': DateTime(2025,10,21,7,50)},
    {'icon': Icons.movie, 'title': 'Movie', 'desc': 'Cinema', 'amount': -50000, 'datetime': DateTime(2025,10,21,19,30)},
    {'icon': Icons.book, 'title': 'Book', 'desc': 'Learning Flutter', 'amount': -80000, 'datetime': DateTime(2025,10,20,14,0)},
    {'icon': Icons.attach_money, 'title': 'Freelance', 'desc': 'Project Payment', 'amount': 2500000, 'datetime': DateTime(2025,10,19,12,0)},
  ];

  Map<String, List<bool>> _visibleMap = {};

  @override
  void initState() {
    super.initState();
    _prepareAnimations();
  }

  void _prepareAnimations() {
    final grouped = _getFilteredGroupedTransactions();
    _visibleMap.clear();
    grouped.forEach((date, list) {
      _visibleMap[date] = List.generate(list.length, (_) => false);
      for (int i = 0; i < list.length; i++) {
        Future.delayed(Duration(milliseconds: i * 120), () {
          if (mounted) setState(() => _visibleMap[date]![i] = true);
        });
      }
    });
  }

  Future<void> pickDate() async {
    final DateTime now = DateTime.now();
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedDate ?? now,
      firstDate: DateTime(now.year - 5),
      lastDate: DateTime(now.year + 1),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: mainColor,
              onPrimary: Colors.white,
              onSurface: Colors.black,
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) {
      setState(() => selectedDate = picked);
      _prepareAnimations();
    }
  }

  List<Map<String, dynamic>> _getFilteredTransactions() {
    return transactions.where((tx) {
      bool matchesSearch = tx['title'].toLowerCase().contains(searchQuery.toLowerCase()) ||
          tx['desc'].toLowerCase().contains(searchQuery.toLowerCase());
      bool matchesFilter = filterType == 'All' ||
          (filterType == 'Income' && tx['amount'] > 0) ||
          (filterType == 'Expense' && tx['amount'] < 0);
      bool matchesDate = selectedDate == null ||
          (tx['datetime'].year == selectedDate!.year &&
           tx['datetime'].month == selectedDate!.month &&
           tx['datetime'].day == selectedDate!.day);
      return matchesSearch && matchesFilter && matchesDate;
    }).toList();
  }

  Map<String, List<Map<String, dynamic>>> _getFilteredGroupedTransactions() {
    final filtered = _getFilteredTransactions();
    final grouped = <String, List<Map<String, dynamic>>>{};
    for (var t in filtered) {
      String key = DateFormat('yyyy-MM-dd').format(t['datetime']);
      grouped.putIfAbsent(key, () => []);
      grouped[key]!.add(t);
    }
    return grouped;
  }

  void _onBottomNavTap(int index) {
    if (index == _currentIndex) return;
    setState(() => _currentIndex = index);
    switch (index) {
      case 0:
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => StatisticPage()));
        break;
      case 1:
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => CategoryPage()));
        break;
      case 2:
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => HomePage()));
        break;
      case 3:
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => HistoryPage()));
        break;
      case 4:
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => ProfilePage()));
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final grouped = _getFilteredGroupedTransactions();

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('History', style: TextStyle(color: Colors.white)),
        centerTitle: true,
        backgroundColor: mainColor,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white),
          onPressed: () => Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (_) => HomePage()),
          ),
        ),
        actions: [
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
              margin: const EdgeInsets.only(right: 16),
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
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
      body: Column(
        children: [
          // Search & Filters
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    onChanged: (value) {
                      setState(() => searchQuery = value);
                      _prepareAnimations();
                    },
                    decoration: InputDecoration(
                      hintText: 'Search transactions...',
                      prefixIcon: const Icon(Icons.search),
                      filled: true,
                      fillColor: Colors.grey[100],
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                        borderSide: BorderSide.none,
                      ),
                      contentPadding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                PopupMenuButton<String>(
                  icon: Icon(Icons.filter_list, color: mainColor),
                  onSelected: (value) {
                    setState(() => filterType = value);
                    _prepareAnimations();
                  },
                  itemBuilder: (context) => ['All', 'Income', 'Expense'].map((filter) {
                    return PopupMenuItem(
                      value: filter,
                      child: Text(
                        filter,
                        style: TextStyle(
                          color: filterType == filter ? mainColor : Colors.black87,
                          fontWeight: filterType == filter ? FontWeight.bold : FontWeight.normal,
                        ),
                      ),
                    );
                  }).toList(),
                ),
                const SizedBox(width: 5),
                IconButton(icon: Icon(Icons.date_range, color: mainColor), onPressed: pickDate),
              ],
            ),
          ),
          if (selectedDate != null)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              child: Row(
                children: [
                  Text(
                    'Filter tanggal: ${DateFormat('dd MMM yyyy').format(selectedDate!)}',
                    style: const TextStyle(color: Colors.black87),
                  ),
                  const Spacer(),
                  GestureDetector(
                    onTap: () {
                      setState(() => selectedDate = null);
                      _prepareAnimations();
                    },
                    child: const Icon(Icons.clear, color: Colors.red),
                  ),
                ],
              ),
            ),
          // Transaction list
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: grouped.entries.map((entry) {
                  final parsedDate = DateTime.parse(entry.key);
                  final formatted = DateFormat('EEEE, dd MMMM yyyy').format(parsedDate);
                  final txList = entry.value..sort((a, b) => a['datetime'].compareTo(b['datetime']));
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(formatted,
                          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87)),
                      const SizedBox(height: 10),
                      Column(
                        children: txList.asMap().entries.map((mapEntry) {
                          final tx = mapEntry.value;
                          final idx = mapEntry.key;
                          final color = tx['amount'] > 0 ? Colors.green : Colors.red;
                          return AnimatedTransactionCard(
                            visible: _visibleMap[entry.key]?[idx] ?? false,
                            icon: tx['icon'],
                            title: tx['title'],
                            desc: '${tx['desc']} • ${DateFormat('HH:mm').format(tx['datetime'])}',
                            amount: (tx['amount'] > 0 ? '+ ' : '- ') + NumberFormat('#,###').format(tx['amount'].abs()),
                            color: color,
                            mainColor: mainColor,
                          );
                        }).toList(),
                      ),
                      const SizedBox(height: 20),
                    ],
                  );
                }).toList(),
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: Container(
        margin: const EdgeInsets.only(left: 20, right: 20, bottom: 15),
        decoration: BoxDecoration(
          color: mainColor,
          borderRadius: BorderRadius.circular(40),
          boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 12, offset: Offset(0, 5))],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(40),
          child: BottomNavigationBar(
            currentIndex: _currentIndex,
            onTap: _onBottomNavTap,
            type: BottomNavigationBarType.fixed,
            backgroundColor: mainColor,
            selectedItemColor: Colors.white,
            unselectedItemColor: Colors.white70,
            selectedLabelStyle: const TextStyle(fontWeight: FontWeight.w600),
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

class AnimatedTransactionCard extends StatelessWidget {
  final bool visible;
  final IconData icon;
  final String title;
  final String desc;
  final String amount;
  final Color color;
  final Color mainColor;

  const AnimatedTransactionCard({
    Key? key,
    required this.visible,
    required this.icon,
    required this.title,
    required this.desc,
    required this.amount,
    required this.color,
    required this.mainColor,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AnimatedOpacity(
      duration: const Duration(milliseconds: 400),
      opacity: visible ? 1.0 : 0.0,
      child: AnimatedSlide(
        duration: const Duration(milliseconds: 400),
        offset: visible ? Offset.zero : const Offset(0, 0.1),
        curve: Curves.easeOut,
        child: Container(
          margin: const EdgeInsets.symmetric(vertical: 8),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.15), blurRadius: 8, offset: const Offset(0, 4))],
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: mainColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: mainColor, size: 26),
              ),
              const SizedBox(width: 15),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                    const SizedBox(height: 3),
                    Text(desc, style: const TextStyle(color: Colors.grey)),
                  ],
                ),
              ),
              Text(amount, style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: color)),
            ],
          ),
        ),
      ),
    );
  }
}
