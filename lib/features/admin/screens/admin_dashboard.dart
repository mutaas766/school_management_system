import 'package:flutter/material.dart';
import 'package:school_management/features/class/screens/add_class.dart';
import 'package:school_management/features/student/screens/student_dashboard.dart';
import 'package:school_management/features/subject/screens/add_subject_screen.dart';
import 'package:school_management/features/teacher/screens/addteacher.dart';
import 'package:school_management/services/dashboard_service.dart';
import 'package:school_management/features/student/screens/addStudentScreen.dart';
import 'package:school_management/features/student/screens/student_list_screen.dart';
import 'package:school_management/features/auth/screens/logout.dart';

class AdminDashboard extends StatefulWidget {
  const AdminDashboard({super.key});

  @override
  State<AdminDashboard> createState() => _AdminDashboardState();
}

class _AdminDashboardState extends State<AdminDashboard> {
  int studentsCount = 0;
  int teachersCount = 0;
  int classCount = 0;
  int attendanceRate = 0;
  bool isLoading = true;

  final DashboardService service = DashboardService();

  // ── Theme (Black & White base) ───────────────────────────
  static const Color black        = Color(0xFF000000);
  static const Color darkSurface  = Color(0xFF111111);
  static const Color darkCard     = Color(0xFF1A1A1A);
  static const Color white        = Color(0xFFFFFFFF);
  static const Color textPrimary  = Color(0xFFFFFFFF);
  static const Color textSecondary= Color(0xFF888888);
  static const Color dividerColor = Color(0xFF2A2A2A);

  // Vivid card accent colors
  static const Color cardRed     = Color(0xFFE53935);
  static const Color cardPink    = Color(0xFFD81B60);
  static const Color cardViolet  = Color(0xFF8E24AA);
  static const Color cardIndigo  = Color(0xFF3949AB);
  static const Color cardTeal    = Color(0xFF00897B);
  static const Color cardGreen   = Color(0xFF43A047);
  static const Color cardAmber   = Color(0xFFFB8C00);
  static const Color cardBlue    = Color(0xFF1E88E5);

  @override
  void initState() {
    super.initState();
    loadData();
  }

  Future<void> loadData() async {
    setState(() => isLoading = true);
    final students = await service.getStudentsCount();
    final teachers = await service.getTeachersCount();
    setState(() {
      studentsCount = students;
      teachersCount = teachers;
      isLoading = false;
    });
  }

  // ── Slider ───────────────────────────────────────────────
  Widget _schoolSlider() {
    return SizedBox(
      height: 160,
      child: PageView(
        children: [
          _sliderImage("assets/flutter_images/oip.jpg"),
          _sliderImage("assets/flutter_images/oip(1).jpg"),
          _sliderImage("assets/flutter_images/oip(2).jpg"),
          _sliderImage("assets/flutter_images/oip(3).jpg"),
        ],
      ),
    );
  }

  Widget _sliderImage(String image) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 5),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        image: DecorationImage(image: AssetImage(image), fit: BoxFit.cover),
      ),
    );
  }

  // ── Build ────────────────────────────────────────────────
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: black,
      // No drawer — navigation is now always pinned on the left
      body: Row(
        children: [
          // ── Pinned Left Navigation ──────────────────────
          _buildPinnedNav(),

          // ── Main Content ────────────────────────────────
          Expanded(
            child: Column(
              children: [
                // AppBar equivalent
                _buildTopBar(),
                // Body
                Expanded(
                  child: isLoading
                      ? const Center(
                          child: CircularProgressIndicator(color: white))
                      : SingleChildScrollView(
                          padding:
                              const EdgeInsets.fromLTRB(16, 20, 16, 0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _buildBanner(),
                              const SizedBox(height: 20),
                              _schoolSlider(),
                              const SizedBox(height: 24),
                              _sectionLabel('Statistics'),
                              const SizedBox(height: 14),
                              _buildStatsGrid(),
                              const SizedBox(height: 28),
                              _sectionLabel('Quick Actions'),
                              const SizedBox(height: 14),
                              _buildActionButtons(context),
                              const SizedBox(height: 28),
                              _buildFooter(),
                              const SizedBox(height: 24),
                            ],
                          ),
                        ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ── Top Bar (replaces AppBar) ────────────────────────────
  Widget _buildTopBar() {
    return Container(
      height: 56,
      color: darkSurface,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          const Text(
            'Admin Dashboard',
            style: TextStyle(
              color: white,
              fontSize: 20,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.3,
            ),
          ),
          const Spacer(),
          IconButton(
            icon: const Icon(Icons.refresh, color: white),
            onPressed: loadData,
          ),
        ],
      ),
    );
  }

  // ── Pinned Left Navigation ───────────────────────────────
  Widget _buildPinnedNav() {
    return Container(
      width: 200,
      color: darkSurface,
      child: Column(
        children: [
          // Header
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(16, 48, 16, 20),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color(0xFF1A1A1A),
                  Color(0xFF2A2A2A),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.1),
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white24, width: 2),
                  ),
                  child: const Icon(
                    Icons.admin_panel_settings,
                    color: white,
                    size: 24,
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  'School Admin',
                  style: TextStyle(
                    color: white,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Text(
                  'Administrator',
                  style: TextStyle(color: Colors.white54, fontSize: 11),
                ),
              ],
            ),
          ),

          // Nav items
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(vertical: 8),
              children: [
                _navItem(Icons.dashboard, 'Dashboard', true, () {}),
                _navItem(Icons.school, 'Students', false, () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => const StudentDashboard()),
                  );
                }),
                _navItem(Icons.class_, 'Classes', false, () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => const AddClassScreen()),
                  );
                }),
                _navItem(Icons.menu_book, 'Subjects', false, () {}),
                _navItem(Icons.check_circle, 'Attendance', false, () {}),
                _navItem(Icons.grade, 'Grades', false, () {}),
                _navItem(Icons.payments, 'Fees', false, () {}),
                _navItem(Icons.bar_chart, 'Reports', false, () {}),
                _navItem(Icons.settings, 'Settings', false, () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => const SettingsScreen()),
                  );
                }),
                const Padding(
                  padding:
                      EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  child: Divider(color: Color(0xFF2A2A2A)),
                ),
              ],
            ),
          ),

          // Footer
          Container(
            padding: const EdgeInsets.all(12),
            child: const Text(
              'v1.0.0  •  School Mgmt',
              style: TextStyle(color: textSecondary, fontSize: 10),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }

  Widget _navItem(
    IconData icon,
    String title,
    bool isActive,
    VoidCallback onTap,
  ) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: isActive ? Colors.white.withOpacity(0.1) : Colors.transparent,
        borderRadius: BorderRadius.circular(10),
        border: isActive
            ? Border.all(color: Colors.white24)
            : null,
      ),
      child: ListTile(
        dense: true,
        leading: Icon(icon,
            color: isActive ? white : textSecondary, size: 18),
        title: Text(
          title,
          style: TextStyle(
            color: isActive ? white : textSecondary,
            fontSize: 13,
            fontWeight:
                isActive ? FontWeight.w600 : FontWeight.normal,
          ),
        ),
        trailing: isActive
            ? Container(
                width: 3,
                height: 18,
                decoration: BoxDecoration(
                  color: white,
                  borderRadius: BorderRadius.circular(2),
                ),
              )
            : null,
        onTap: onTap,
      ),
    );
  }

  // ── Banner ───────────────────────────────────────────────
  Widget _buildBanner() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: darkCard,
        border: Border.all(color: Colors.white12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.5),
            blurRadius: 20,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  'Welcome Back 👋',
                  style: TextStyle(
                    color: white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 0.3,
                  ),
                ),
                SizedBox(height: 6),
                Text(
                  'Manage your school system easily',
                  style: TextStyle(color: Colors.white54, fontSize: 14),
                ),
              ],
            ),
          ),
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.08),
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white24),
            ),
            child: const Icon(Icons.school, color: white, size: 28),
          ),
        ],
      ),
    );
  }

  // ── Stats Grid ───────────────────────────────────────────
  Widget _buildStatsGrid() {
    final stats = [
      _StatItem('Students',   studentsCount.toString(),  Icons.school,       cardRed),
      _StatItem('Teachers',   teachersCount.toString(),  Icons.person,       cardPink),
      _StatItem('Classes',    classCount.toString(),     Icons.class_,       cardViolet),
      _StatItem('Subjects',   '12',                      Icons.menu_book,    cardIndigo),
      _StatItem('Attendance', '$attendanceRate%',        Icons.check_circle, cardTeal),
      _StatItem('Grades',     '8',                       Icons.grade,        cardGreen),
      _StatItem('Fees',       '120',                     Icons.payments,     cardAmber),
      _StatItem('Reports',    '15',                      Icons.bar_chart,    cardBlue),
    ];

    return GridView.builder(
      itemCount: stats.length,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        childAspectRatio: 0.85,
      ),
      itemBuilder: (_, i) => _buildStatCard(stats[i]),
    );
  }

  Widget _buildStatCard(_StatItem item) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: item.color,                         // solid vivid color
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: item.color.withOpacity(0.4),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: Colors.black26,
              shape: BoxShape.circle,
            ),
            child: Icon(item.icon, color: white, size: 20),
          ),
          const SizedBox(height: 8),
          Text(
            item.value,
            style: const TextStyle(
              color: white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            item.title,
            textAlign: TextAlign.center,
            style: const TextStyle(color: Colors.white70, fontSize: 11),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  // ── Quick Actions ────────────────────────────────────────
  Widget _buildActionButtons(BuildContext context) {
    final actions = [
      _ActionItem('Add Student', Icons.person_add, cardRed, () {
        Navigator.push(context,
            MaterialPageRoute(builder: (_) => const AddStudentScreen()));
      }),
      _ActionItem('Students', Icons.school, cardPink, () {
        Navigator.push(context,
            MaterialPageRoute(builder: (_) => const StudentListScreen()));
      }),
      _ActionItem('Add Subject', Icons.menu_book, cardViolet, () {
        Navigator.push(context,
            MaterialPageRoute(builder: (_) => const AddSubjectScreen()));
      }),
      _ActionItem('Add Teacher', Icons.badge, cardIndigo, () {
        Navigator.push(context,
            MaterialPageRoute(builder: (_) => const AddTeacherScreen()));
      }),
      _ActionItem('Create Class', Icons.class_, cardTeal, () {
        Navigator.push(context,
            MaterialPageRoute(builder: (_) => const AddClassScreen()));
      }),
      _ActionItem('Attendance', Icons.check_circle, cardGreen, () {}),
      _ActionItem('Grades',     Icons.grade,        cardAmber, () {}),
      _ActionItem('Fee Payments',Icons.payments,    cardBlue,  () {}),
      _ActionItem('Reports',    Icons.bar_chart,    cardRed,   () {}),
    ];

    return GridView.builder(
      itemCount: actions.length,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        childAspectRatio: 1.0,
      ),
      itemBuilder: (_, i) => _buildActionButton(actions[i]),
    );
  }

  Widget _buildActionButton(_ActionItem item) {
    return GestureDetector(
      onTap: item.onTap,
      child: Container(
        decoration: BoxDecoration(
          color: item.color,                       // solid vivid color
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(
              color: item.color.withOpacity(0.4),
              blurRadius: 8,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 42,
              height: 42,
              decoration: const BoxDecoration(
                color: Colors.black26,
                shape: BoxShape.circle,
              ),
              child: Icon(item.icon, color: white, size: 20),
            ),
            const SizedBox(height: 6),
            Text(
              item.label,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: white,
                fontSize: 11,
                fontWeight: FontWeight.w600,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }

  // ── Footer ───────────────────────────────────────────────
  Widget _buildFooter() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 16),
      decoration: BoxDecoration(
        color: darkSurface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: dividerColor),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.08),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.school, color: white, size: 18),
              ),
              const SizedBox(width: 10),
              const Text(
                'School Management System',
                style: TextStyle(
                  color: textPrimary,
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          const Divider(color: dividerColor),
          const SizedBox(height: 8),
          const Text(
            '© 2024 All rights reserved',
            style: TextStyle(color: textSecondary, fontSize: 12),
          ),
        ],
      ),
    );
  }

  Widget _sectionLabel(String title) {
    return Row(
      children: [
        Container(
          width: 4,
          height: 18,
          decoration: BoxDecoration(
            color: white,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        const SizedBox(width: 10),
        Text(
          title.toUpperCase(),
          style: const TextStyle(
            color: Colors.white70,
            fontSize: 12,
            fontWeight: FontWeight.w700,
            letterSpacing: 1.4,
          ),
        ),
      ],
    );
  }
}

// ── Data models ──────────────────────────────────────────────
class _StatItem {
  final String title, value;
  final IconData icon;
  final Color color;
  const _StatItem(this.title, this.value, this.icon, this.color);
}

class _ActionItem {
  final String label;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;
  const _ActionItem(this.label, this.icon, this.color, this.onTap);
}