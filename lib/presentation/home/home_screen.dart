import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

// Provider to manage bottom navigation index
final navIndexProvider = StateProvider<int>((ref) => 0);

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    final selectedIndex = ref.watch(navIndexProvider);

    return Scaffold(
      backgroundColor: Colors.grey[200],
      body: Column(
        children: [
          _buildHeader(),
          _buildFilterRow(),
          Expanded(
            child: selectedIndex == 0 ? _buildHomeContent() : _buildProfilePlaceholder(),
          ),
        ],
      ),
      bottomNavigationBar: _buildBottomNavBar(ref, selectedIndex),
    );
  }

  // --- Header Section ---
  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.only(top: 50, left: 20, right: 20, bottom: 20),
      decoration: const BoxDecoration(
        color: Color(0xFF006699), // Deep blue from design
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.white70),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  children: const [
                    Text("Syfton Innovations", style: TextStyle(color: Colors.white, fontSize: 16)),
                    Icon(Icons.keyboard_arrow_down, color: Colors.white),
                  ],
                ),
              ),
              const Icon(Icons.menu, color: Colors.white, size: 28),
            ],
          ),
          const SizedBox(height: 10),
        ],
      ),
    );
  }

  // --- Filter Row ---
  Widget _buildFilterRow() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(bottom: BorderSide(color: Colors.grey.shade300)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.blue.shade200, style: BorderStyle.solid),
              borderRadius: BorderRadius.circular(4),
            ),
            child: Row(
              children: const [
                Icon(Icons.calendar_today_outlined, size: 16, color: Colors.black),
                SizedBox(width: 8),
                Text("3rd Quarter 2025", style: TextStyle(fontWeight: FontWeight.w500)),
                Icon(Icons.arrow_drop_down),
              ],
            ),
          ),
          TextButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.file_download_outlined, size: 20),
            label: const Text("Download"),
            style: TextButton.styleFrom(foregroundColor: Colors.blue),
          )
        ],
      ),
    );
  }

  // --- Main Content ---
  Widget _buildHomeContent() {
    return Stack(
      children: [
        ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // Summary Cards Row
            Row(
              children: [
                _buildSummaryCard("Input VAT", "AED 4000", "Total purchase", "AED 505000", const Color(0xFFFFEBEE), Colors.red.shade900),
                const SizedBox(width: 8),
                _buildSummaryCard("Output VAT", "AED 10000", "Total sales", "AED 625000", const Color(0xFFE8F5E9), Colors.green.shade900),
                const SizedBox(width: 8),
                _buildSummaryCard("VAT Payable", "AED 6000", "Due On", "28-08-2025", const Color(0xFFE0F7FA), const Color(0xFF006699)),
              ],
            ),
            const SizedBox(height: 20),
            
            // List Items
            _buildSupplierItem("SKN Suppliers", "45982345", "23-02-2026", "4560.50", "6560.50", "2000.00", isRed: true),
            _buildSupplierItem("Abu Suppliers", "58965424", "20-02-2026", "5050.50", "6000.50", "950.00", isRed: true),
            _buildSupplierItem("ADP Enterprises", "87982310", "19-02-2026", "3570.50", "4580.50", "1010.00", isRed: false),
            _buildSupplierItem("Alhan Suppliers", "78956556", "14-02-2026", "4560.50", "6560.50", "2000.00", isRed: true),
            _buildSupplierItem("ADP Enterprises", "87982310", "12-02-2026", "3570.50", "4580.50", "1010.00", isRed: false),
            _buildSupplierItem("PNK Suppliers", "89585853", "10-02-2026", "3570.50", "4580.50", "1010.00", isRed: false),
            
            const SizedBox(height: 100), // Spacing for bottom floating buttons
          ],
        ),
        
        // Fixed Action Buttons at bottom
        Positioned(
          bottom: 20,
          left: 16,
          right: 16,
          child: Row(
            children: [
              Expanded(child: _buildActionButton("Purchase", "Expense", Colors.redAccent, Icons.add)),
              const SizedBox(width: 16),
              Expanded(child: _buildActionButton("Sales", "", Colors.green, Icons.add)),
            ],
          ),
        )
      ],
    );
  }

  // --- Reusable Widgets ---

  Widget _buildSummaryCard(String title, String mainValue, String subTitle, String subValue, Color bgColor, Color textColor) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
            const SizedBox(height: 4),
            Text(mainValue, style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: textColor)),
            const SizedBox(height: 8),
            Text(subTitle, style: TextStyle(fontSize: 9, color: Colors.grey[700])),
            Text(subValue, style: TextStyle(fontSize: 9, fontWeight: FontWeight.bold, color: Colors.grey[700])),
          ],
        ),
      ),
    );
  }

  Widget _buildSupplierItem(String name, String inv, String date, String before, String after, String tax, {required bool isRed}) {
    Color boxColor = isRed ? const Color(0xFFFFEBEE) : const Color(0xFFE8F5E9);
    Color textColor = isRed ? Colors.red.shade700 : Colors.green.shade700;

    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 2,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                Text("In NO: $inv", style: const TextStyle(fontSize: 10, color: Colors.grey)),
                Text(date, style: const TextStyle(fontSize: 10, color: Colors.grey)),
              ],
            ),
          ),
          _buildValueBox("Before Tax", before, boxColor, textColor),
          const SizedBox(width: 4),
          _buildValueBox("After Tax", after, boxColor, textColor),
          const SizedBox(width: 4),
          _buildValueBox("Tax Amount", tax, boxColor, textColor),
        ],
      ),
    );
  }

  Widget _buildValueBox(String label, String value, Color bgColor, Color textColor) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 4),
        decoration: BoxDecoration(color: bgColor, borderRadius: BorderRadius.circular(4)),
        child: Column(
          children: [
            Text(label, style: const TextStyle(fontSize: 8, color: Colors.black54)),
            const SizedBox(height: 2),
            Text(value, style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: textColor)),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButton(String title, String subTitle, Color color, IconData icon) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 4, offset: Offset(0, 2))],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
              if (subTitle.isNotEmpty)
                Text(subTitle, style: const TextStyle(color: Colors.white70, fontSize: 10)),
            ],
          ),
          Icon(icon, color: Colors.white),
        ],
      ),
    );
  }

  Widget _buildBottomNavBar(WidgetRef ref, int currentIndex) {
    return BottomNavigationBar(
      currentIndex: currentIndex,
      onTap: (index) => ref.read(navIndexProvider.notifier).state = index,
      selectedItemColor: const Color(0xFF006699),
      unselectedItemColor: Colors.grey,
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: "Home"),
        BottomNavigationBarItem(icon: Icon(Icons.account_circle_outlined), label: "Profile"),
      ],
    );
  }

  Widget _buildProfilePlaceholder() {
    return const Center(child: Text("Profile Screen"));
  }
}