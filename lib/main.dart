import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Adstacks Dashboard',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF4F46E5)),
        useMaterial3: true,
        fontFamily: 'Roboto',
      ),
      home: const DashboardScreen(),
    );
  }
}

// ─────────────────────────────────────────────────────
// MODELS
// ─────────────────────────────────────────────────────
class Project {
  final String title;
  final String subtitle;
  final Color color;
  Project(this.title, this.subtitle, this.color);
}

class Creator {
  final String name;
  final int artworks;
  final double rating;
  Creator(this.name, this.artworks, this.rating);
}

class Employee {
  final String name;
  final String role;
  final String email;
  final String status;
  Employee(this.name, this.role, this.email, this.status);
}

// ─────────────────────────────────────────────────────
// DASHBOARD SCREEN (root stateful widget)
// ─────────────────────────────────────────────────────
class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _selectedIndex = 0;

  final List<String> _pageTitles = [
    'Home', 'Employees', 'Attendance', 'Summary', 'Information', 'Settings',
  ];

  final List<Project> _projects = [
    Project('Technology behind the Blockchain', 'Project #1', Colors.blue),
    Project('AI-powered Analytics Platform', 'Project #2', Colors.purple),
    Project('Cloud Infrastructure Upgrade', 'Project #3', Colors.green),
    Project('Mobile App Redesign', 'Project #4', Colors.orange),
  ];

  final List<Creator> _creators = [
    Creator('@maddison_c21', 9821, 0.9),
    Creator('@karlwl902', 7032, 0.75),
    Creator('@dev_smith', 5410, 0.6),
    Creator('@techguru99', 4200, 0.5),
  ];

  final List<Employee> _employees = [
    Employee('Pooja Mishra', 'Admin', 'pooja@adstacks.in', 'Active'),
    Employee('Rahul Sharma', 'Developer', 'rahul@adstacks.in', 'Active'),
    Employee('Priya Gupta', 'Designer', 'priya@adstacks.in', 'On Leave'),
    Employee('Amit Patel', 'Manager', 'amit@adstacks.in', 'Active'),
    Employee('Sneha Roy', 'QA Engineer', 'sneha@adstacks.in', 'Inactive'),
  ];

  String _searchQuery = '';
  int _calendarMonth = 9; // October (0-indexed)
  int _calendarYear = 2023;
  int? _selectedDay;

  // Attendance data
  final Map<String, bool> _attendance = {};

  void _onNavTap(int index) {
    setState(() => _selectedIndex = index);
    if (MediaQuery.of(context).size.width < 768) {
      Navigator.of(context).pop();
    }
  }

  void _showLogoutDialog() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('Confirm Logout'),
        content: const Text('Are you sure you want to logout from Adstacks Dashboard?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(ctx).pop();
              _showSnack('Logged out successfully. See you soon!', Colors.red);
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red, foregroundColor: Colors.white),
            child: const Text('Logout'),
          ),
        ],
      ),
    );
  }

  void _showSnack(String msg, [Color? color]) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(msg),
        backgroundColor: color ?? const Color(0xFF4F46E5),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  // ── FIXED: Edit dialog now accepts index and updates _projects via setState
  void _showEditProjectDialog(int index) {
    final p = _projects[index];
    final titleCtrl = TextEditingController(text: p.title);
    final subCtrl = TextEditingController(text: p.subtitle);
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('Edit Project'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: titleCtrl,
              decoration: InputDecoration(
                labelText: 'Project Name',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: subCtrl,
              decoration: InputDecoration(
                labelText: 'Project Subtitle',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
          ElevatedButton(
            onPressed: () {
              if (titleCtrl.text.isNotEmpty) {
                setState(() {
                  _projects[index] = Project(titleCtrl.text, subCtrl.text, p.color);
                });
                Navigator.pop(ctx);
                _showSnack('Project "${titleCtrl.text}" updated!');
              }
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  void _showAddProjectDialog() {
    final titleCtrl = TextEditingController();
    final subCtrl = TextEditingController();
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('Add New Project'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: titleCtrl,
              decoration: InputDecoration(
                labelText: 'Project Title',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: subCtrl,
              decoration: InputDecoration(
                labelText: 'Project Subtitle',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
          ElevatedButton(
            onPressed: () {
              if (titleCtrl.text.isNotEmpty) {
                setState(() {
                  _projects.add(Project(titleCtrl.text, subCtrl.text, Colors.teal));
                });
                Navigator.pop(ctx);
                _showSnack('Project "${titleCtrl.text}" added!');
              }
            },
            child: const Text('Add Project'),
          ),
        ],
      ),
    );
  }

  Widget _buildPage() {
    switch (_selectedIndex) {
      case 0: return _buildHomePage();
      case 1: return _buildEmployeesPage();
      case 2: return _buildAttendancePage();
      case 3: return _buildSummaryPage();
      case 4: return _buildInformationPage();
      case 5: return _buildSettingsPage();
      default: return _buildHomePage();
    }
  }

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final isMobile = w < 768;

    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),
      drawer: isMobile
          ? Drawer(
              child: _SidebarWidget(
                selectedIndex: _selectedIndex,
                onNavTap: _onNavTap,
                onLogout: _showLogoutDialog,
              ),
            )
          : null,
      appBar: isMobile
          ? AppBar(
              backgroundColor: Colors.white,
              elevation: 1,
              title: Text(
                _pageTitles[_selectedIndex],
                style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.black87),
              ),
              iconTheme: const IconThemeData(color: Colors.black87),
              actions: [
                IconButton(icon: const Icon(Icons.notifications_outlined), onPressed: () => _showSnack('No new notifications')),
                const SizedBox(width: 8),
                Padding(
                  padding: const EdgeInsets.only(right: 12),
                  child: CircleAvatar(
                    radius: 16,
                    backgroundColor: const Color(0xFF4F46E5),
                    child: const Icon(Icons.person, color: Colors.white, size: 16),
                  ),
                ),
              ],
            )
          : null,
      body: Row(
        children: [
          if (!isMobile)
            SizedBox(
              width: 230,
              child: _SidebarWidget(
                selectedIndex: _selectedIndex,
                onNavTap: _onNavTap,
                onLogout: _showLogoutDialog,
              ),
            ),
          Expanded(
            child: Column(
              children: [
                if (!isMobile) _buildTopBar(),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(20),
                    child: _buildPage(),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ── TOP BAR ───────────────────────────────────────
  Widget _buildTopBar() {
    return Container(
      height: 64,
      color: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Row(
        children: [
          Text(_pageTitles[_selectedIndex],
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.black87)),
          const Spacer(),
          Container(
            width: 240,
            height: 38,
            decoration: BoxDecoration(
              color: const Color(0xFFF5F6FA),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.grey[200]!),
            ),
            child: TextField(
              onChanged: (v) => setState(() => _searchQuery = v),
              decoration: const InputDecoration(
                hintText: 'Search...',
                hintStyle: TextStyle(color: Colors.grey, fontSize: 13),
                prefixIcon: Icon(Icons.search, color: Colors.grey, size: 18),
                border: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(vertical: 10),
              ),
            ),
          ),
          const SizedBox(width: 16),
          IconButton(
            icon: const Icon(Icons.notifications_outlined, color: Colors.grey),
            tooltip: 'Notifications',
            onPressed: () => _showSnack('No new notifications'),
          ),
          IconButton(
            icon: const Icon(Icons.power_settings_new, color: Colors.grey),
            tooltip: 'Power',
            onPressed: _showLogoutDialog,
          ),
          const CircleAvatar(
            radius: 18,
            backgroundColor: Color(0xFF4F46E5),
            child: Icon(Icons.person, color: Colors.white, size: 18),
          ),
        ],
      ),
    );
  }

  // ─────────────────────────────────────────────────
  // HOME PAGE
  // ─────────────────────────────────────────────────
  Widget _buildHomePage() {
    return Column(
      children: [
        _HeroBannerWidget(onLearnMore: () => _showSnack('Opening Top Rating Project details...')),
        const SizedBox(height: 20),
        LayoutBuilder(builder: (ctx, constraints) {
          if (constraints.maxWidth < 600) {
            return Column(children: [
              _buildAllProjects(),
              const SizedBox(height: 16),
              _buildTopCreators(),
              const SizedBox(height: 16),
              _buildPerformanceChart(),
              const SizedBox(height: 16),
              _buildCalendarWidget(),
            ]);
          }
          return Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Expanded(flex: 2, child: Column(children: [
              _buildAllProjects(),
              const SizedBox(height: 16),
              _buildPerformanceChart(),
            ])),
            const SizedBox(width: 16),
            Expanded(child: Column(children: [
              _buildTopCreators(),
              const SizedBox(height: 16),
              _buildCalendarWidget(),
            ])),
          ]);
        }),
      ],
    );
  }

  // ── ALL PROJECTS ──────────────────────────────────
  Widget _buildAllProjects() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [
            const Text('All Projects', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const Spacer(),
            TextButton.icon(
              onPressed: _showAddProjectDialog,
              icon: const Icon(Icons.add, size: 16),
              label: const Text('Add Project'),
            ),
          ]),
          const SizedBox(height: 12),
          // FIXED: use List.generate to pass index to _projectItem
          ...List.generate(_projects.length, (i) => _projectItem(_projects[i], i)),
        ],
      ),
    );
  }

  // FIXED: accepts index, passes it to _showEditProjectDialog
  Widget _projectItem(Project p, int index) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Row(children: [
        Container(
          width: 40, height: 40,
          decoration: BoxDecoration(color: p.color.withValues(alpha: 0.15), borderRadius: BorderRadius.circular(8)),
          child: Icon(Icons.folder, color: p.color, size: 20),
        ),
        const SizedBox(width: 12),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(p.title, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500)),
          Text(p.subtitle, style: const TextStyle(fontSize: 11, color: Colors.grey)),
        ])),
        IconButton(
          icon: const Icon(Icons.edit_outlined, size: 18, color: Colors.grey),
          tooltip: 'Edit project',
          // FIXED: pass index instead of object
          onPressed: () => _showEditProjectDialog(index),
        ),
        IconButton(
          icon: const Icon(Icons.delete_outline, size: 18, color: Colors.redAccent),
          tooltip: 'Delete project',
          onPressed: () {
            showDialog(
              context: context,
              builder: (ctx) => AlertDialog(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                title: const Text('Delete Project'),
                content: Text('Delete "${p.title}"?'),
                actions: [
                  TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
                  ElevatedButton(
                    onPressed: () {
                      setState(() => _projects.removeAt(index));
                      Navigator.pop(ctx);
                      _showSnack('Project deleted', Colors.red);
                    },
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.red, foregroundColor: Colors.white),
                    child: const Text('Delete'),
                  ),
                ],
              ),
            );
          },
        ),
      ]),
    );
  }

  // ── TOP CREATORS ──────────────────────────────────
  Widget _buildTopCreators() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Top Creators', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          const Row(children: [
            Expanded(child: Text('Name', style: TextStyle(fontSize: 11, color: Colors.grey))),
            Text('Artworks', style: TextStyle(fontSize: 11, color: Colors.grey)),
            SizedBox(width: 16),
            SizedBox(width: 60, child: Text('Rating', style: TextStyle(fontSize: 11, color: Colors.grey))),
          ]),
          const Divider(),
          ..._creators.map((c) => InkWell(
            onTap: () => _showSnack('Viewing profile of ${c.name}'),
            borderRadius: BorderRadius.circular(8),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Row(children: [
                CircleAvatar(
                  radius: 16,
                  backgroundColor: const Color(0xFF4F46E5),
                  child: Text(c.name[1].toUpperCase(), style: const TextStyle(color: Colors.white, fontSize: 12)),
                ),
                const SizedBox(width: 8),
                Expanded(child: Text(c.name, style: const TextStyle(fontSize: 12))),
                Text('${c.artworks}', style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500)),
                const SizedBox(width: 16),
                SizedBox(
                  width: 60,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(3),
                    child: LinearProgressIndicator(
                      value: c.rating,
                      backgroundColor: Colors.blue[50],
                      valueColor: const AlwaysStoppedAnimation(Color(0xFF4F46E5)),
                      minHeight: 6,
                    ),
                  ),
                ),
              ]),
            ),
          )),
        ],
      ),
    );
  }

  // ── PERFORMANCE CHART ─────────────────────────────
  Widget _buildPerformanceChart() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [
            const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('Overall Performance', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              Text('The Years', style: TextStyle(fontSize: 12, color: Colors.grey)),
            ]),
            const Spacer(),
            Row(children: [
              Container(width: 12, height: 4, decoration: BoxDecoration(color: const Color(0xFF4F46E5), borderRadius: BorderRadius.circular(2))),
              const SizedBox(width: 4),
              const Text('Pending', style: TextStyle(fontSize: 11, color: Colors.grey)),
              const SizedBox(width: 12),
              Container(width: 12, height: 4, decoration: BoxDecoration(color: Colors.green, borderRadius: BorderRadius.circular(2))),
              const SizedBox(width: 4),
              const Text('Done', style: TextStyle(fontSize: 11, color: Colors.grey)),
            ]),
          ]),
          const SizedBox(height: 16),
          SizedBox(
            height: 200,
            child: LineChart(
              LineChartData(
                gridData: FlGridData(
                  show: true,
                  drawVerticalLine: false,
                  getDrawingHorizontalLine: (v) => FlLine(color: Colors.grey[100]!, strokeWidth: 1),
                ),
                borderData: FlBorderData(show: false),
                titlesData: FlTitlesData(
                  bottomTitles: AxisTitles(sideTitles: SideTitles(
                    showTitles: true,
                    getTitlesWidget: (v, _) {
                      const years = ['2015','2016','2017','2018','2019','2020'];
                      if (v.toInt() >= 0 && v.toInt() < years.length) {
                        return Padding(
                          padding: const EdgeInsets.only(top: 8),
                          child: Text(years[v.toInt()], style: const TextStyle(fontSize: 10, color: Colors.grey)),
                        );
                      }
                      return const Text('');
                    },
                  )),
                  leftTitles: AxisTitles(sideTitles: SideTitles(
                    showTitles: true,
                    reservedSize: 32,
                    getTitlesWidget: (v, _) => Text('${v.toInt()}', style: const TextStyle(fontSize: 10, color: Colors.grey)),
                  )),
                  topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                ),
                lineTouchData: LineTouchData(
                  touchTooltipData: LineTouchTooltipData(
                    getTooltipItems: (spots) => spots.map((s) => LineTooltipItem(
                      '${s.y.toInt()}',
                      TextStyle(color: s.bar.color, fontWeight: FontWeight.bold),
                    )).toList(),
                  ),
                ),
                lineBarsData: [
                  LineChartBarData(
                    spots: const [FlSpot(0,20),FlSpot(1,35),FlSpot(2,25),FlSpot(3,40),FlSpot(4,55),FlSpot(5,30)],
                    isCurved: true,
                    color: const Color(0xFF4F46E5),
                    barWidth: 2.5,
                    dotData: FlDotData(show: true, getDotPainter: (s,_,__,___) => FlDotCirclePainter(radius: 4, color: const Color(0xFF4F46E5), strokeWidth: 2, strokeColor: Colors.white)),
                    belowBarData: BarAreaData(show: true, color: const Color(0xFF4F46E5).withValues(alpha: 0.08)),
                  ),
                  LineChartBarData(
                    spots: const [FlSpot(0,10),FlSpot(1,20),FlSpot(2,15),FlSpot(3,30),FlSpot(4,20),FlSpot(5,25)],
                    isCurved: true,
                    color: Colors.green,
                    barWidth: 2.5,
                    dotData: FlDotData(show: true, getDotPainter: (s,_,__,___) => FlDotCirclePainter(radius: 4, color: Colors.green, strokeWidth: 2, strokeColor: Colors.white)),
                    belowBarData: BarAreaData(show: true, color: Colors.green.withValues(alpha: 0.08)),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ── CALENDAR ──────────────────────────────────────
  Widget _buildCalendarWidget() {
    final monthNames = ['Jan','Feb','Mar','Apr','May','Jun','Jul','Aug','Sep','Oct','Nov','Dec'];
    final daysInMonth = DateUtils.getDaysInMonth(_calendarYear, _calendarMonth + 1);
    final firstWeekday = DateTime(_calendarYear, _calendarMonth + 1, 1).weekday;
    final offset = firstWeekday - 1;

    List<Widget> dayWidgets = [];
    for (int i = 0; i < offset; i++) {
      dayWidgets.add(const SizedBox(width: 30, height: 30));
    }
    for (int d = 1; d <= daysInMonth; d++) {
      final isToday = d == DateTime.now().day && _calendarMonth == DateTime.now().month - 1 && _calendarYear == DateTime.now().year;
      final isSelected = _selectedDay == d;
      dayWidgets.add(GestureDetector(
        onTap: () {
          setState(() => _selectedDay = d);
          _showSnack('Selected: ${monthNames[_calendarMonth]} $d, $_calendarYear');
        },
        child: Container(
          width: 30, height: 30,
          decoration: BoxDecoration(
            color: isSelected ? const Color(0xFF4F46E5) : isToday ? const Color(0xFF4F46E5).withValues(alpha: 0.15) : Colors.transparent,
            borderRadius: BorderRadius.circular(15),
          ),
          child: Center(child: Text(
            '$d',
            style: TextStyle(
              fontSize: 11,
              fontWeight: isToday || isSelected ? FontWeight.bold : FontWeight.normal,
              color: isSelected ? Colors.white : isToday ? const Color(0xFF4F46E5) : Colors.black87,
            ),
          )),
        ),
      ));
    }

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('GENERAL 10:00 AM TO 7:00 PM', style: TextStyle(fontSize: 10, color: Colors.grey, letterSpacing: 0.5)),
          const SizedBox(height: 12),
          Row(children: [
            IconButton(
              icon: const Icon(Icons.chevron_left, size: 20),
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
              onPressed: () {
                setState(() {
                  _selectedDay = null;
                  if (_calendarMonth == 0) { _calendarMonth = 11; _calendarYear--; }
                  else _calendarMonth--;
                });
              },
            ),
            Expanded(child: Center(child: Text(
              '${monthNames[_calendarMonth]} $_calendarYear',
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
            ))),
            IconButton(
              icon: const Icon(Icons.chevron_right, size: 20),
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
              onPressed: () {
                setState(() {
                  _selectedDay = null;
                  if (_calendarMonth == 11) { _calendarMonth = 0; _calendarYear++; }
                  else _calendarMonth++;
                });
              },
            ),
          ]),
          const SizedBox(height: 8),
          Row(mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: ['Mo','Tu','We','Th','Fr','Sa','Su'].map((d) => SizedBox(
              width: 30,
              child: Center(child: Text(d, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.grey))),
            )).toList(),
          ),
          const SizedBox(height: 4),
          Wrap(spacing: 0, runSpacing: 0, children: dayWidgets),
          const SizedBox(height: 16),
          _calendarEventSection(
            title: 'Today Birthday',
            color: Colors.orange,
            count: 2,
            onTap: () => _showSnack('Sending birthday wishes! 🎂'),
            btnLabel: 'Birthday Wishing',
          ),
          const SizedBox(height: 12),
          _calendarEventSection(
            title: 'Anniversary',
            color: Colors.purple,
            count: 3,
            onTap: () => _showSnack('Sending anniversary wishes! 🎉'),
            btnLabel: 'Anniversary Wishing',
          ),
        ],
      ),
    );
  }

  Widget _calendarEventSection({required String title, required Color color, required int count, required VoidCallback onTap, required String btnLabel}) {
    return Column(children: [
      Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(color: color.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(10)),
        child: Row(children: [
          Icon(Icons.celebration, color: color, size: 16),
          const SizedBox(width: 6),
          Text(title, style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: color)),
          const Spacer(),
          Icon(Icons.star, color: color, size: 14),
        ]),
      ),
      const SizedBox(height: 8),
      Row(children: [
        ...List.generate(count, (i) => Padding(
          padding: const EdgeInsets.only(right: 4),
          child: CircleAvatar(radius: 14, backgroundColor: [Colors.orange, Colors.green, Colors.purple, Colors.pink][i % 4],
            child: const Icon(Icons.person, size: 14, color: Colors.white)),
        )),
        const Spacer(),
        Text('Total', style: TextStyle(fontSize: 12, color: Colors.grey[600])),
        const SizedBox(width: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(border: Border.all(color: Colors.grey[300]!), borderRadius: BorderRadius.circular(6)),
          child: Text('$count', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
        ),
      ]),
      const SizedBox(height: 8),
      SizedBox(width: double.infinity, child: OutlinedButton.icon(
        onPressed: onTap,
        icon: const Icon(Icons.favorite_border, size: 14),
        label: Text(btnLabel, style: const TextStyle(fontSize: 12)),
        style: OutlinedButton.styleFrom(
          foregroundColor: color,
          side: BorderSide(color: color.withValues(alpha: 0.4)),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
      )),
    ]);
  }

  // ─────────────────────────────────────────────────
  // EMPLOYEES PAGE
  // ─────────────────────────────────────────────────
  Widget _buildEmployeesPage() {
    final filtered = _employees.where((e) =>
      e.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
      e.role.toLowerCase().contains(_searchQuery.toLowerCase())).toList();

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          const Text('Employees', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const Spacer(),
          ElevatedButton.icon(
            onPressed: () => _showSnack('Add employee form coming soon'),
            icon: const Icon(Icons.person_add, size: 16),
            label: const Text('Add Employee'),
            style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF4F46E5), foregroundColor: Colors.white),
          ),
        ]),
        const SizedBox(height: 16),
        TextField(
          onChanged: (v) => setState(() => _searchQuery = v),
          decoration: InputDecoration(
            hintText: 'Search employees by name or role...',
            prefixIcon: const Icon(Icons.search, color: Colors.grey),
            filled: true, fillColor: const Color(0xFFF5F6FA),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide.none),
          ),
        ),
        const SizedBox(height: 16),
        if (filtered.isEmpty)
          const Center(child: Padding(
            padding: EdgeInsets.all(40),
            child: Text('No employees found.', style: TextStyle(color: Colors.grey)),
          ))
        else
          ...filtered.map((e) => _employeeCard(e)),
      ]),
    );
  }

  Widget _employeeCard(Employee e) {
    Color statusColor = e.status == 'Active' ? Colors.green : e.status == 'On Leave' ? Colors.orange : Colors.red;
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFF8F9FA),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Row(children: [
        CircleAvatar(
          radius: 22, backgroundColor: const Color(0xFF4F46E5),
          child: Text(e.name[0], style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        ),
        const SizedBox(width: 14),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(e.name, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
          Text(e.role, style: const TextStyle(fontSize: 12, color: Colors.grey)),
          Text(e.email, style: const TextStyle(fontSize: 11, color: Colors.blueAccent)),
        ])),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(color: statusColor.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(20)),
          child: Text(e.status, style: TextStyle(fontSize: 11, color: statusColor, fontWeight: FontWeight.w600)),
        ),
        const SizedBox(width: 8),
        IconButton(
          icon: const Icon(Icons.more_vert, size: 18, color: Colors.grey),
          onPressed: () => _showSnack('Options for ${e.name}'),
        ),
      ]),
    );
  }

  // ─────────────────────────────────────────────────
  // ATTENDANCE PAGE
  // ─────────────────────────────────────────────────
  Widget _buildAttendancePage() {
    return Column(children: [
      Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Text('Attendance Tracker', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 6),
          Text('Mark attendance for today — ${DateTime.now().day}/${DateTime.now().month}/${DateTime.now().year}',
              style: const TextStyle(color: Colors.grey, fontSize: 13)),
          const SizedBox(height: 20),
          ..._employees.map((e) {
            final key = e.name;
            final isPresent = _attendance[key];
            return Container(
              margin: const EdgeInsets.only(bottom: 10),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: isPresent == true ? Colors.green[50] : isPresent == false ? Colors.red[50] : const Color(0xFFF8F9FA),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: isPresent == true ? Colors.green[200]! : isPresent == false ? Colors.red[200]! : Colors.grey[200]!),
              ),
              child: Row(children: [
                CircleAvatar(
                  radius: 18, backgroundColor: const Color(0xFF4F46E5),
                  child: Text(e.name[0], style: const TextStyle(color: Colors.white, fontSize: 13)),
                ),
                const SizedBox(width: 12),
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(e.name, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
                  Text(e.role, style: const TextStyle(fontSize: 11, color: Colors.grey)),
                ])),
                Row(children: [
                  GestureDetector(
                    onTap: () => setState(() => _attendance[key] = true),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: isPresent == true ? Colors.green : Colors.transparent,
                        border: Border.all(color: Colors.green),
                        borderRadius: const BorderRadius.horizontal(left: Radius.circular(8)),
                      ),
                      child: Text('P', style: TextStyle(color: isPresent == true ? Colors.white : Colors.green, fontWeight: FontWeight.bold, fontSize: 12)),
                    ),
                  ),
                  GestureDetector(
                    onTap: () => setState(() => _attendance[key] = false),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: isPresent == false ? Colors.red : Colors.transparent,
                        border: Border.all(color: Colors.red),
                        borderRadius: const BorderRadius.horizontal(right: Radius.circular(8)),
                      ),
                      child: Text('A', style: TextStyle(color: isPresent == false ? Colors.white : Colors.red, fontWeight: FontWeight.bold, fontSize: 12)),
                    ),
                  ),
                ]),
              ]),
            );
          }),
          const SizedBox(height: 16),
          SizedBox(width: double.infinity, child: ElevatedButton.icon(
            onPressed: () {
              final present = _attendance.values.where((v) => v).length;
              final absent = _attendance.values.where((v) => !v).length;
              _showSnack('Attendance saved! ✅ Present: $present | Absent: $absent');
            },
            icon: const Icon(Icons.save),
            label: const Text('Save Attendance'),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF4F46E5), foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            ),
          )),
        ]),
      ),
    ]);
  }

  // ─────────────────────────────────────────────────
  // SUMMARY PAGE
  // ─────────────────────────────────────────────────
  Widget _buildSummaryPage() {
    final present = _attendance.values.where((v) => v).length;
    final absent = _attendance.values.where((v) => !v).length;
    return Column(children: [
      LayoutBuilder(builder: (ctx, constraints) {
        final isNarrow = constraints.maxWidth < 500;
        final cards = [
          _statCard('Total Projects', '${_projects.length}', Icons.folder, Colors.blue),
          _statCard('Employees', '${_employees.length}', Icons.people, Colors.purple),
          _statCard('Present Today', '$present', Icons.check_circle, Colors.green),
          _statCard('Absent Today', '$absent', Icons.cancel, Colors.red),
        ];
        if (isNarrow) return Column(children: cards.map((c) => Padding(padding: const EdgeInsets.only(bottom: 12), child: c)).toList());
        return GridView.count(crossAxisCount: 2, shrinkWrap: true, physics: const NeverScrollableScrollPhysics(),
          mainAxisSpacing: 12, crossAxisSpacing: 12, childAspectRatio: 2.5,
          children: cards);
      }),
      const SizedBox(height: 20),
      Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Text('Monthly Project Summary', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          SizedBox(height: 200, child: BarChart(BarChartData(
            gridData: FlGridData(show: true, drawVerticalLine: false, getDrawingHorizontalLine: (v) => FlLine(color: Colors.grey[100]!, strokeWidth: 1)),
            borderData: FlBorderData(show: false),
            titlesData: FlTitlesData(
              bottomTitles: AxisTitles(sideTitles: SideTitles(showTitles: true, getTitlesWidget: (v, _) {
                const months = ['Jan','Feb','Mar','Apr','May','Jun'];
                return Padding(padding: const EdgeInsets.only(top: 4), child: Text(months[v.toInt() % 6], style: const TextStyle(fontSize: 10, color: Colors.grey)));
              })),
              leftTitles: AxisTitles(sideTitles: SideTitles(showTitles: true, reservedSize: 30, getTitlesWidget: (v, _) => Text('${v.toInt()}', style: const TextStyle(fontSize: 10, color: Colors.grey)))),
              topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
              rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
            ),
            barGroups: [
              BarChartGroupData(x: 0, barRods: [BarChartRodData(toY: 8, color: const Color(0xFF4F46E5), width: 16, borderRadius: BorderRadius.circular(4))]),
              BarChartGroupData(x: 1, barRods: [BarChartRodData(toY: 12, color: const Color(0xFF4F46E5), width: 16, borderRadius: BorderRadius.circular(4))]),
              BarChartGroupData(x: 2, barRods: [BarChartRodData(toY: 5, color: const Color(0xFF4F46E5), width: 16, borderRadius: BorderRadius.circular(4))]),
              BarChartGroupData(x: 3, barRods: [BarChartRodData(toY: 15, color: const Color(0xFF4F46E5), width: 16, borderRadius: BorderRadius.circular(4))]),
              BarChartGroupData(x: 4, barRods: [BarChartRodData(toY: 10, color: const Color(0xFF4F46E5), width: 16, borderRadius: BorderRadius.circular(4))]),
              BarChartGroupData(x: 5, barRods: [BarChartRodData(toY: 18, color: const Color(0xFF4F46E5), width: 16, borderRadius: BorderRadius.circular(4))]),
            ],
          ))),
        ]),
      ),
    ]);
  }

  Widget _statCard(String label, String value, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
      child: Row(children: [
        Container(width: 44, height: 44, decoration: BoxDecoration(color: color.withValues(alpha: 0.12), borderRadius: BorderRadius.circular(10)),
          child: Icon(icon, color: color, size: 22)),
        const SizedBox(width: 14),
        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(value, style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: color)),
          Text(label, style: const TextStyle(fontSize: 12, color: Colors.grey)),
        ]),
      ]),
    );
  }

  // ─────────────────────────────────────────────────
  // INFORMATION PAGE
  // ─────────────────────────────────────────────────
  Widget _buildInformationPage() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Text('About Adstacks', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        const Text('Adstacks Media is a digital media company focused on performance marketing and technology solutions.',
            style: TextStyle(color: Colors.grey, fontSize: 14)),
        const SizedBox(height: 24),
        _infoItem(Icons.business, 'Company', 'Adstacks Media Pvt. Ltd.'),
        _infoItem(Icons.email, 'Email', 'hr@adstacks.in'),
        _infoItem(Icons.phone, 'Phone', '+91 98765 43210'),
        _infoItem(Icons.location_on, 'Location', 'New Delhi, India'),
        _infoItem(Icons.access_time, 'Office Hours', '10:00 AM – 7:00 PM (Mon–Sat)'),
        const SizedBox(height: 24),
        const Divider(),
        const SizedBox(height: 16),
        const Text('Quick Actions', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        const SizedBox(height: 12),
        Wrap(spacing: 12, runSpacing: 12, children: [
          ElevatedButton.icon(
            onPressed: () => _showSnack('Opening company handbook...'),
            icon: const Icon(Icons.menu_book, size: 16),
            label: const Text('Handbook'),
            style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF4F46E5), foregroundColor: Colors.white),
          ),
          OutlinedButton.icon(
            onPressed: () => _showSnack('Opening HR portal...'),
            icon: const Icon(Icons.people_outline, size: 16),
            label: const Text('HR Portal'),
          ),
          OutlinedButton.icon(
            onPressed: () => _showSnack('Opening IT support...'),
            icon: const Icon(Icons.support_agent, size: 16),
            label: const Text('IT Support'),
          ),
        ]),
      ]),
    );
  }

  Widget _infoItem(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(children: [
        Icon(icon, size: 20, color: const Color(0xFF4F46E5)),
        const SizedBox(width: 12),
        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(label, style: const TextStyle(fontSize: 11, color: Colors.grey)),
          Text(value, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
        ]),
      ]),
    );
  }

  // ─────────────────────────────────────────────────
  // SETTINGS PAGE
  // ─────────────────────────────────────────────────
  bool _notificationsEnabled = true;
  bool _darkMode = false;
  bool _emailAlerts = true;
  String _selectedLanguage = 'English';

  Widget _buildSettingsPage() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Text('Settings', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        const SizedBox(height: 24),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(color: const Color(0xFFF5F6FA), borderRadius: BorderRadius.circular(12)),
          child: Row(children: [
            const CircleAvatar(radius: 28, backgroundColor: Color(0xFF4F46E5), child: Icon(Icons.person, color: Colors.white, size: 26)),
            const SizedBox(width: 16),
            const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('Pooja Mishra', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              Text('Admin · hr@adstacks.in', style: TextStyle(color: Colors.grey, fontSize: 13)),
            ])),
            TextButton(onPressed: () => _showSnack('Edit profile coming soon'), child: const Text('Edit')),
          ]),
        ),
        const SizedBox(height: 24),
        const Text('Preferences', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: Colors.grey)),
        const SizedBox(height: 12),
        _settingsToggle('Push Notifications', 'Receive real-time alerts', Icons.notifications, _notificationsEnabled,
            (v) => setState(() => _notificationsEnabled = v)),
        _settingsToggle('Dark Mode', 'Switch to dark theme', Icons.dark_mode, _darkMode,
            (v) { setState(() => _darkMode = v); _showSnack('Dark mode ${v ? "enabled" : "disabled"} (restart required)'); }),
        _settingsToggle('Email Alerts', 'Get updates via email', Icons.email, _emailAlerts,
            (v) => setState(() => _emailAlerts = v)),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(border: Border.all(color: Colors.grey[200]!), borderRadius: BorderRadius.circular(10)),
          child: Row(children: [
            const Icon(Icons.language, color: Color(0xFF4F46E5)),
            const SizedBox(width: 12),
            const Expanded(child: Text('Language', style: TextStyle(fontWeight: FontWeight.w500))),
            DropdownButton<String>(
              value: _selectedLanguage,
              underline: const SizedBox(),
              items: ['English', 'Hindi', 'Gujarati', 'Tamil'].map((l) =>
                DropdownMenuItem(value: l, child: Text(l))).toList(),
              onChanged: (v) { if (v != null) setState(() { _selectedLanguage = v; _showSnack('Language changed to $v'); }); },
            ),
          ]),
        ),
        const SizedBox(height: 24),
        const Text('Account', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: Colors.grey)),
        const SizedBox(height: 12),
        _settingsAction('Change Password', Icons.lock_outline, () => _showSnack('Change password coming soon')),
        _settingsAction('Privacy Policy', Icons.privacy_tip_outlined, () => _showSnack('Opening privacy policy...')),
        _settingsAction('Terms of Service', Icons.description_outlined, () => _showSnack('Opening terms of service...')),
        const SizedBox(height: 8),
        _settingsAction('Logout', Icons.logout, _showLogoutDialog, color: Colors.red),
      ]),
    );
  }

  Widget _settingsToggle(String title, String subtitle, IconData icon, bool value, ValueChanged<bool> onChanged) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(border: Border.all(color: Colors.grey[200]!), borderRadius: BorderRadius.circular(10)),
      child: Row(children: [
        Icon(icon, color: const Color(0xFF4F46E5), size: 20),
        const SizedBox(width: 12),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(title, style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 14)),
          Text(subtitle, style: const TextStyle(fontSize: 11, color: Colors.grey)),
        ])),
        Switch(value: value, onChanged: onChanged, activeColor: const Color(0xFF4F46E5)),
      ]),
    );
  }

  Widget _settingsAction(String label, IconData icon, VoidCallback onTap, {Color? color}) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        decoration: BoxDecoration(border: Border.all(color: Colors.grey[200]!), borderRadius: BorderRadius.circular(10)),
        child: Row(children: [
          Icon(icon, color: color ?? const Color(0xFF4F46E5), size: 20),
          const SizedBox(width: 12),
          Text(label, style: TextStyle(fontWeight: FontWeight.w500, fontSize: 14, color: color)),
          const Spacer(),
          Icon(Icons.chevron_right, color: Colors.grey[400], size: 18),
        ]),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────
// SIDEBAR WIDGET
// ─────────────────────────────────────────────────────
class _SidebarWidget extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onNavTap;
  final VoidCallback onLogout;

  const _SidebarWidget({required this.selectedIndex, required this.onNavTap, required this.onLogout});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: SingleChildScrollView(
        child: Column(children: [
          const SizedBox(height: 28),
          Row(mainAxisAlignment: MainAxisAlignment.center, children: [
            Container(width: 32, height: 32, decoration: BoxDecoration(color: const Color(0xFF4F46E5), borderRadius: BorderRadius.circular(8)),
              child: const Center(child: Text('AS', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13)))),
            const SizedBox(width: 8),
            const Text('Adstacks', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF4F46E5))),
          ]),
          const SizedBox(height: 24),
          const CircleAvatar(radius: 28, backgroundColor: Color(0xFF4F46E5),
            child: Icon(Icons.person, color: Colors.white, size: 28)),
          const SizedBox(height: 8),
          const Text('Pooja Mishra', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
          const Text('Admin', style: TextStyle(color: Colors.grey, fontSize: 12)),
          const SizedBox(height: 24),
          _navItem(context, Icons.home_outlined, 'Home', 0),
          _navItem(context, Icons.people_outline, 'Employees', 1),
          _navItem(context, Icons.list_alt_outlined, 'Attendance', 2),
          _navItem(context, Icons.bar_chart, 'Summary', 3),
          _navItem(context, Icons.info_outline, 'Information', 4),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: Row(children: [
              Text('WORKSPACES', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.grey, letterSpacing: 1)),
              Spacer(),
              Icon(Icons.add, size: 16, color: Colors.grey),
            ]),
          ),
          _workspaceItem('Adstacks'),
          _workspaceItem('Finance'),
          const SizedBox(height: 16),
          _navItem(context, Icons.settings_outlined, 'Settings', 5),
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 3),
            child: ListTile(
              leading: const Icon(Icons.logout, color: Colors.red, size: 20),
              title: const Text('Logout', style: TextStyle(color: Colors.red, fontSize: 14)),
              onTap: onLogout,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              dense: true,
            ),
          ),
          const SizedBox(height: 24),
        ]),
      ),
    );
  }

  Widget _navItem(BuildContext context, IconData icon, String title, int index) {
    final isActive = selectedIndex == index;
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 3),
      decoration: BoxDecoration(
        color: isActive ? const Color(0xFF4F46E5).withValues(alpha: 0.1) : Colors.transparent,
        borderRadius: BorderRadius.circular(10),
      ),
      child: ListTile(
        dense: true,
        leading: Icon(icon, color: isActive ? const Color(0xFF4F46E5) : Colors.grey, size: 20),
        title: Text(title, style: TextStyle(
          color: isActive ? const Color(0xFF4F46E5) : Colors.grey[700],
          fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
          fontSize: 14,
        )),
        onTap: () => onNavTap(index),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  Widget _workspaceItem(String name) {
    return ListTile(
      dense: true,
      contentPadding: const EdgeInsets.symmetric(horizontal: 20),
      leading: const Icon(Icons.folder_outlined, size: 18, color: Colors.grey),
      title: Text(name, style: const TextStyle(fontSize: 13, color: Colors.black87)),
      trailing: const Icon(Icons.check, size: 16, color: Color(0xFF4F46E5)),
      onTap: () {},
    );
  }
}

// ─────────────────────────────────────────────────────
// HERO BANNER
// ─────────────────────────────────────────────────────
class _HeroBannerWidget extends StatelessWidget {
  final VoidCallback onLearnMore;
  const _HeroBannerWidget({required this.onLearnMore});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      constraints: const BoxConstraints(minHeight: 160),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF1a237e), Color(0xFF4a148c)],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      padding: const EdgeInsets.all(24),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(color: Colors.orange, borderRadius: BorderRadius.circular(4)),
          child: const Text('ETHEREUM 2.0', style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
        ),
        const SizedBox(height: 10),
        const Text('Top Rating Project', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
        const SizedBox(height: 4),
        const Text('Trending project and high rating\nProject Created by team.', style: TextStyle(color: Colors.white70, fontSize: 13, height: 1.5)),
        const SizedBox(height: 16),
        ElevatedButton(
          onPressed: onLearnMore,
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.white, foregroundColor: const Color(0xFF4F46E5),
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            elevation: 0,
          ),
          child: const Text('Learn More', style: TextStyle(fontWeight: FontWeight.bold)),
        ),
      ]),
    );
  }
}