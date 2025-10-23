import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:fl_chart/fl_chart.dart';

class AddSavingPage extends StatefulWidget {
  const AddSavingPage({Key? key}) : super(key: key);

  @override
  State<AddSavingPage> createState() => _AddSavingPageState();
}

class _AddSavingPageState extends State<AddSavingPage>
    with SingleTickerProviderStateMixin {
  final Color primary = const Color(0xFF008C8C);

  List<SavingItem> savings = [
    SavingItem(
      title: "Play Station 5",
      target: "8.200.000",
      saved: "2.200.000",
      progress: 26,
      date: "01-03-2026",
      timePeriod: "6 months",
      donePayment: "2.200.000",
    ),
    SavingItem(
      title: "Iphone 17 Pro Max",
      target: "11.999.999",
      saved: "600.000",
      progress: 5,
      date: "01-12-2025",
      timePeriod: "12 months",
      donePayment: "600.000",
    ),
    SavingItem(
      title: "T-shirt Uniqlo",
      target: "500.000",
      saved: "500.000",
      progress: 100,
      date: "07-08-2025",
      timePeriod: "1 month",
      donePayment: "500.000",
    ),
  ];

  int countTarget() => savings.length;

  int getActiveSaving() {
    return savings
        .where((e) => e.progress < 100)
        .fold(0, (sum, e) => sum + int.parse(e.saved.replaceAll('.', '')));
  }

  final TextEditingController titleController = TextEditingController();
  final TextEditingController targetController = TextEditingController();
  final TextEditingController periodController = TextEditingController();
  final TextEditingController doneController = TextEditingController();

  void showAddTargetDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: primary,
          title: const Text(
            "Add New Target",
            style: TextStyle(color: Colors.white),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: titleController,
                style: const TextStyle(color: Colors.white),
                decoration: const InputDecoration(
                  labelText: "Target Name",
                  labelStyle: TextStyle(color: Colors.white70),
                  enabledBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: Colors.white54),
                  ),
                  focusedBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: Colors.white),
                  ),
                ),
              ),
              TextField(
                controller: targetController,
                keyboardType: TextInputType.number,
                style: const TextStyle(color: Colors.white),
                decoration: const InputDecoration(
                  labelText: "Target Amount",
                  labelStyle: TextStyle(color: Colors.white70),
                  enabledBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: Colors.white54),
                  ),
                  focusedBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: Colors.white),
                  ),
                ),
              ),
              TextField(
                controller: periodController,
                style: const TextStyle(color: Colors.white),
                decoration: const InputDecoration(
                  labelText: "Time Period",
                  labelStyle: TextStyle(color: Colors.white70),
                  enabledBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: Colors.white54),
                  ),
                  focusedBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: Colors.white),
                  ),
                ),
              ),
              TextField(
                controller: doneController,
                keyboardType: TextInputType.number,
                style: const TextStyle(color: Colors.white),
                decoration: const InputDecoration(
                  labelText: "Done Payment",
                  labelStyle: TextStyle(color: Colors.white70),
                  enabledBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: Colors.white54),
                  ),
                  focusedBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: Colors.white),
                  ),
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child:
                  const Text("Cancel", style: TextStyle(color: Colors.white70)),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.white),
              onPressed: () {
                String title = titleController.text.trim();
                String target = targetController.text.trim();
                String period = periodController.text.trim();
                String done = doneController.text.trim();

                if (title.isNotEmpty && target.isNotEmpty) {
                  int progress = 0;
                  if (done.isNotEmpty) {
                    progress = ((int.parse(done.replaceAll('.', '')) /
                                int.parse(target.replaceAll('.', ''))) *
                            100)
                        .toInt();
                  }

                  setState(() {
                    savings.add(SavingItem(
                      title: title,
                      target: target,
                      saved: done.isNotEmpty ? done : "0",
                      progress: progress,
                      date: DateTime.now().toString().split(' ')[0],
                      timePeriod: period,
                      donePayment: done.isNotEmpty ? done : "0",
                    ));
                  });

                  titleController.clear();
                  targetController.clear();
                  periodController.clear();
                  doneController.clear();

                  Navigator.pop(context);
                }
              },
              child: const Text("Add", style: TextStyle(color: Colors.black)),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white, // solid background agar tidak hitam di Android
      appBar: AppBar(
        backgroundColor: primary,
        leading: IconButton(
          icon: const Icon(CupertinoIcons.back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Savings",
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
        elevation: 1,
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
              margin: const EdgeInsets.only(right: 12),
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
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ===== MODERN TOTAL BALANCE CARD =====
            Container(
              padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [primary, primary.withOpacity(0.7)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(20),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black26,
                    blurRadius: 10,
                    offset: Offset(0, 6),
                  ),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.account_balance_wallet,
                          color: Colors.white, size: 36),
                      const SizedBox(width: 12),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text(
                            "Total Balance",
                            style: TextStyle(color: Colors.white70, fontSize: 14),
                          ),
                          SizedBox(height: 6),
                          Text(
                            "Rp. 12.000.000",
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 24,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // ===== MODERN INFO MINI CARDS =====
            Row(
              children: [
                modernInfoBox(Icons.flag, "Targets", countTarget().toString()),
                modernInfoBox(Icons.account_balance_wallet, "Active Saving", "Rp. ${getActiveSaving()}"),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                modernInfoBox(Icons.check_circle, "Paid Off",
                    "${savings.where((e) => e.progress == 100).length} item"),
                modernInfoBox(Icons.credit_card, "Active Credit", "2 items"),
              ],
            ),
            const SizedBox(height: 20),

            // ===== LIST SAVINGS =====
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: savings.length,
              itemBuilder: (context, i) {
                return savingCard(savings[i], i + 1);
              },
            )
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: showAddTargetDialog,
        backgroundColor: primary,
        child: const Icon(Icons.add, color: Colors.white), // icon putih
      ),
    );
  }

  Widget modernInfoBox(IconData icon, String title, String value) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 6),
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: const [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 8,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            Icon(icon, color: primary, size: 28),
            const SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: TextStyle(
                        color: primary, fontWeight: FontWeight.w500, fontSize: 13)),
                const SizedBox(height: 4),
                Text(value,
                    style: TextStyle(
                        color: primary, fontWeight: FontWeight.bold, fontSize: 14)),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget savingCard(SavingItem s, int index) {
    return Stack(
      children: [
        Container(
          margin: const EdgeInsets.symmetric(vertical: 8),
          padding: const EdgeInsets.all(16),
          width: double.infinity,
          height: 120,
          decoration: BoxDecoration(
            color: primary,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Row(
            children: [
              const Icon(Icons.track_changes, color: Colors.white, size: 50),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      s.title,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      "Target: ${s.target} • Saved: ${s.saved}",
                      style: const TextStyle(color: Colors.white70, fontSize: 13),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      "${s.date} • ${s.timePeriod}",
                      style: const TextStyle(color: Colors.white54, fontSize: 11),
                    ),
                  ],
                ),
              ),
              SizedBox(
                width: 60,
                height: 60,
                child: TweenAnimationBuilder<double>(
                  tween: Tween<double>(begin: 0, end: s.progress.toDouble()),
                  duration: const Duration(milliseconds: 800),
                  builder: (context, value, child) {
                    return Stack(
                      children: [
                        PieChart(
                          PieChartData(
                            sectionsSpace: 0,
                            centerSpaceRadius: 20,
                            startDegreeOffset: -90,
                            sections: [
                              PieChartSectionData(
                                value: value,
                                color: Colors.white,
                                radius: 8,
                                showTitle: false,
                              ),
                              PieChartSectionData(
                                value: 100 - value,
                                color: Colors.white.withOpacity(0.3),
                                radius: 8,
                                showTitle: false,
                              ),
                            ],
                          ),
                        ),
                        Center(
                          child: Text("${value.toInt()}%",
                              style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white)),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ],
          ),
        ),
        Positioned(
          top: 8,
          left: 8,
          child: Container(
            padding: const EdgeInsets.all(6),
            decoration: const BoxDecoration(
              color: Colors.white24,
              shape: BoxShape.circle,
            ),
            child: Text(
              "$index",
              style: const TextStyle(
                color: Colors.white,
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class SavingItem {
  String title, target, saved, date, timePeriod, donePayment;
  int progress;
  SavingItem({
    required this.title,
    required this.target,
    required this.saved,
    required this.progress,
    required this.date,
    required this.timePeriod,
    required this.donePayment,
  });
}
