import 'package:flutter/material.dart';
import 'package:school_management/features/student/services/student_services.dart';

class AddClassScreen extends StatefulWidget {
  const AddClassScreen({super.key});

  @override
  
  State<AddClassScreen> createState() => _AddClassScreenState();
}

class _AddClassScreenState extends State<AddClassScreen> {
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
  final sectionCtrl      = TextEditingController();
  final capacityCtrl     = TextEditingController();
  final descriptionCtrl  = TextEditingController();

  String? selectedAcademicYear;
  String? selectedLevel;
  bool _saving = false;

List academicYears = [];

  final List<String> levels = [
    'Kindergarten',
    'Primary',
    'Middle School',
    'High School',
  ];

  @override
void initState() {
  super.initState();
  loadData();
}

Future<void> loadData() async {
  final years = await service.getAcademicYears();

  setState(() {
    academicYears = years;
  });
}

  @override
  void dispose() {
    nameCtrl.dispose();
    sectionCtrl.dispose();
    capacityCtrl.dispose();
    descriptionCtrl.dispose();
    super.dispose();
  }

  Future<void> saveClass() async {
    if (nameCtrl.text.trim().isEmpty) {
      _showSnack('Class name is required', isError: true);
      return;
    }

    setState(() => _saving = true);

    try {
      await service.addClass(
        name:         nameCtrl.text.trim(),
        section:      sectionCtrl.text.trim(),
        academicYearId: selectedAcademicYear,        level:        selectedLevel ?? '',
      );

      if (mounted) {
        _showSnack('Class added successfully', isError: false);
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
          'Add Class',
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
            _sectionLabel('Class Details'),
            const SizedBox(height: 12),

            _buildTextField(
              controller: nameCtrl,
              label: 'Class Name',
              hint: 'e.g. Grade 5, Form 3',
              icon: Icons.class_outlined,
            ),
            const SizedBox(height: 16),

            _buildTextField(
              controller: sectionCtrl,
              label: 'Section',
              hint: 'e.g. A, B, C',
              icon: Icons.label_outline,
            ),
            const SizedBox(height: 16),

            // Level Dropdown
            _buildDropdownField(
              label: 'Level',
              hint: 'Select school level',
              icon: Icons.stairs_outlined,
              value: selectedLevel,
              items: levels.map((l) => DropdownMenuItem(
                value: l,
                child: Text(l,
                    style: const TextStyle(
                        color: textPrimary, fontSize: 15)),
              )).toList(),
              onChanged: (val) => setState(() => selectedLevel = val),
            ),
            const SizedBox(height: 16),

            // Academic Year Dropdown

            _buildDropdownField(
  label: 'Academic Year',
  hint: 'Select academic year',
  icon: Icons.calendar_month_outlined,
  value: selectedAcademicYear,
  items: academicYears.map((y) {
    return DropdownMenuItem<String>(
      value: y['id'].toString(), // or y['year_name'] if you prefer
      child: Text(
        y['year_name'],
        style: const TextStyle(color: textPrimary, fontSize: 15),
      ),
    );
  }).toList(),
  onChanged: (val) => setState(() => selectedAcademicYear = val),
),
       
            _buildTextField(
              controller: capacityCtrl,
              label: 'Capacity',
              hint: 'Max number of students e.g. 30',
              icon: Icons.people_outline,
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 16),

            _buildTextField(
              controller: descriptionCtrl,
              label: 'Description',
              hint: 'Optional notes about this class',
              icon: Icons.notes_outlined,
              maxLines: 3,
            ),
            const SizedBox(height: 36),

            // Save Button
            SizedBox(
              width: double.infinity,
              height: 54,
              child: ElevatedButton(
                onPressed: _saving ? null : saveClass,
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
                            'Save Class',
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