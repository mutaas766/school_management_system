import 'package:flutter/material.dart';
import 'package:school_management/features/student/services/student_services.dart';

class AddGuardianScreen extends StatefulWidget {
  const AddGuardianScreen({super.key});

  @override
  State<AddGuardianScreen> createState() => _AddGuardianScreenState();
}

class _AddGuardianScreenState extends State<AddGuardianScreen> {
  final StudentService service = StudentService();

  // Theme colors
  static const Color deepOrange      = Color(0xFFFF5722);
  static const Color deepOrangeDark  = Color(0xFFE64A19);
  static const Color deepOrangeLight = Color(0xFFFF8A65);
  static const Color black           = Color(0xFF121212);
  static const Color darkSurface     = Color(0xFF1E1E1E);
  static const Color darkCard        = Color(0xFF2A2A2A);
  static const Color textPrimary     = Color(0xFFFFFFFF);
  static const Color textSecondary   = Color(0xFFB0B0B0);
  static const Color inputBorder     = Color(0xFF3A3A3A);

  final nameCtrl         = TextEditingController();
  final phoneCtrl        = TextEditingController();
  final emailCtrl        = TextEditingController();
  final addressCtrl      = TextEditingController();
  final occupationCtrl   = TextEditingController();
  final relationshipCtrl = TextEditingController();

  bool _saving = false;

  @override
  void dispose() {
    nameCtrl.dispose();
    phoneCtrl.dispose();
    emailCtrl.dispose();
    addressCtrl.dispose();
    occupationCtrl.dispose();
    relationshipCtrl.dispose();
    super.dispose();
  }

  Future<void> saveGuardian() async {
    if (nameCtrl.text.trim().isEmpty || phoneCtrl.text.trim().isEmpty) {
      _showSnack('Name and phone are required', isError: true);
      return;
    }

    setState(() => _saving = true);

    try {
      await service.addGuardian(
        name:         nameCtrl.text.trim(),
        phone:        phoneCtrl.text.trim(),
        email:        emailCtrl.text.trim(),
        address:      addressCtrl.text.trim(),
        occupation:   occupationCtrl.text.trim(),
        relationship: relationshipCtrl.text.trim(),
      );

      if (mounted) {
        _showSnack('Guardian added successfully', isError: false);
        Navigator.pop(context, true);
      }
    } catch (e) {
      if (mounted) _showSnack('Failed: $e', isError: true);
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  void _showSnack(String msg, {required bool isError}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(msg),
        backgroundColor: isError ? Colors.red.shade700 : Colors.green.shade700,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: black,
      appBar: AppBar(
        backgroundColor: darkSurface,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new,
              color: textPrimary, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Add Guardian',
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
                  colors: [deepOrange, deepOrangeLight]),
            ),
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _sectionLabel('Personal Information'),
            const SizedBox(height: 12),

            _buildTextField(
              controller: nameCtrl,
              label: 'Full Name',
              hint: 'Enter full name',
              icon: Icons.person_outline,
            ),
            const SizedBox(height: 16),

            _buildTextField(
              controller: phoneCtrl,
              label: 'Phone Number',
              hint: 'Enter phone number',
              icon: Icons.phone_outlined,
              keyboardType: TextInputType.phone,
            ),
            const SizedBox(height: 16),

            _buildTextField(
              controller: emailCtrl,
              label: 'Email Address',
              hint: 'Enter email (optional)',
              icon: Icons.email_outlined,
              keyboardType: TextInputType.emailAddress,
            ),
            const SizedBox(height: 16),

            _buildTextField(
              controller: addressCtrl,
              label: 'Address',
              hint: 'Enter home address',
              icon: Icons.location_on_outlined,
              maxLines: 3,
            ),
            const SizedBox(height: 28),

            _sectionLabel('Additional Information'),
            const SizedBox(height: 12),

            _buildTextField(
              controller: occupationCtrl,
              label: 'Occupation',
              hint: 'e.g. Teacher, Engineer',
              icon: Icons.work_outline,
            ),
            const SizedBox(height: 16),

            _buildTextField(
              controller: relationshipCtrl,
              label: 'Relationship to Student',
              hint: 'e.g. Father, Mother, Uncle',
              icon: Icons.family_restroom_outlined,
            ),
            const SizedBox(height: 36),

            // Save Button
            SizedBox(
              width: double.infinity,
              height: 54,
              child: ElevatedButton(
                onPressed: _saving ? null : saveGuardian,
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
                            color: Colors.white, strokeWidth: 2.5),
                      )
                    : const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.save_alt_rounded, size: 20),
                          SizedBox(width: 10),
                          Text(
                            'Save Guardian',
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
        Text(label,
            style: const TextStyle(
                color: textSecondary,
                fontSize: 13,
                fontWeight: FontWeight.w500)),
        const SizedBox(height: 8),
        TextFormField(
          controller: controller,
          keyboardType: keyboardType,
          maxLines: maxLines,
          style: const TextStyle(color: textPrimary, fontSize: 15),
          cursorColor: deepOrange,
          decoration: InputDecoration(
            hintText: hint,
            hintStyle:
                const TextStyle(color: textSecondary, fontSize: 14),
            prefixIcon: Icon(icon, color: deepOrange, size: 20),
            filled: true,
            fillColor: darkCard,
            contentPadding: const EdgeInsets.symmetric(
                horizontal: 16, vertical: 16),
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
              borderSide:
                  const BorderSide(color: deepOrange, width: 1.5),
            ),
          ),
        ),
      ],
    );
  }
}