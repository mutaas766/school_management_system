import 'package:flutter/material.dart';
import 'package:school_management/features/student/services/student_services.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class AddTeacherScreen extends StatefulWidget {
  const AddTeacherScreen({super.key});

  @override
  State<AddTeacherScreen> createState() => _AddTeacherScreenState();
}

class _AddTeacherScreenState extends State<AddTeacherScreen> {
  final StudentService service = StudentService();

  // Theme colors
  static const Color pink = Color(0xFFE91E8C);
  static const Color pinkDark = Color(0xFFC2185B);
  static const Color pinkLight = Color(0xFFF48FB1);
  static const Color pinkGlow = Color(0x22E91E8C);
  static const Color white = Color(0xFFFFFFFF);
  static const Color background = Color(0xFFFFF0F6);
  static const Color cardWhite = Color(0xFFFFFFFF);
  static const Color textPrimary = Color(0xFF1A1A2E);
  static const Color textSecondary = Color(0xFF888888);
  static const Color inputBorder = Color(0xFFE0C8D8);
  static const Color divider = Color(0xFFF0D6E8);

  final nameCtrl = TextEditingController();
  final phoneCtrl = TextEditingController();
  final emailCtrl = TextEditingController();
  final addressCtrl = TextEditingController();
  final qualificationCtrl = TextEditingController();
  final experienceCtrl = TextEditingController();
  final salaryCtrl = TextEditingController();
  final user = Supabase.instance.client.auth.currentUser;

  String? selectedGender;
  String? selectedClass;
  String? selectedSubject;
  String? selectedStatus;
  DateTime? selectedDob;
  DateTime? selectedJoinDate;

  List classes = [];
  List subjects = [];
  bool loading = true;
  bool _saving = false;

  final List<String> genders = ['Male', 'Female'];
  final List<String> statuses = ['Active', 'Inactive', 'On Leave'];

  @override
  void initState() {
    super.initState();
    loadData();
  }

  @override
  void dispose() {
    nameCtrl.dispose();
    phoneCtrl.dispose();
    emailCtrl.dispose();
    addressCtrl.dispose();
    qualificationCtrl.dispose();
    experienceCtrl.dispose();
    salaryCtrl.dispose();
    super.dispose();
  }

  Future<void> loadData() async {
    classes = await service.getClasses();
    subjects = await service.getsubjects();
    setState(() => loading = false);
  }

  Future<void> pickDate({required bool isDob}) async {
    final picked = await showDatePicker(
      context: context,
      firstDate: DateTime(1960),
      lastDate: DateTime.now(),
      initialDate: DateTime(1990),
      builder: (context, child) => Theme(
        data: Theme.of(context).copyWith(
          colorScheme: const ColorScheme.light(
            primary: pink,
            onPrimary: white,
            surface: white,
            onSurface: textPrimary,
          ),
        ),
        child: child!,
      ),
    );
    if (picked != null) {
      setState(() {
        if (isDob) {
          selectedDob = picked;
        } else {
          selectedJoinDate = picked;
        }
      });
    }
  }

  Future<void> saveTeacher() async {
    if (nameCtrl.text.trim().isEmpty ||
        phoneCtrl.text.trim().isEmpty ||
        emailCtrl.text.trim().isEmpty) {
      _showSnack('Name, phone and email are required', isError: true);
      return;
    }

    setState(() => _saving = true);
    final user = Supabase.instance.client.auth.currentUser;
    try {
      await service.addTeacher(
        employeeNumber: phoneCtrl.text.trim(),
        specialization: qualificationCtrl.text.trim(),
        qualification: qualificationCtrl.text.trim(),
        salary: double.tryParse(salaryCtrl.text.trim()) ?? 0,
        address: addressCtrl.text.trim(),
     
        
      );
     

      if (mounted) {
        _showSnack('Teacher added successfully', isError: false);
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
        backgroundColor: isError ? Colors.red.shade600 : Colors.green.shade600,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  String _formatDate(DateTime? date) {
    if (date == null) return '';
    return '${date.day.toString().padLeft(2, '0')} / '
        '${date.month.toString().padLeft(2, '0')} / '
        '${date.year}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      appBar: AppBar(
        backgroundColor: white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_new,
            color: textPrimary,
            size: 20,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Add Teacher',
          style: TextStyle(
            color: textPrimary,
            fontSize: 20,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.3,
          ),
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(3),
          child: Container(
            height: 3,
            decoration: const BoxDecoration(
              gradient: LinearGradient(colors: [pink, pinkLight]),
            ),
          ),
        ),
      ),
      body: loading
          ? const Center(child: CircularProgressIndicator(color: pink))
          : SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ── Avatar placeholder ──────────────────
                  _buildAvatarHeader(),
                  const SizedBox(height: 24),

                  // ── Personal Info ───────────────────────
                  _sectionLabel('Personal Information'),
                  const SizedBox(height: 12),
                  _card([
                    _buildTextField(
                      nameCtrl,
                      'Full Name',
                      'Enter full name',
                      Icons.person_outline,
                    ),
                    _gap(),
                    _buildTextField(
                      phoneCtrl,
                      'Phone Number',
                      'Enter phone number',
                      Icons.phone_outlined,
                      keyboardType: TextInputType.phone,
                    ),
                    _gap(),
                    _buildTextField(
                      emailCtrl,
                      'Email Address',
                      'Enter email address',
                      Icons.email_outlined,
                      keyboardType: TextInputType.emailAddress,
                    ),
                    _gap(),
                    _buildDropdown(
                      label: 'Gender',
                      hint: 'Select gender',
                      icon: Icons.wc_outlined,
                      value: selectedGender,
                      items: genders,
                      onChanged: (v) => setState(() => selectedGender = v),
                    ),
                    _gap(),
                    _buildDateField(
                      label: 'Date of Birth',
                      date: selectedDob,
                      onTap: () => pickDate(isDob: true),
                    ),
                    _gap(),
                    _buildTextField(
                      addressCtrl,
                      'Address',
                      'Enter home address',
                      Icons.location_on_outlined,
                      maxLines: 2,
                    ),
                  ]),
                  const SizedBox(height: 20),

                  // ── Professional Info ───────────────────
                  _sectionLabel('Professional Information'),
                  const SizedBox(height: 12),
                  _card([
                    _buildTextField(
                      qualificationCtrl,
                      'Qualification',
                      'e.g. B.Ed, M.Sc Education',
                      Icons.school_outlined,
                    ),
                    _gap(),
                    _buildTextField(
                      experienceCtrl,
                      'Years of Experience',
                      'e.g. 5',
                      Icons.work_history_outlined,
                      keyboardType: TextInputType.number,
                    ),
                    _gap(),
                    _buildTextField(
                      salaryCtrl,
                      'Salary',
                      'Enter monthly salary',
                      Icons.payments_outlined,
                      keyboardType: TextInputType.number,
                    ),
                    _gap(),
                    _buildDateField(
                      label: 'Join Date',
                      date: selectedJoinDate,
                      onTap: () => pickDate(isDob: false),
                    ),
                    _gap(),
                    _buildDropdown(
                      label: 'Status',
                      hint: 'Select status',
                      icon: Icons.verified_outlined,
                      value: selectedStatus,
                      items: statuses,
                      onChanged: (v) => setState(() => selectedStatus = v),
                    ),
                  ]),
                  const SizedBox(height: 20),

                 

                  // ── Save Button ─────────────────────────
                  SizedBox(
                    width: double.infinity,
                    height: 54,
                    child: ElevatedButton(
                      onPressed: _saving ? null : saveTeacher,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: pink,
                        foregroundColor: white,
                        disabledBackgroundColor: pink.withOpacity(0.5),
                        elevation: 4,
                        shadowColor: pink.withOpacity(0.4),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      child: _saving
                          ? const SizedBox(
                              width: 22,
                              height: 22,
                              child: CircularProgressIndicator(
                                color: white,
                                strokeWidth: 2.5,
                              ),
                            )
                          : const Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.save_alt_rounded, size: 20),
                                SizedBox(width: 10),
                                Text(
                                  'Save Teacher',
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

  // ── Avatar header ──────────────────────────────────────
  Widget _buildAvatarHeader() {
    return Center(
      child: Column(
        children: [
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: const LinearGradient(
                colors: [pink, pinkLight],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              boxShadow: [
                BoxShadow(
                  color: pink.withOpacity(0.35),
                  blurRadius: 16,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: const Icon(Icons.person, color: white, size: 40),
          ),
          const SizedBox(height: 10),
          const Text(
            'New Teacher',
            style: TextStyle(
              color: textPrimary,
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 2),
          const Text(
            'Fill in the details below',
            style: TextStyle(color: textSecondary, fontSize: 13),
          ),
        ],
      ),
    );
  }

  // ── Card wrapper ───────────────────────────────────────
  Widget _card(List<Widget> children) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: cardWhite,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: divider),
        boxShadow: [
          BoxShadow(
            color: pink.withOpacity(0.06),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: children,
      ),
    );
  }

  Widget _gap() => const SizedBox(height: 14);

  // ── Section label ──────────────────────────────────────
  Widget _sectionLabel(String title) {
    return Row(
      children: [
        Container(
          width: 4,
          height: 18,
          decoration: BoxDecoration(
            color: pink,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        const SizedBox(width: 10),
        Text(
          title.toUpperCase(),
          style: const TextStyle(
            color: pinkDark,
            fontSize: 12,
            fontWeight: FontWeight.w700,
            letterSpacing: 1.4,
          ),
        ),
      ],
    );
  }

  // ── Text field ─────────────────────────────────────────
  Widget _buildTextField(
    TextEditingController controller,
    String label,
    String hint,
    IconData icon, {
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
          ),
        ),
        const SizedBox(height: 6),
        TextFormField(
          controller: controller,
          keyboardType: keyboardType,
          maxLines: maxLines,
          style: const TextStyle(color: textPrimary, fontSize: 15),
          cursorColor: pink,
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: const TextStyle(color: textSecondary, fontSize: 14),
            prefixIcon: Icon(icon, color: pink, size: 20),
            filled: true,
            fillColor: background,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 14,
            ),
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
              borderSide: const BorderSide(color: pink, width: 1.5),
            ),
          ),
        ),
      ],
    );
  }

  // ── Static dropdown (list of strings) ─────────────────
  Widget _buildDropdown({
    required String label,
    required String hint,
    required IconData icon,
    required String? value,
    required List<String> items,
    required void Function(String?) onChanged,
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
          ),
        ),
        const SizedBox(height: 6),
        Container(
          decoration: BoxDecoration(
            color: background,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: value != null ? pink : inputBorder,
              width: value != null ? 1.5 : 1,
            ),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: value,
              hint: Padding(
                padding: const EdgeInsets.only(left: 4),
                child: Text(
                  hint,
                  style: const TextStyle(color: textSecondary, fontSize: 14),
                ),
              ),
              isExpanded: true,
              dropdownColor: white,
              iconEnabledColor: pink,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              items: items
                  .map(
                    (i) => DropdownMenuItem(
                      value: i,
                      child: Text(
                        i,
                        style: const TextStyle(
                          color: textPrimary,
                          fontSize: 15,
                        ),
                      ),
                    ),
                  )
                  .toList(),
              onChanged: onChanged,
              icon: const Icon(Icons.keyboard_arrow_down_rounded, size: 22),
            ),
          ),
        ),
      ],
    );
  }

  // ── Dynamic dropdown (list of maps from Supabase) ─────
  Widget _buildListDropdown({
    required String label,
    required String hint,
    required IconData icon,
    required String? value,
    required List rawItems,
    required String idKey,
    required String nameKey,
    required void Function(String?) onChanged,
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
          ),
        ),
        const SizedBox(height: 6),
        Container(
          decoration: BoxDecoration(
            color: background,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: value != null ? pink : inputBorder,
              width: value != null ? 1.5 : 1,
            ),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: value,
              hint: Padding(
                padding: const EdgeInsets.only(left: 4),
                child: Text(
                  hint,
                  style: const TextStyle(color: textSecondary, fontSize: 14),
                ),
              ),
              isExpanded: true,
              dropdownColor: white,
              iconEnabledColor: pink,
              padding: const EdgeInsets.symmetric(horizontal: 12),
             items: rawItems.map((item) {
  return DropdownMenuItem<String>(
    value: item[idKey]?.toString(),
    child: Text(item[nameKey]?.toString() ?? ''),
  );
}).toList(),
              onChanged: onChanged,
              icon: const Icon(Icons.keyboard_arrow_down_rounded, size: 22),
            ),
          ),
        ),
      ],
    );
  }

  // ── Date picker field ──────────────────────────────────
  Widget _buildDateField({
    required String label,
    required DateTime? date,
    required VoidCallback onTap,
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
          ),
        ),
        const SizedBox(height: 6),
        GestureDetector(
          onTap: onTap,
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: BoxDecoration(
              color: background,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: date != null ? pink : inputBorder,
                width: date != null ? 1.5 : 1,
              ),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.calendar_today_outlined,
                  color: pink,
                  size: 20,
                ),
                const SizedBox(width: 12),
                Text(
                  date != null ? _formatDate(date) : 'Select date',
                  style: TextStyle(
                    color: date != null ? textPrimary : textSecondary,
                    fontSize: 15,
                  ),
                ),
                const Spacer(),
                if (date != null)
                  const Icon(Icons.check_circle, color: pink, size: 18),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
