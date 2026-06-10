import 'package:flutter/material.dart';
import '../../../features/student/services/student_services.dart';

class EditStudentScreen extends StatefulWidget {
  final Map<String, dynamic> student;

  const EditStudentScreen({
    super.key,
    required this.student,
  });

  @override
  State<EditStudentScreen> createState() => _EditStudentScreenState();
}

class _EditStudentScreenState extends State<EditStudentScreen> {
  final service = StudentService();

  // Theme colors — same as AddStudentScreen & StudentDetailsScreen
  static const Color deepOrange      = Color(0xFFFF5722);
  static const Color deepOrangeDark  = Color(0xFFE64A19);
  static const Color deepOrangeLight = Color(0xFFFF8A65);
  static const Color deepOrangeGlow  = Color(0x33FF5722);
  static const Color black           = Color(0xFF121212);
  static const Color darkSurface     = Color(0xFF1E1E1E);
  static const Color darkCard        = Color(0xFF2A2A2A);
  static const Color textPrimary     = Color(0xFFFFFFFF);
  static const Color textSecondary   = Color(0xFFB0B0B0);
  static const Color inputBorder     = Color(0xFF3A3A3A);
  static const Color dividerColor    = Color(0xFF333333);

  late TextEditingController studentIdCtrl;
  late TextEditingController fullNameCtrl;
  late TextEditingController classNameCtrl;
  late TextEditingController phoneCtrl;
  late TextEditingController genderCtrl;
  late TextEditingController addressCtrl;
  late TextEditingController parentNameCtrl;
  late TextEditingController parentPhoneCtrl;

  bool _saving = false;

  @override
  void initState() {
    super.initState();
    studentIdCtrl  = TextEditingController(text: widget.student['student_id']   ?? '');
    fullNameCtrl   = TextEditingController(text: widget.student['full_name']     ?? '');
    classNameCtrl  = TextEditingController(text: widget.student['class_name']    ?? '');
    phoneCtrl      = TextEditingController(text: widget.student['phone']         ?? '');
    genderCtrl     = TextEditingController(text: widget.student['gender']        ?? '');
    addressCtrl    = TextEditingController(text: widget.student['address']       ?? '');
    parentNameCtrl = TextEditingController(text: widget.student['parent_name']   ?? '');
    parentPhoneCtrl= TextEditingController(text: widget.student['parent_phone']  ?? '');
  }

  @override
  void dispose() {
    studentIdCtrl.dispose();
    fullNameCtrl.dispose();
    classNameCtrl.dispose();
    phoneCtrl.dispose();
    genderCtrl.dispose();
    addressCtrl.dispose();
    parentNameCtrl.dispose();
    parentPhoneCtrl.dispose();
    super.dispose();
  }

  Future<void> updateStudent() async {
    if (fullNameCtrl.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Full name is required'),
          backgroundColor: deepOrangeDark,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        ),
      );
      return;
    }

    setState(() => _saving = true);

    try {
      await service.updateStudent(
        id:          widget.student['id'],
        studentId:   studentIdCtrl.text,
        fullName:    fullNameCtrl.text,
        className:   classNameCtrl.text,
        phone:       phoneCtrl.text,
        gender:      genderCtrl.text,
        address:     addressCtrl.text,
        parentName:  parentNameCtrl.text,
        parentPhone: parentPhoneCtrl.text,
      );

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Text('Student updated successfully'),
            backgroundColor: Colors.green.shade700,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          ),
        );
        Navigator.pop(context, true); // return true so caller can refresh
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Update failed: $e'),
            backgroundColor: Colors.red.shade700,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _saving = false);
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
          'Edit Student',
          style: TextStyle(
            color: textPrimary,
            fontSize: 20,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.3,
          ),
        ),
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
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Student Information ───────────────────────────
            _sectionLabel('Student Information'),
            const SizedBox(height: 12),

            _buildTextField(
              controller: studentIdCtrl,
              label: 'Student ID',
              hint: 'e.g. STU-2024-001',
              icon: Icons.badge_outlined,
            ),
            const SizedBox(height: 16),

            _buildTextField(
              controller: fullNameCtrl,
              label: 'Full Name',
              hint: 'Enter full name',
              icon: Icons.person_outline,
            ),
            const SizedBox(height: 16),

            _buildTextField(
              controller: classNameCtrl,
              label: 'Class',
              hint: 'e.g. Grade 5A',
              icon: Icons.class_outlined,
            ),
            const SizedBox(height: 16),

            _buildTextField(
              controller: phoneCtrl,
              label: 'Phone',
              hint: 'Enter phone number',
              icon: Icons.phone_outlined,
              keyboardType: TextInputType.phone,
            ),
            const SizedBox(height: 16),

            _buildTextField(
              controller: genderCtrl,
              label: 'Gender',
              hint: 'Male / Female / Other',
              icon: Icons.wc_outlined,
            ),
            const SizedBox(height: 16),

            _buildTextField(
              controller: addressCtrl,
              label: 'Address',
              hint: 'Enter full address',
              icon: Icons.location_on_outlined,
              maxLines: 3,
            ),
            const SizedBox(height: 28),

            // ── Parent / Guardian ─────────────────────────────
            _sectionLabel('Parent / Guardian'),
            const SizedBox(height: 12),

            _buildTextField(
              controller: parentNameCtrl,
              label: 'Parent Name',
              hint: 'Enter parent full name',
              icon: Icons.supervisor_account_outlined,
            ),
            const SizedBox(height: 16),

            _buildTextField(
              controller: parentPhoneCtrl,
              label: 'Parent Phone',
              hint: 'Enter parent phone number',
              icon: Icons.phone_callback_outlined,
              keyboardType: TextInputType.phone,
            ),
            const SizedBox(height: 36),

            // ── Save Button ───────────────────────────────────
            SizedBox(
              width: double.infinity,
              height: 54,
              child: ElevatedButton(
                onPressed: _saving ? null : updateStudent,
                style: ElevatedButton.styleFrom(
                  backgroundColor: deepOrange,
                  foregroundColor: Colors.white,
                  disabledBackgroundColor: deepOrange.withOpacity(0.5),
                  elevation: 4,
                  shadowColor: deepOrange.withOpacity(0.5),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: _saving
                    ? const SizedBox(
                        width: 22,
                        height: 22,
                        child: CircularProgressIndicator(
                          color: Colors.white,
                          strokeWidth: 2.5,
                        ),
                      )
                    : const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.save_alt_rounded, size: 20),
                          SizedBox(width: 10),
                          Text(
                            'Update Student',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              letterSpacing: 0.5,
                            ),
                          ),
                        ],
                      ),
              ),
            ),
            const SizedBox(height: 24),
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

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData icon,
    TextInputType keyboardType = TextInputType.text,
    int maxLines = 1,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: textSecondary,
            fontSize: 13,
            fontWeight: FontWeight.w500,
            letterSpacing: 0.3,
          ),
        ),
        const SizedBox(height: 8),
        TextFormField(
          controller: controller,
          keyboardType: keyboardType,
          maxLines: maxLines,
          style: const TextStyle(color: textPrimary, fontSize: 15),
          cursorColor: deepOrange,
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: const TextStyle(color: textSecondary, fontSize: 14),
            prefixIcon: Icon(icon, color: deepOrange, size: 20),
            filled: true,
            fillColor: darkCard,
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: inputBorder),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: inputBorder),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: deepOrange, width: 1.5),
            ),
          ),
        ),
      ],
    );
  }
}