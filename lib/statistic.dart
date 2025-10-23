import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:intl/intl.dart';
import 'home.dart';
import 'category.dart';
import 'history.dart';
import 'profile.dart';

class StatisticPage extends StatefulWidget {
  StatisticPage({Key? key}) : super(key: key);

  @override
  State<StatisticPage> createState() => _StatisticPageState();
}

class _StatisticPageState extends State<StatisticPage>
    with SingleTickerProviderStateMixin {
  int currentIndex = 0;
  late AnimationController _controller;
  late Animation<double> _animation;

  String selectedFilter = "Daily";

  final double totalIncome = 8500000;
  final double totalExpense = 6300000;

  final List<Map<String, dynamic>> expenseCategories = [
    {"category": "Food", "amount": 2500000, "icon": Icons.fastfood, "color": Colors.redAccent},
    {"category": "Transport", "amount": 1200000, "icon": Icons.directions_car, "color": Colors.blueAccent},
    {"category": "Entertainment", "amount": 800000, "icon": Icons.movie, "color": Colors.orangeAccent},
    {"category": "Belanja", "amount": 600000, "icon": Icons.shopping_cart, "color": Colors.green},
    {"category": "Tagihan", "amount": 400000, "icon": Icons.receipt, "color": Colors.purpleAccent},
  ];

  @override
  void initState() {
    super.initState();
    _controller =
        AnimationController(vsync: this, duration: const Duration(milliseconds: 700));
    _animation = CurvedAnimation(parent: _controller, curve: Curves.easeOut);
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  List<double> _generateData() {
    switch (selectedFilter) {
      case 'Daily':
        return [6, 9, 8, 7, 10, 8, 9];
      case 'Weekly':
        return [45, 50, 60, 55];
      case 'Monthly':
        return [180, 200, 220, 210, 250, 230, 240, 260, 270, 290, 300, 310];
      case 'Yearly':
        return [2000, 2200, 2500, 2300, 2700, 3000, 3200, 3500, 3300, 3600, 3800, 4000];
      default:
        return [6, 9, 8, 7, 10, 8, 9];
    }
  }

  List<String> _getLabels() {
    switch (selectedFilter) {
      case 'Daily':
        return ["Mon", "Tue", "Wed", "Thu", "Fri", "Sat", "Sun"];
      case 'Weekly':
        return ["Week 1", "Week 2", "Week 3", "Week 4"];
      case 'Monthly':
        return ["Jan", "Feb", "Mar", "Apr", "May", "Jun", "Jul", "Aug", "Sep", "Oct", "Nov", "Dec"];
      case 'Yearly':
        return ["2019","2020","2021","2022","2023","2024","2025","2026","2027","2028","2029","2030"];
      default:
        return ["Mon", "Tue", "Wed", "Thu", "Fri", "Sat", "Sun"];
    }
  }

  @override
  Widget build(BuildContext context) {
    final currencyFormat = NumberFormat.currency(locale: 'id_ID', symbol: 'Rp', decimalDigits: 0);
    final sortedExpenses = List<Map<String, dynamic>>.from(expenseCategories)
      ..sort((a, b) => b['amount'].compareTo(a['amount']));
    final topExpenses = sortedExpenses.take(3).toList();

    final heights = _generateData();
    final labels = _getLabels();
    final maxYValue = heights.reduce((a, b) => a > b ? a : b) + 5;

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        backgroundColor: const Color(0xFF008C8C),
        elevation: 0,
        foregroundColor: Colors.white,
        title: const Text('Statistic', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20)),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new),
          onPressed: () {
            Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => HomePage()));
          },
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_none),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('No new notifications'), duration: Duration(seconds: 2)),
              );
            },
          ),
        ],
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: FadeTransition(
            opacity: _animation,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                Row(
                  children: [
                    Expanded(
                      child: _buildSummaryCard(
                        title: 'Income',
                        value: currencyFormat.format(totalIncome),
                        icon: Icons.arrow_downward,
                        color: Colors.green.shade400,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _buildSummaryCard(
                        title: 'Expense',
                        value: currencyFormat.format(totalExpense),
                        icon: Icons.arrow_upward,
                        color: Colors.red.shade400,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                // ROW Expenditure Graph + Filter Dropdown
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Expenditure Graph',
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                    Container(
                      width: 120, // perkecil lebar dropdown
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(color: Colors.black12.withOpacity(0.05), blurRadius: 5),
                        ],
                      ),
                      child: DropdownButtonHideUnderline(
                        child: DropdownButton<String>(
                          value: selectedFilter,
                          isExpanded: true,
                          icon: const Icon(Icons.arrow_drop_down, size: 20),
                          items: ['Daily', 'Weekly', 'Monthly', 'Yearly']
                              .map((filter) => DropdownMenuItem(
                                    value: filter,
                                    child: Text(filter),
                                  ))
                              .toList(),
                          onChanged: (value) {
                            setState(() {
                              selectedFilter = value!;
                            });
                          },
                          dropdownColor: Colors.white,
                          style: const TextStyle(
                              color: Colors.black87, fontWeight: FontWeight.w600),
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 10),

                // Container chart lebih lebar
                AnimatedBuilder(
                  animation: _animation,
                  builder: (context, _) {
                    return Container(
                      width: double.infinity, // full width
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(color: Colors.black12.withOpacity(0.05), blurRadius: 10),
                        ],
                      ),
                      height: 240, // sedikit lebih tinggi
                      child: BarChart(
                        BarChartData(
                          maxY: maxYValue,
                          gridData: const FlGridData(show: false),
                          borderData: FlBorderData(show: false),
                          titlesData: FlTitlesData(
                            leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                            topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                            rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                            bottomTitles: AxisTitles(
                              sideTitles: SideTitles(
                                showTitles: true,
                                reservedSize: 30,
                                interval: 1,
                                getTitlesWidget: (value, meta) {
                                  final index = value.toInt();
                                  if (index < 0 || index >= labels.length) return const SizedBox();
                                  return Text(
                                    labels[index],
                                    style: const TextStyle(fontSize: 10),
                                  );
                                },
                              ),
                            ),
                          ),
                          barGroups: List.generate(heights.length, (i) {
                            return BarChartGroupData(
                              x: i,
                              barRods: [
                                BarChartRodData(
                                  toY: heights[i] * _animation.value,
                                  width: 18,
                                  borderRadius: BorderRadius.circular(6),
                                  gradient: LinearGradient(
                                    colors: [
                                      Colors.teal.shade300,
                                      Colors.teal.shade600,
                                    ],
                                    begin: Alignment.bottomCenter,
                                    end: Alignment.topCenter,
                                  ),
                                ),
                              ],
                            );
                          }),
                        ),
                      ),
                    );
                  },
                ),

                const SizedBox(height: 24),
                const Text('Top 3 Highest Spending',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),

                Column(
                  children: topExpenses.map((item) {
                    return Container(
                      margin: const EdgeInsets.symmetric(vertical: 6),
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(color: Colors.black12.withOpacity(0.05), blurRadius: 8),
                        ],
                      ),
                      child: Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: (item['color'] as Color).withOpacity(0.15),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Icon(item['icon'],
                                color: item['color'], size: 28),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(item['category'],
                                style: const TextStyle(
                                    fontSize: 16, fontWeight: FontWeight.w600)),
                          ),
                          Text(currencyFormat.format(item['amount']),
                              style: const TextStyle(
                                  fontSize: 16, fontWeight: FontWeight.bold)),
                        ],
                      ),
                    );
                  }).toList(),
                ),
              ],
            ),
          ),
        ),
      ),

      bottomNavigationBar: Container(
        margin: const EdgeInsets.only(left: 20, right: 20, bottom: 15),
        decoration: BoxDecoration(
          color: const Color(0xFF008C8C),
          borderRadius: BorderRadius.circular(40),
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
            showUnselectedLabels: false,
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

  Widget _buildSummaryCard({
    required String title,
    required String value,
    required IconData icon,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(color: Colors.grey.withOpacity(0.15), blurRadius: 10),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
                color: color.withOpacity(0.15),
                borderRadius: BorderRadius.circular(12)),
            child: Icon(icon, color: color, size: 24),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontSize: 13, color: Colors.black54)),
                const SizedBox(height: 2),
                FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(value,
                      style:
                          const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
