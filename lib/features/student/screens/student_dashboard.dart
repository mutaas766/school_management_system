import 'package:flutter/material.dart';

class StudentDashboard extends StatelessWidget {
  const StudentDashboard({super.key});

  // ── Theme (mirrors AdminDashboard) ───────────────────────
  static const Color black         = Color(0xFF000000);
  static const Color darkSurface   = Color(0xFF111111);
  static const Color darkCard      = Color(0xFF1A1A1A);
  static const Color white         = Color(0xFFFFFFFF);
  static const Color textPrimary   = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xFF888888);
  static const Color dividerColor  = Color(0xFF2A2A2A);

  // Vivid card colors (same palette as admin)
  static const Color cardRed    = Color(0xFFE53935);
  static const Color cardPink   = Color(0xFFD81B60);
  static const Color cardViolet = Color(0xFF8E24AA);
  static const Color cardIndigo = Color(0xFF3949AB);
  static const Color cardTeal   = Color(0xFF00897B);
  static const Color cardGreen  = Color(0xFF43A047);
  static const Color cardAmber  = Color(0xFFFB8C00);
  static const Color cardBlue   = Color(0xFF1E88E5);

  @override
  Widget build(BuildContext context) {
    final cards = [
      _CardItem('Profile',       Icons.person,        cardRed),
      _CardItem('Attendance',    Icons.check_circle,  cardPink),
      _CardItem('Classes',       Icons.class_,        cardViolet),
      _CardItem('Grades',        Icons.grade,         cardIndigo),
      _CardItem('Subjects',      Icons.menu_book,     cardTeal),
      _CardItem('Timetable',     Icons.schedule,      cardGreen),
      _CardItem('Announcements', Icons.campaign,      cardAmber),
      _CardItem('Fees',          Icons.payments,      cardBlue),
    ];

    return Scaffold(
      backgroundColor: black,
      body: Row(
        children: [
          // ── Pinned Left Navigation ──────────────────────
          _buildPinnedNav(context),

          // ── Main Content ────────────────────────────────
          Expanded(
            child: Column(
              children: [
                // Top bar
                _buildTopBar(context),
                // Body
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(16, 20, 16, 24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Welcome banner
                        _buildBanner(),
                        const SizedBox(height: 24),

                        // Section label
                        _sectionLabel('My Dashboard'),
                        const SizedBox(height: 14),

                        // Grid
                        GridView.builder(
                          itemCount: cards.length,
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 4,
                            crossAxisSpacing: 12,
                            mainAxisSpacing: 12,
                            childAspectRatio: 0.95,
                          ),
                          itemBuilder: (_, i) => _buildCard(cards[i]),
                        ),

                        const SizedBox(height: 28),
                        _buildFooter(),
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

  // ── Top Bar ──────────────────────────────────────────────
  Widget _buildTopBar(BuildContext context) {
    return Container(
      height: 56,
      color: darkSurface,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          // Back button
          IconButton(
            icon: const Icon(Icons.arrow_back, color: white, size: 20),
            onPressed: () => Navigator.pop(context),
          ),
          const Text(
            'Student Dashboard',
            style: TextStyle(
              color: white,
              fontSize: 20,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.3,
            ),
          ),
          const Spacer(),
          IconButton(
            icon: const Icon(Icons.notifications_none, color: white),
            onPressed: () {},
          ),
        ],
      ),
    );
  }

  // ── Pinned Left Nav ──────────────────────────────────────
  Widget _buildPinnedNav(BuildContext context) {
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
                colors: [Color(0xFF1A1A1A), Color(0xFF2A2A2A)],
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
                  child: const Icon(Icons.person, color: white, size: 24),
                ),
                const SizedBox(height: 10),
                const Text(
                  'Student',
                  style: TextStyle(
                    color: white,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Text(
                  'Student Portal',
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
                _navItem(Icons.dashboard,    'Dashboard',     true,  () {}),
                _navItem(Icons.person,       'Profile',       false, () {}),
                _navItem(Icons.check_circle, 'Attendance',    false, () {}),
                _navItem(Icons.class_,       'Classes',       false, () {}),
                _navItem(Icons.grade,        'Grades',        false, () {}),
                _navItem(Icons.menu_book,    'Subjects',      false, () {}),
                _navItem(Icons.schedule,     'Timetable',     false, () {}),
                _navItem(Icons.payments,     'Fees',          false, () {}),
                _navItem(Icons.settings,     'Settings',      false, () {}),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  child: Divider(color: Color(0xFF2A2A2A)),
                ),
              ],
            ),
          ),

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
        border: isActive ? Border.all(color: Colors.white24) : null,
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
            fontWeight: isActive ? FontWeight.w600 : FontWeight.normal,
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
                  'Hello, Student 👋',
                  style: TextStyle(
                    color: white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 0.3,
                  ),
                ),
                SizedBox(height: 6),
                Text(
                  'Track your progress and stay on top',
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

  // ── Dashboard Card ───────────────────────────────────────
  Widget _buildCard(_CardItem item) {
    return Container(
      decoration: BoxDecoration(
        color: item.color,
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
            width: 52,
            height: 52,
            decoration: const BoxDecoration(
              color: Colors.black26,
              shape: BoxShape.circle,
            ),
            child: Icon(item.icon, color: white, size: 26),
          ),
          const SizedBox(height: 10),
          Text(
            item.title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: white,
              fontSize: 13,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.2,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ],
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

  // ── Section label ────────────────────────────────────────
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

// ── Data model ───────────────────────────────────────────────
class _CardItem {
  final String title;
  final IconData icon;
  final Color color;
  const _CardItem(this.title, this.icon, this.color);
}