import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:intl/intl.dart';
import 'home.dart';
import 'history.dart';
import 'profile.dart';
import 'statistic.dart';

class Transaction {
  final String category;
  final double amount;
  final DateTime date;
  final bool isIncome; 

  Transaction({
    required this.category,
    required this.amount,
    required this.date,
    required this.isIncome,
  });
}

class CategoryPage extends StatefulWidget {
  const CategoryPage({super.key});

  @override
  State<CategoryPage> createState() => _CategoryPageState();
}

class _CategoryPageState extends State<CategoryPage> {
  String selectedMonth = 'All';
  bool showEarning = false;
  int currentIndex = 1;

  final List<Transaction> transactions = [
    Transaction(category: 'Food', amount: 50000, date: DateTime(2025, 1, 10), isIncome: false),
    Transaction(category: 'Drinks', amount: 20000, date: DateTime(2025, 1, 15), isIncome: false),
    Transaction(category: 'Salary', amount: 5000000, date: DateTime(2025, 1, 1), isIncome: true),
    Transaction(category: 'Shopping', amount: 100000, date: DateTime(2025, 2, 5), isIncome: false),
    Transaction(category: 'Entertainment', amount: 70000, date: DateTime(2025, 3, 20), isIncome: false),
    Transaction(category: 'Food', amount: 30000, date: DateTime(2025, 4, 12), isIncome: false),
    Transaction(category: 'Transport', amount: 40000, date: DateTime(2025, 5, 8), isIncome: false),
    Transaction(category: 'Bonus', amount: 1000000, date: DateTime(2025, 5, 10), isIncome: true),
  ];

  final Map<String, Color> categoryColors = {
    'Food': Colors.redAccent,
    'Drinks': Colors.blueAccent,
    'Shopping': Colors.green,
    'Entertainment': Colors.orangeAccent,
    'Transport': Colors.purpleAccent,
    'Salary': Colors.teal,
    'Bonus': Colors.pinkAccent,
  };

  final List<String> _months = [
    'All','Januari', 'Februari', 'Maret', 'April', 'Mei', 'Juni',
    'Juli', 'Agustus', 'September', 'Oktober', 'November', 'Desember'
  ];

  Map<String, Map<String, dynamic>> getFilteredData() {
    List<Transaction> filtered = transactions.where((t) => t.isIncome == showEarning).toList();

    if (selectedMonth != 'All') {
      final monthIndex = _months.indexOf(selectedMonth);
      filtered = filtered.where((t) => t.date.year == 2025 && t.date.month == monthIndex).toList();
    }

    final Map<String, Map<String, dynamic>> data = {};
    for (var t in filtered) {
      if (data.containsKey(t.category)) {
        data[t.category]!['amount'] += t.amount;
        data[t.category]!['count'] += 1;
      } else {
        data[t.category] = {'amount': t.amount, 'count': 1};
      }
    }

    final sortedData = Map<String, Map<String, dynamic>>.fromEntries(
        data.entries.toList()..sort((a, b) => b.value['amount'].compareTo(a.value['amount'])));
    return sortedData;
  }

  String _formatRupiah(double amount) {
    final format = NumberFormat.currency(locale: 'id_ID', symbol: 'Rp ', decimalDigits: 0);
    return format.format(amount);
  }

  IconData _getIconForCategory(String category) {
    switch (category) {
      case 'Food':
        return Icons.fastfood;
      case 'Drinks':
        return Icons.local_drink;
      case 'Shopping':
        return Icons.shopping_cart;
      case 'Entertainment':
        return Icons.movie;
      case 'Transport':
        return Icons.directions_car;
      case 'Salary':
        return Icons.attach_money;
      case 'Bonus':
        return Icons.monetization_on;
      default:
        return Icons.category;
    }
  }

  void _onItemTapped(int index) {
    if (currentIndex == index) return;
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
    setState(() => currentIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    final filteredData = getFilteredData();
    final dataEntries = filteredData.entries.toList();
    double totalAmount = filteredData.values.fold(0, (a, b) => a + (b['amount'] as double));

    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        title: const Text('Category', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
        centerTitle: true,
        backgroundColor: const Color(0xFF008C8C),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
          onPressed: () {
            Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => HomePage()));
          },
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Toggle Spending/Earning
            Container(
              decoration: BoxDecoration(
                color: Colors.grey.shade200,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: () => setState(() => showEarning = false),
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        decoration: BoxDecoration(
                          color: showEarning ? Colors.transparent : const Color(0xFF008C8C),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Center(
                          child: Text(
                            'Expense',
                            style: TextStyle(
                              color: showEarning ? Colors.black87 : Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: GestureDetector(
                      onTap: () => setState(() => showEarning = true),
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        decoration: BoxDecoration(
                          color: showEarning ? const Color(0xFF008C8C) : Colors.transparent,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Center(
                          child: Text(
                            'Income',
                            style: TextStyle(
                              color: showEarning ? Colors.white : Colors.black87,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),

            // Dropdown filter bulan
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.grey.shade200,
                borderRadius: BorderRadius.circular(12),
              ),
              child: SizedBox(
                width: double.infinity,
                child: DropdownButton<String>(
                  value: selectedMonth,
                  isExpanded: true,
                  underline: const SizedBox(),
                  items: _months.map((month) => DropdownMenuItem(
                    value: month,
                    child: Text(month),
                  )).toList(),
                  onChanged: (val) {
                    setState(() => selectedMonth = val!);
                  },
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Pie chart
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(24)),
              height: 220,
              child: dataEntries.isEmpty
                  ? const Center(child: Text('No Data'))
                  : Stack(
                      alignment: Alignment.center,
                      children: [
                        PieChart(
                          PieChartData(
                            sections: dataEntries.map((entry) {
                              final percentage = totalAmount == 0
                                  ? 0
                                  : (entry.value['amount'] as double) / totalAmount * 100;
                              return PieChartSectionData(
                                value: entry.value['amount'] as double,
                                color: categoryColors[entry.key] ?? Colors.grey,
                                radius: 50,
                                title: '${percentage.toStringAsFixed(0)}%',
                                titleStyle: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              );
                            }).toList(),
                            centerSpaceRadius: 60,
                            sectionsSpace: 4,
                          ),
                        ),
                        Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Text('Total', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                            Text(_formatRupiah(totalAmount), style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                          ],
                        ),
                      ],
                    ),
            ),
            const SizedBox(height: 16),

            // List cards
            Expanded(
              child: ListView.builder(
                itemCount: dataEntries.length,
                itemBuilder: (context, index) {
                  final entry = dataEntries[index];
                  final iconColor = categoryColors[entry.key] ?? Colors.grey;
                  return TweenAnimationBuilder<double>(
                    tween: Tween<double>(begin: 0, end: 1),
                    duration: Duration(milliseconds: 300 + index * 100),
                    builder: (context, value, child) {
                      return Opacity(
                        opacity: value,
                        child: Transform.translate(
                          offset: Offset(0, 50 * (1 - value)),
                          child: child,
                        ),
                      );
                    },
                    child: Container(
                      margin: const EdgeInsets.symmetric(vertical: 6),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 6, offset: const Offset(0, 4)),
                        ],
                      ),
                      child: ListTile(
                        contentPadding: const EdgeInsets.symmetric(vertical: 14, horizontal: 20),
                        leading: CircleAvatar(
                          backgroundColor: iconColor.withOpacity(0.15),
                          child: Icon(_getIconForCategory(entry.key), color: iconColor),
                        ),
                        title: Text(
                          entry.key,
                          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.black87), // diubah lebih kecil
                        ),
                        subtitle: Text('${entry.value['count']} transactions', style: const TextStyle(fontSize: 12, color: Colors.grey)),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(_formatRupiah(entry.value['amount'] as double), style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                            const SizedBox(width: 6),
                            const Icon(Icons.chevron_right, color: Colors.grey),
                          ],
                        ),
                        onTap: () {
                          // TODO: buka halaman daftar transaksi per kategori
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('Tapped on ${entry.key}')),
                          );
                        },
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),

      bottomNavigationBar: Container(
        margin: const EdgeInsets.only(left: 20, right: 20, bottom: 15),
        decoration: BoxDecoration(
          color: const Color(0xFF008C8C),
          borderRadius: BorderRadius.circular(40),
          boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 12, offset: const Offset(0, 5))],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(40),
          child: BottomNavigationBar(
            currentIndex: currentIndex,
            onTap: _onItemTapped,
            type: BottomNavigationBarType.fixed,
            backgroundColor: const Color(0xFF008C8C),
            selectedItemColor: Colors.white,
            unselectedItemColor: Colors.white70,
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
