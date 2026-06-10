import 'package:flutter/material.dart';
import 'package:school_management/features/student/services/student_services.dart';

class AddSubjectScreen extends StatefulWidget {
  const AddSubjectScreen({super.key});

  @override
  State<AddSubjectScreen> createState() => _AddSubjectScreenState();
}

class _AddSubjectScreenState extends State<AddSubjectScreen> {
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

  final nameCtrl        = TextEditingController();
  final codeCtrl        = TextEditingController();
  final descriptionCtrl = TextEditingController();
  final creditCtrl      = TextEditingController();

  String? selectedType;
  bool _saving = false;

  final List<String> subjectTypes = [
    'Core',
    'Elective',
    'Extra Curricular',
    'Religious',
    'Language',
  ];

  @override
  void dispose() {
    nameCtrl.dispose();
    codeCtrl.dispose();
    descriptionCtrl.dispose();
    creditCtrl.dispose();
    super.dispose();
  }

  Future<void> saveSubject() async {
    if (nameCtrl.text.trim().isEmpty) {
      _showSnack('Subject name is required', isError: true);
      return;
    }

    setState(() => _saving = true);

    try {
      await service.addSubject(
        name:        nameCtrl.text.trim(),
        code:        codeCtrl.text.trim(),
        description: descriptionCtrl.text.trim(),
        credits:     int.tryParse(creditCtrl.text.trim()) ?? 0,
        type:        selectedType ?? '',
      );

      if (mounted) {
        _showSnack('Subject added successfully', isError: false);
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
          'Add Subject',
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
            _sectionLabel('Subject Information'),
            const SizedBox(height: 12),

            _buildTextField(
              controller: nameCtrl,
              label: 'Subject Name',
              hint: 'e.g. Mathematics, English',
              icon: Icons.menu_book_outlined,
            ),
            const SizedBox(height: 16),

            _buildTextField(
              controller: codeCtrl,
              label: 'Subject Code',
              hint: 'e.g. MTH101, ENG202',
              icon: Icons.tag_outlined,
            ),
            const SizedBox(height: 16),

            // Subject Type Dropdown
            _buildDropdownField(
              label: 'Subject Type',
              hint: 'Select subject type',
              icon: Icons.category_outlined,
              value: selectedType,
              items: subjectTypes.map((t) => DropdownMenuItem(
                value: t,
                child: Text(t,
                    style: const TextStyle(
                        color: textPrimary, fontSize: 15)),
              )).toList(),
              onChanged: (val) => setState(() => selectedType = val),
            ),
            const SizedBox(height: 16),

            _buildTextField(
              controller: creditCtrl,
              label: 'Credit Hours',
              hint: 'e.g. 3',
              icon: Icons.access_time_outlined,
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 16),

            _buildTextField(
              controller: descriptionCtrl,
              label: 'Description',
              hint: 'Brief description of the subject',
              icon: Icons.notes_outlined,
              maxLines: 4,
            ),
            const SizedBox(height: 36),

            // Save Button
            SizedBox(
              width: double.infinity,
              height: 54,
              child: ElevatedButton(
                onPressed: _saving ? null : saveSubject,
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
                            'Save Subject',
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

  Widget _buildDropdownField({
    required String label,
    required String hint,
    required IconData icon,
    required String? value,
    required List<DropdownMenuItem<String>> items,
    required void Function(String?)? onChanged,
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
        Container(
          decoration: BoxDecoration(
            color: darkCard,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: value != null ? deepOrange : inputBorder,
              width: value != null ? 1.5 : 1,
            ),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: value,
              hint: Padding(
                padding: const EdgeInsets.only(left: 4),
                child: Text(hint,
                    style: const TextStyle(
                        color: textSecondary, fontSize: 14)),
              ),
              isExpanded: true,
              dropdownColor: darkCard,
              iconEnabledColor: deepOrange,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              items: items,
              onChanged: onChanged,
              icon: const Icon(Icons.keyboard_arrow_down_rounded,
                  size: 22),
            ),
          ),
        ),
      ],
    );
  }
}