import 'package:flutter/material.dart';
import '../../auth/services/auth_service.dart';
import '../../auth/screens/login_screen.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {

  // ── Theme ────────────────────────────────────────────────
  static const Color black         = Color(0xFF000000);
  static const Color darkSurface   = Color(0xFF111111);
  static const Color darkCard      = Color(0xFF1A1A1A);
  static const Color white         = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xFF888888);
  static const Color dividerColor  = Color(0xFF2A2A2A);

  // ── Logout ───────────────────────────────────────────────
  Future<void> _logout() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: darkCard,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: dividerColor),
        ),
        title: const Text('Logout',
            style: TextStyle(color: white, fontWeight: FontWeight.bold)),
        content: const Text('Are you sure you want to log out?',
            style: TextStyle(color: textSecondary)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel',
                style: TextStyle(color: textSecondary)),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Logout',
                style: TextStyle(
                    color: Color(0xFFE53935), fontWeight: FontWeight.w700)),
          ),
        ],
      ),
    );

    if (confirmed != true) return;

    await AuthService().logout();
    if (!mounted) return;
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const LoginScreen()),
      (_) => false,
    );
  }

  void _snack(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(msg, style: const TextStyle(color: white)),
      backgroundColor: darkCard,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
        side: const BorderSide(color: dividerColor),
      ),
    ));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: black,
      body: Row(
        children: [
          _buildPinnedNav(),
          Expanded(
            child: Column(
              children: [
                _buildTopBar(),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(24, 24, 24, 32),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _sectionLabel('Account'),
                        const SizedBox(height: 16),
                        Container(
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: darkSurface,
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(color: dividerColor),
                          ),
                          child: Row(
                            children: [
                              Container(
                                width: 44,
                                height: 44,
                                decoration: BoxDecoration(
                                  color: const Color(0xFFE53935).withOpacity(0.12),
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                      color: const Color(0xFFE53935).withOpacity(0.3)),
                                ),
                                child: const Icon(Icons.logout,
                                    color: Color(0xFFE53935), size: 20),
                              ),
                              const SizedBox(width: 16),
                              const Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text('Logout',
                                        style: TextStyle(
                                            color: white,
                                            fontSize: 15,
                                            fontWeight: FontWeight.w600)),
                                    SizedBox(height: 2),
                                    Text('Sign out of your account',
                                        style: TextStyle(
                                            color: textSecondary, fontSize: 12)),
                                  ],
                                ),
                              ),
                              TextButton(
                                onPressed: _logout,
                                style: TextButton.styleFrom(
                                  backgroundColor:
                                      const Color(0xFFE53935).withOpacity(0.1),
                                  shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(10)),
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 16, vertical: 10),
                                ),
                                child: const Text('Logout',
                                    style: TextStyle(
                                        color: Color(0xFFE53935),
                                        fontWeight: FontWeight.w700)),
                              ),
                            ],
                          ),
                        ),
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
  Widget _buildTopBar() {
    return Container(
      height: 56,
      color: darkSurface,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          const Text(
            'Settings',
            style: TextStyle(
                color: white,
                fontSize: 20,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.3),
          ),
          const Spacer(),
          IconButton(
            icon: const Icon(Icons.arrow_back, color: white),
            onPressed: () => Navigator.pop(context),
          ),
        ],
      ),
    );
  }

  // ── Pinned Left Nav ──────────────────────────────────────
  Widget _buildPinnedNav() {
    return Container(
      width: 200,
      color: darkSurface,
      child: Column(
        children: [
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
                  child: const Icon(Icons.settings, color: white, size: 24),
                ),
                const SizedBox(height: 10),
                const Text('Settings',
                    style: TextStyle(
                        color: white, fontSize: 14, fontWeight: FontWeight.bold)),
                const Text('Manage system',
                    style: TextStyle(color: Colors.white54, fontSize: 11)),
              ],
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(vertical: 8),
              children: [
                _navItem(Icons.logout, 'Logout', false, _logout),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.all(12),
            child: const Text('v1.0.0  •  School Mgmt',
                style: TextStyle(color: textSecondary, fontSize: 10),
                textAlign: TextAlign.center),
          ),
        ],
      ),
    );
  }

  Widget _navItem(
      IconData icon, String title, bool isActive, VoidCallback onTap) {
    final color = title == 'Logout'
        ? const Color(0xFFE53935)
        : (isActive ? white : textSecondary);
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: isActive ? Colors.white.withOpacity(0.1) : Colors.transparent,
        borderRadius: BorderRadius.circular(10),
        border: isActive ? Border.all(color: Colors.white24) : null,
      ),
      child: ListTile(
        dense: true,
        leading: Icon(icon, color: color, size: 18),
        title: Text(title,
            style: TextStyle(
                color: color,
                fontSize: 13,
                fontWeight: isActive ? FontWeight.w600 : FontWeight.normal)),
        onTap: onTap,
      ),
    );
  }

  // ── Helpers ──────────────────────────────────────────────
  Widget _sectionLabel(String title) {
    return Row(
      children: [
        Container(
          width: 4,
          height: 18,
          decoration: BoxDecoration(
              color: white, borderRadius: BorderRadius.circular(2)),
        ),
        const SizedBox(width: 10),
        Text(title.toUpperCase(),
            style: const TextStyle(
                color: Colors.white70,
                fontSize: 12,
                fontWeight: FontWeight.w700,
                letterSpacing: 1.4)),
      ],
    );
  }
}