import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:periodic_table/data/elements_data.dart';
import '../models/detail_sheet.dart';
import '../models/element.dart';
import '../models/element_cell.dart';
import 'about_us.dart';

class PeriodicTableScreen extends StatefulWidget {
  const PeriodicTableScreen({super.key});

  @override
  State<PeriodicTableScreen> createState() => _PeriodicTableScreenState();
}

class _PeriodicTableScreenState extends State<PeriodicTableScreen> {
  String? _selectedCategory;
  String _searchQuery = '';
  final TextEditingController _searchCtrl = TextEditingController();

  bool _isHighlighted(ChemicalElement el) {
    if (_searchQuery.isNotEmpty) {
      final q = _searchQuery.toLowerCase();
      return el.name.toLowerCase().contains(q) ||
          el.symbol.toLowerCase().contains(q) ||
          el.atomicNumber.toString().contains(q);
    }
    if (_selectedCategory != null) return el.category == _selectedCategory;
    return true;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0E1A),
      appBar: AppBar(
        leading: Container(
          height: 40.0,
          width: 40.0,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(5.0),
            border: Border.all(color: Colors.lightBlueAccent),
            image: const DecorationImage(
              image: AssetImage("assets/icon/surjyoit.png"),
            ),
          ),
        ),
        title: const Center(
          child: Text(
            "Power by - Surjyo IT",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 25.0,
              color: Colors.white,
            ),
          ),
        ),
        actions: [
          IconButton(
              onPressed: (){
                Get.to(()=> AboutUs());
              },
              icon: const Icon(Icons.info_outline, color: Colors.white, size: 30.0),
          ),
          const SizedBox(width: 15.0),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            _buildSearchBar(),
            _buildLegend(),
            Expanded(
              child: InteractiveViewer(
                minScale: 0.01,
                maxScale: 3.5,
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: SingleChildScrollView(
                    child: Padding(
                      padding: const EdgeInsets.all(8),
                      child: _buildTable(),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
      child: Row(
        children: const [
          Text(
            'Periodic Table',
            style: TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.2,
            ),
          ),
          Spacer(),
          Text(
            '118 Elements',
            style: TextStyle(color: Colors.white38, fontSize: 13),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: TextField(
        controller: _searchCtrl,
        style: const TextStyle(color: Colors.white),
        decoration: InputDecoration(
          hintText: 'Search element name, symbol or number…',
          hintStyle: const TextStyle(color: Colors.white38, fontSize: 13),
          prefixIcon: const Icon(Icons.search, color: Colors.white38, size: 20),
          suffixIcon: _searchQuery.isNotEmpty
              ? IconButton(
            icon: const Icon(Icons.clear, color: Colors.white38, size: 18),
            onPressed: () {
              _searchCtrl.clear();
              setState(() => _searchQuery = '');
            },
          )
              : null,
          filled: true,
          fillColor: const Color(0xFF151C30),
          contentPadding: const EdgeInsets.symmetric(vertical: 10),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide.none,
          ),
        ),
        onChanged: (v) => setState(() => _searchQuery = v),
      ),
    );
  }

  Widget _buildLegend() {
    return SizedBox(
      height: 36,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 10),
        children: [
          _legendChip('All', null),
          ...categoryColors.keys.map((cat) => _legendChip(cat, cat)),
        ],
      ),
    );
  }

  Widget _legendChip(String label, String? cat) {
    final selected = _selectedCategory == cat && _searchQuery.isEmpty;
    final color = cat == null ? Colors.white24 : categoryColor(cat);
    return GestureDetector(
      onTap: () => setState(() {
        _selectedCategory = cat;
        _searchCtrl.clear();
        _searchQuery = '';
      }),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        margin: const EdgeInsets.only(right: 6, top: 4, bottom: 4),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        decoration: BoxDecoration(
          color: selected ? color.withOpacity(0.35) : const Color(0xFF151C30),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: selected ? color : Colors.white12,
            width: selected ? 1.5 : 1,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: selected ? color : Colors.white54,
            fontSize: 11,
            fontWeight: selected ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ),
    );
  }

  Widget _buildTable() {
    final Map<String, ChemicalElement> grid = {};
    for (final el in elements) {
      grid['${el.period}-${el.group}'] = el;
    }

    const double cellSize = 58;
    const double gap = 2;
    const int numGroups = 18;

    // Extra gap (in pixels) inserted between period 7 and the Lanthanides/Actinides rows.
    const double separatorGap = 24;

    // Converts a data-period (1–9) to a pixel top offset.
    // Periods 8 & 9 (Lanthanides / Actinides) are pushed down by separatorGap.
    double topFor(int period) {
      final base = 24 + (period - 1) * (cellSize + gap);
      return period >= 8 ? base + separatorGap : base;
    }

    final tableWidth  = numGroups * (cellSize + gap) + 30.0;
    final tableHeight = 9 * (cellSize + gap) + separatorGap + 34.0;

    final periodLabels = {
      1: '1', 2: '2', 3: '3', 4: '4', 5: '5',
      6: '6', 7: '7', 8: 'La', 9: 'Ac',
    };

    return SizedBox(
      width: tableWidth + 40,
      height: tableHeight,
      child: Stack(
        children: [
          // ── Group header numbers ──────────────────────────────────────
          for (int g = 1; g <= numGroups; g++)
            Positioned(
              left: 38 + (g - 1) * (cellSize + gap),
              top: 0,
              width: cellSize,
              height: 22,
              child: Center(
                child: Text('$g',
                    style: const TextStyle(
                        color: Colors.white30, fontSize: 10)),
              ),
            ),

          // ── Period labels ─────────────────────────────────────────────
          for (int p = 1; p <= 9; p++)
            Positioned(
              left: 0,
              top: topFor(p),
              width: 32,
              height: cellSize,
              child: Center(
                child: Text(periodLabels[p] ?? '$p',
                    style: const TextStyle(
                        color: Colors.white30, fontSize: 10)),
              ),
            ),

          // // ── Separator line between period 7 and Ln row ───────────────
          // Positioned(
          //   left: 0,
          //   top: topFor(7) + cellSize + (separatorGap / 2) - 0.5,
          //   width: tableWidth + 40,
          //   height: 1,
          //   child: Container(color: Colors.white12),
          // ),

          // ── Placeholder arrows in period 6 & 7 columns 3–11 ──────────
          Positioned(
            left: 38 + 2 * (cellSize + gap),
            top: topFor(6),
            width: 9 * (cellSize + gap),
            height: cellSize,
            child: const Center(
              child: Text('57 – 71  ↓',
                  style: TextStyle(color: Colors.white24, fontSize: 10)),
            ),
          ),
          Positioned(
            left: 38 + 2 * (cellSize + gap),
            top: topFor(7),
            width: 9 * (cellSize + gap),
            height: cellSize,
            child: const Center(
              child: Text('89 – 103  ↓',
                  style: TextStyle(color: Colors.white24, fontSize: 10)),
            ),
          ),

          // ── Element cells ─────────────────────────────────────────────
          for (int p = 1; p <= 9; p++)
            for (int g = 1; g <= numGroups; g++)
              if (grid.containsKey('$p-$g'))
                Positioned(
                  left: 38 + (g - 1) * (cellSize + gap),
                  top: topFor(p),
                  width: cellSize,
                  height: cellSize,
                  child: ElementCell(
                    element: grid['$p-$g']!,
                    highlighted: _isHighlighted(grid['$p-$g']!),
                    onTap: () => _showDetail(grid['$p-$g']!),
                  ),
                ),
        ],
      ),
    );
  }

  void _showDetail(ChemicalElement el) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (_) => ElementDetailSheet(element: el),
    );
  }
}