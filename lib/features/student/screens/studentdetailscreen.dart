import 'package:flutter/material.dart';
import '../../../features/student/services/student_services.dart';

class StudentDetailsScreen extends StatefulWidget {
  final String studentId;

  const StudentDetailsScreen({super.key, required this.studentId});

  @override
  State<StudentDetailsScreen> createState() => _StudentDetailsScreenState();
}

class _StudentDetailsScreenState extends State<StudentDetailsScreen> {
  final StudentService service = StudentService();

  Map<String, dynamic>? studentData;
  bool loading = true;
  String? error;

  // Theme colors
  static const Color deepOrange = Color(0xFFFF5722);
  static const Color deepOrangeDark = Color(0xFFE64A19);
  static const Color deepOrangeLight = Color(0xFFFF8A65);
  static const Color deepOrangeGlow = Color(0x33FF5722);
  static const Color black = Color(0xFF121212);
  static const Color darkSurface = Color(0xFF1E1E1E);
  static const Color darkCard = Color(0xFF2A2A2A);
  static const Color darkCardAlt = Color(0xFF222222);
  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xFFB0B0B0);
  static const Color dividerColor = Color(0xFF333333);
  static const Color successGreen = Color(0xFF4CAF50);
  static const Color warningAmber = Color(0xFFFFC107);

  @override
  void initState() {
    super.initState();
    loadStudent();
  }

  Future<void> loadStudent() async {
    try {
      final data = await service.getStudentDetails(widget.studentId);
      setState(() {
        studentData = data;
        loading = false;
      });
    } catch (e) {
      setState(() {
        error = e.toString();
        loading = false;
      });
    }
  }

  String _formatDate(dynamic date) {
    if (date == null) return '—';
    if (date is DateTime) {
      return '${date.day.toString().padLeft(2, '0')} / '
          '${date.month.toString().padLeft(2, '0')} / '
          '${date.year}';
    }
    return date.toString();
  }

  String _getInitials(String? name) {
    if (name == null || name.isEmpty) return '?';
    final parts = name.trim().split(' ');
    if (parts.length >= 2) {
      return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    }
    return name[0].toUpperCase();
  }

  Color _statusColor(String? status) {
    switch (status?.toLowerCase()) {
      case 'active':
        return successGreen;
      case 'inactive':
        return Colors.red;
      case 'pending':
        return warningAmber;
      default:
        return textSecondary;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: black,
      appBar: AppBar(
        backgroundColor: darkSurface,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: textPrimary, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Student Details',
          style: TextStyle(
            color: textPrimary,
            fontSize: 20,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.3,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit_outlined, color: deepOrange),
            tooltip: 'Edit Student',
            onPressed: studentData == null
                ? null
                : () {
                    // Navigate to edit screen
                    // Navigator.push(context, MaterialPageRoute(
                    //   builder: (_) => EditStudentScreen(studentId: widget.studentId),
                    // ));
                  },
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(3),
          child: Container(
            height: 3,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [deepOrange, deepOrangeLight],
              ),
            ),
          ),
        ),
      ),
      body: loading
          ? const Center(child: CircularProgressIndicator(color: deepOrange))
          : error != null
              ? _buildErrorState()
              : studentData == null
                  ? _buildEmptyState()
                  : _buildBody(),
    );
  }

  Widget _buildErrorState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.error_outline, color: deepOrange, size: 52),
          const SizedBox(height: 16),
          const Text('Failed to load student',
              style: TextStyle(color: textPrimary, fontSize: 16, fontWeight: FontWeight.w600)),
          const SizedBox(height: 8),
          Text(error ?? '', style: const TextStyle(color: textSecondary, fontSize: 13)),
          const SizedBox(height: 24),
          ElevatedButton.icon(
            onPressed: () {
              setState(() { loading = true; error = null; });
              loadStudent();
            },
            icon: const Icon(Icons.refresh),
            label: const Text('Retry'),
            style: ElevatedButton.styleFrom(
              backgroundColor: deepOrange,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.person_off_outlined, color: textSecondary, size: 52),
          SizedBox(height: 16),
          Text('Student not found',
              style: TextStyle(color: textSecondary, fontSize: 16)),
        ],
      ),
    );
  }

  Widget _buildBody() {
    final d = studentData!;
    final name = d['name']?.toString() ?? 'Unknown';
    final status = d['status']?.toString() ?? 'Active';

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Avatar + Name Header ──────────────────────────────
          _buildProfileHeader(name, status, d),
          const SizedBox(height: 24),

          // ── Personal Info Section ─────────────────────────────
          _sectionLabel('Personal Information'),
          const SizedBox(height: 12),
          _buildInfoCard([
            _infoRow(Icons.badge_outlined, 'Admission Number',
                d['admission']?.toString()),
            _divider(),
            _infoRow(Icons.wc_outlined, 'Gender',
                d['gender']?.toString()),
            _divider(),
            _infoRow(Icons.cake_outlined, 'Birth Date',
                _formatDate(d['birth_date'])),
            _divider(),
            _infoRow(Icons.location_on_outlined, 'Address',
                d['address']?.toString()),
          ]),
          const SizedBox(height: 20),

          // ── Contact Info Section ──────────────────────────────
          _sectionLabel('Contact Information'),
          const SizedBox(height: 12),
          _buildInfoCard([
            _infoRow(Icons.phone_outlined, 'Phone',
                d['phone']?.toString()),
            _divider(),
            _infoRow(Icons.email_outlined, 'Email',
                d['email']?.toString()),
          ]),
          const SizedBox(height: 20),

          // ── Academic Info Section ─────────────────────────────
          _sectionLabel('Academic Information'),
          const SizedBox(height: 12),
          _buildInfoCard([
            _infoRow(Icons.class_outlined, 'Class',
                d['class_name']?.toString()),
            _divider(),
            _infoRow(Icons.supervisor_account_outlined, 'Guardian',
                d['guardian_name']?.toString()),
            _divider(),
            _infoRow(Icons.school_outlined, 'Academic Year',
                d['academic_year']?.toString()),
            _divider(),
            _infoRowStatus(status),
          ]),
          const SizedBox(height: 28),

          // ── Action Buttons ────────────────────────────────────
          _sectionLabel('Actions'),
          const SizedBox(height: 12),
          _buildActionButtons(),
          const SizedBox(height: 24),
        ],
      ),
    );
  }

  Widget _buildProfileHeader(
      String name, String status, Map<String, dynamic> d) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: darkCard,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: deepOrange.withOpacity(0.25)),
        boxShadow: [
          BoxShadow(
            color: deepOrange.withOpacity(0.08),
            blurRadius: 20,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          // Avatar
          Container(
            width: 72,
            height: 72,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: const LinearGradient(
                colors: [deepOrange, deepOrangeDark],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              boxShadow: [
                BoxShadow(
                  color: deepOrange.withOpacity(0.4),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Center(
              child: Text(
                _getInitials(name),
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1,
                ),
              ),
            ),
          ),
          const SizedBox(width: 16),
          // Name + meta
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    color: textPrimary,
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.2,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  studentData!['class_name']?.toString() ?? 'No Class',
                  style: const TextStyle(color: textSecondary, fontSize: 14),
                ),
                const SizedBox(height: 8),
                // Status badge
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: _statusColor(studentData!['status']?.toString())
                        .withOpacity(0.15),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: _statusColor(studentData!['status']?.toString())
                          .withOpacity(0.5),
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 7,
                        height: 7,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: _statusColor(studentData!['status']?.toString()),
                        ),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        studentData!['status']?.toString() ?? 'Active',
                        style: TextStyle(
                          color: _statusColor(studentData!['status']?.toString()),
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoCard(List<Widget> children) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: darkCard,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: dividerColor),
      ),
      child: Column(children: children),
    );
  }

  Widget _infoRow(IconData icon, String label, String? value) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: deepOrangeGlow,
              borderRadius: BorderRadius.circular(9),
            ),
            child: Icon(icon, color: deepOrange, size: 18),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    color: textSecondary,
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    letterSpacing: 0.3,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  value ?? '—',
                  style: const TextStyle(
                    color: textPrimary,
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _infoRowStatus(String status) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: deepOrangeGlow,
              borderRadius: BorderRadius.circular(9),
            ),
            child: const Icon(Icons.verified_outlined, color: deepOrange, size: 18),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Status',
                    style: TextStyle(
                        color: textSecondary,
                        fontSize: 12,
                        fontWeight: FontWeight.w500)),
                const SizedBox(height: 3),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: _statusColor(status).withOpacity(0.15),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                        color: _statusColor(status).withOpacity(0.5)),
                  ),
                  child: Text(
                    status,
                    style: TextStyle(
                      color: _statusColor(status),
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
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

  Widget _divider() => Divider(height: 1, color: dividerColor, indent: 16, endIndent: 16);

  Widget _buildActionButtons() {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: _actionButton(
                icon: Icons.edit_outlined,
                label: 'Edit',
                color: deepOrange,
                onTap: () {
                  // Navigator.push(...)
                },
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _actionButton(
                icon: Icons.calendar_month_outlined,
                label: 'Attendance',
                color: const Color(0xFF2196F3),
                onTap: () {
                  // Navigator.push(...)
                },
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: _actionButton(
                icon: Icons.grading_outlined,
                label: 'Grades',
                color: const Color(0xFF9C27B0),
                onTap: () {
                  // Navigator.push(...)
                },
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _actionButton(
                icon: Icons.payments_outlined,
                label: 'Fee Payments',
                color: successGreen,
                onTap: () {
                  // Navigator.push(...)
                },
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _actionButton({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: color.withOpacity(0.35)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: color.withOpacity(0.15),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: color, size: 22),
            ),
            const SizedBox(height: 8),
            Text(
              label,
              style: TextStyle(
                color: color,
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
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
            color: deepOrange,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        const SizedBox(width: 10),
        Text(
          title.toUpperCase(),
          style: const TextStyle(
            color: deepOrangeLight,
            fontSize: 12,
            fontWeight: FontWeight.w700,
            letterSpacing: 1.4,
          ),
        ),
      ],
    );
  }
}