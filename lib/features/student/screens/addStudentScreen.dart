import 'package:flutter/material.dart';
import '../../../features/student/services/student_services.dart';

class AddStudentScreen extends StatefulWidget {
  const AddStudentScreen({super.key});

  @override
  State<AddStudentScreen> createState() => _AddStudentScreenState();
}

class _AddStudentScreenState extends State<AddStudentScreen> {
  final StudentService service = StudentService();

  List profiles = [];
  List classes = [];
  List guardians = [];

  String? selectedProfile;
  String? selectedClass;
  String? selectedGuardian;
  String? selectedGender;

  DateTime? selectedDate;

  bool loading = true;

  final admissionController = TextEditingController();
  final addressController = TextEditingController();

  // Theme colors
  static const Color deepOrange = Color(0xFFFF5722);
  static const Color deepOrangeDark = Color(0xFFE64A19);
  static const Color deepOrangeLight = Color(0xFFFF8A65);
  static const Color black = Color(0xFF121212);
  static const Color darkSurface = Color(0xFF1E1E1E);
  static const Color darkCard = Color(0xFF2A2A2A);
  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xFFB0B0B0);
  static const Color inputBorder = Color(0xFF3A3A3A);

  @override
  void initState() {
    super.initState();
    loadData();
  }

  @override
  void dispose() {
    admissionController.dispose();
    addressController.dispose();
    super.dispose();
  }

  Future<void> loadData() async {
    profiles = await service.getStudentProfiles();
    classes = await service.getClasses();
    guardians = await service.getGuardians();
    setState(() {
      loading = false;
    });
  }

  Future<void> saveStudent() async {
    if (selectedProfile == null ||
        selectedClass == null ||
        selectedGuardian == null ||
        selectedGender == null ||
        selectedDate == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text("Please fill all fields"),
          backgroundColor: deepOrangeDark,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        ),
      );
      return;
    }

    await service.addStudent(
      profileId: selectedProfile!,
      admission: admissionController.text,
      classId: selectedClass!,
      gender: selectedGender!,
      birthDate: selectedDate!,
      address: addressController.text,
      guardianId: selectedGuardian!,
    );

    if (mounted) {
      Navigator.pop(context);
    }
  }

  Future pickDate() async {
    final date = await showDatePicker(
      context: context,
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
      initialDate: DateTime.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.dark(
              primary: deepOrange,
              onPrimary: Colors.white,
              surface: darkCard,
              onSurface: textPrimary,
            ),
          ),
          child: child!,
        );
      },
    );

    if (date != null) {
      setState(() {
        selectedDate = date;
      });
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
          'Add Student',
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
      body: loading
          ? const Center(
              child: CircularProgressIndicator(color: deepOrange),
            )
          : SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _sectionLabel('Student Information'),
                  const SizedBox(height: 12),

                  // Student Dropdown
                  _buildDropdownField(
                    label: 'Student Profile',
                    hint: 'Select a student',
                    icon: Icons.person_outline,
                    value: selectedProfile,
                    items: profiles.map((p) {
                      return DropdownMenuItem<String>(
                        value: p['id']?.toString() ?? p.toString(),
                        child: Text(
                          p['profile_name']?.toString() ?? p.toString(),
                          style: const TextStyle(color: textPrimary, fontSize: 15),
                        ),
                      );
                    }).toList(),
                    onChanged: (val) => setState(() => selectedProfile = val),
                  ),
                  const SizedBox(height: 16),

                  // Admission Number
                  _buildTextField(
                    controller: admissionController,
                    label: 'Admission Number',
                    hint: 'e.g. ADM-2024-001',
                    icon: Icons.badge_outlined,
                    keyboardType: TextInputType.text,
                  ),
                  const SizedBox(height: 16),

                  // Class Dropdown
                  _buildDropdownField(
                    label: 'Class',
                    hint: 'Select a class',
                    icon: Icons.class_outlined,
                    value: selectedClass,
                    items: classes.map((c) {
                      return DropdownMenuItem<String>(
                        value: c['id']?.toString() ?? c.toString(),
                        child: Text(
                          c['class_name']?.toString() ?? c.toString(),
                          style: const TextStyle(color: textPrimary, fontSize: 15),
                        ),
                      );
                    }).toList(),
                    onChanged: (val) => setState(() => selectedClass = val),
                  ),
                  const SizedBox(height: 16),

                  // Gender Dropdown
                  _buildDropdownField(
                    label: 'Gender',
                    hint: 'Select gender',
                    icon: Icons.wc_outlined,
                    value: selectedGender,
                    items: const [
                      DropdownMenuItem(
                        value: 'Male',
                        child: Text('Male', style: TextStyle(color: textPrimary, fontSize: 15)),
                      ),
                      DropdownMenuItem(
                        value: 'Female',
                        child: Text('Female', style: TextStyle(color: textPrimary, fontSize: 15)),
                      ),
                      DropdownMenuItem(
                        value: 'Other',
                        child: Text('Other', style: TextStyle(color: textPrimary, fontSize: 15)),
                      ),
                    ],
                    onChanged: (val) => setState(() => selectedGender = val),
                  ),
                  const SizedBox(height: 16),

                  // Birth Date Picker
                  _buildDateField(),
                  const SizedBox(height: 16),

                  // Address
                  _buildTextField(
                    controller: addressController,
                    label: 'Address',
                    hint: 'Enter full address',
                    icon: Icons.location_on_outlined,
                    maxLines: 3,
                  ),
                  const SizedBox(height: 24),

                  _sectionLabel('Guardian Information'),
                  const SizedBox(height: 12),

                  // Guardian Dropdown
                  _buildDropdownField(
                    label: 'Guardian',
                    hint: 'Select a guardian',
                    icon: Icons.supervisor_account_outlined,
                    value: selectedGuardian,
                    items: guardians.map((g) {
                      return DropdownMenuItem<String>(
                        value: g['id']?.toString() ?? g.toString(),
                        child: Text(
                          g['name']?.toString() ?? g.toString(),
                          style: const TextStyle(color: textPrimary, fontSize: 15),
                        ),
                      );
                    }).toList(),
                    onChanged: (val) => setState(() => selectedGuardian = val),
                  ),
                  const SizedBox(height: 36),

                  // Save Button
                  SizedBox(
                    width: double.infinity,
                    height: 54,
                    child: ElevatedButton(
                      onPressed: saveStudent,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: deepOrange,
                        foregroundColor: Colors.white,
                        elevation: 4,
                        shadowColor: deepOrange.withOpacity(0.5),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.save_alt_rounded, size: 20),
                          SizedBox(width: 10),
                          Text(
                            'Save Student',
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
          title,
          style: const TextStyle(
            color: deepOrangeLight,
            fontSize: 13,
            fontWeight: FontWeight.w600,
            letterSpacing: 1.2,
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
        _fieldLabel(label),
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
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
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
        _fieldLabel(label),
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
                child: Text(hint, style: const TextStyle(color: textSecondary, fontSize: 14)),
              ),
              isExpanded: true,
              dropdownColor: darkCard,
              iconEnabledColor: deepOrange,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              items: items,
              onChanged: onChanged,
              icon: const Icon(Icons.keyboard_arrow_down_rounded, size: 22),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDateField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _fieldLabel('Date of Birth'),
        const SizedBox(height: 8),
        GestureDetector(
          onTap: pickDate,
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            decoration: BoxDecoration(
              color: darkCard,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: selectedDate != null ? deepOrange : inputBorder,
                width: selectedDate != null ? 1.5 : 1,
              ),
            ),
            child: Row(
              children: [
                const Icon(Icons.calendar_today_outlined, color: deepOrange, size: 20),
                const SizedBox(width: 12),
                Text(
                  selectedDate != null
                      ? '${selectedDate!.day.toString().padLeft(2, '0')} / '
                        '${selectedDate!.month.toString().padLeft(2, '0')} / '
                        '${selectedDate!.year}'
                      : 'Select birth date',
                  style: TextStyle(
                    color: selectedDate != null ? textPrimary : textSecondary,
                    fontSize: selectedDate != null ? 15 : 14,
                  ),
                ),
                const Spacer(),
                if (selectedDate != null)
                  const Icon(Icons.check_circle, color: deepOrange, size: 18),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _fieldLabel(String text) {
    return Text(
      text,
      style: const TextStyle(
        color: textSecondary,
        fontSize: 13,
        fontWeight: FontWeight.w500,
        letterSpacing: 0.3,
      ),
    );
  }
}