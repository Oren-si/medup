// lib/screens/clinician/tabs/clinician_create_patient_tab.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../providers/auth_provider.dart';
import '../../../providers/patient_provider.dart';

class ClinicianCreatePatientTab extends StatefulWidget {
  const ClinicianCreatePatientTab({super.key});

  @override
  State<ClinicianCreatePatientTab> createState() =>
      _ClinicianCreatePatientTabState();
}

class _ClinicianCreatePatientTabState
    extends State<ClinicianCreatePatientTab> {
  final _formKey = GlobalKey<FormState>();

  // Controllers
  final TextEditingController fname = TextEditingController();
  final TextEditingController lname = TextEditingController();
  final TextEditingController phone = TextEditingController();
  final TextEditingController nrc = TextEditingController();
  final TextEditingController address = TextEditingController();
  final TextEditingController artNumber = TextEditingController();
  final TextEditingController nextOfKin = TextEditingController();
  final TextEditingController appointmentDate = TextEditingController();
  final TextEditingController artStartDate = TextEditingController();
  final TextEditingController dob = TextEditingController();

  // Login controllers
  final TextEditingController username = TextEditingController();
  final TextEditingController password = TextEditingController();
  final TextEditingController confirmPassword = TextEditingController();

  // Dropdown values
  String? gender;
  String? artStatus;
  String? treatmentLine;

  // Province/District/Facility loaded from clinician
  late String clinicianProvince;
  late String clinicianDistrict;
  late String clinicianFacility;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final auth = Provider.of<AuthProvider>(context, listen: false);
    final user = auth.currentUser!;

    clinicianProvince = user.province ?? '';
    clinicianDistrict = user.district ?? '';
    clinicianFacility = user.facility ?? '';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _title("Register New Patient"),
              const SizedBox(height: 20),

              _sectionTitle("Personal Information"),
              _input(fname, "First Name"),
              _input(lname, "Last Name"),
              _input(phone, "Phone Number"),
              _input(nrc, "NRC Number"),
              _input(address, "Residential Address"),

              _dropdown(
                label: "Gender",
                value: gender,
                items: const ["Male", "Female", "Other"],
                onChanged: (v) => setState(() => gender = v),
              ),

              _datePicker(dob, "Date of Birth"),

              const SizedBox(height: 20),
              _sectionTitle("ART Information"),

              _input(artNumber, "ART Number"),
              _input(nextOfKin, "Next of Kin (Name / Number)"),

              _dropdown(
                label: "ART Status",
                value: artStatus,
                items: const [
                  "Active",
                  "Lost to Follow Up",
                  "Transferred Out",
                  "Dead"
                ],
                onChanged: (v) => setState(() => artStatus = v),
              ),

              _dropdown(
                label: "Treatment Line",
                value: treatmentLine,
                items: const ["First Line", "Second Line", "Third Line"],
                onChanged: (v) => setState(() => treatmentLine = v),
              ),

              _datePicker(artStartDate, "ART Start Date"),
              _datePicker(appointmentDate, "Next Appointment"),

              const SizedBox(height: 25),
              _sectionTitle("Facility Information"),

              _lockedField("Province", clinicianProvince),
              _lockedField("District", clinicianDistrict),
              _lockedField("Facility", clinicianFacility),

              const SizedBox(height: 25),
              _sectionTitle("Login Credentials"),

              _input(username, "Username"),
              _passwordField(password, "Password"),
              _passwordField(confirmPassword, "Confirm Password"),

              const SizedBox(height: 30),
              _submitButton(),
            ],
          ),
        ),
      ),
    );
  }

  // ───────────────────────── UI HELPERS ─────────────────────────

  Widget _title(String text) {
    return Text(
      text,
      style: const TextStyle(
          color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
    );
  }

  Widget _sectionTitle(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Text(
        text,
        style: const TextStyle(
            color: Colors.tealAccent, fontSize: 16, fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget _input(TextEditingController controller, String label) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextFormField(
        controller: controller,
        style: const TextStyle(color: Colors.white),
        decoration: _inputDecoration(label),
        validator: (v) => v == null || v.isEmpty ? "Required" : null,
      ),
    );
  }

  InputDecoration _inputDecoration(String label) {
    return InputDecoration(
      labelText: label,
      labelStyle: const TextStyle(color: Colors.white70),
      enabledBorder: OutlineInputBorder(
        borderSide: const BorderSide(color: Colors.white38),
        borderRadius: BorderRadius.circular(10),
      ),
      focusedBorder: OutlineInputBorder(
        borderSide: const BorderSide(color: Colors.tealAccent),
        borderRadius: BorderRadius.circular(10),
      ),
    );
  }

  Widget _passwordField(TextEditingController controller, String label) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextFormField(
        controller: controller,
        obscureText: true,
        style: const TextStyle(color: Colors.white),
        decoration: _inputDecoration(label),
        validator: (v) => v == null || v.isEmpty ? "Required" : null,
      ),
    );
  }

  Widget _lockedField(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextFormField(
        readOnly: true,
        initialValue: value,
        style: const TextStyle(color: Colors.white54),
        decoration: _inputDecoration("$label (Locked)"),
      ),
    );
  }

  Widget _dropdown({
    required String label,
    required String? value,
    required List<String> items,
    required Function(String?) onChanged,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: DropdownButtonFormField(
        dropdownColor: const Color(0xFF1E1E1E),
        style: const TextStyle(color: Colors.white),
        value: value,
        items: items
            .map(
              (e) => DropdownMenuItem(
                value: e,
                child: Text(e, style: const TextStyle(color: Colors.white)),
              ),
            )
            .toList(),
        onChanged: onChanged,
        decoration: _inputDecoration(label),
        validator: (v) => v == null ? "Required" : null,
      ),
    );
  }

  Widget _datePicker(TextEditingController controller, String label) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextFormField(
        controller: controller,
        readOnly: true,
        style: const TextStyle(color: Colors.white),
        decoration: _inputDecoration(label).copyWith(
          suffixIcon: const Icon(Icons.calendar_today, color: Colors.white70),
        ),
        onTap: () async {
          final date = await showDatePicker(
            context: context,
            firstDate: DateTime(1950),
            lastDate: DateTime.now().add(const Duration(days: 365)),
            initialDate: DateTime.now(),
          );
          if (date != null) {
            controller.text = date.toIso8601String().split("T").first;
          }
        },
      ),
    );
  }

  Widget _submitButton() {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.tealAccent,
          foregroundColor: Colors.black,
          padding: const EdgeInsets.symmetric(vertical: 14),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
        onPressed: () {
          if (!_formKey.currentState!.validate()) return;

          if (password.text != confirmPassword.text) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text("Passwords do not match"),
                backgroundColor: Colors.red,
              ),
            );
            return;
          }

          final auth = Provider.of<AuthProvider>(context, listen: false);
          final patientProvider =
              Provider.of<PatientProvider>(context, listen: false);

          try {
            // 1. CREATE LOGIN ACCOUNT
            final user = auth.createPatient(
              name: "${fname.text.trim()} ${lname.text.trim()}",
              username: username.text.trim(),
              password: password.text.trim(),
              artNumber: artNumber.text.trim(),
              province: clinicianProvince,
              district: clinicianDistrict,
              facility: clinicianFacility,
            );

            // 2. CREATE FULL PATIENT PROFILE WITH SAME ID
            patientProvider.createPatientFromForm(
              id: user.id,
              firstName: fname.text.trim(),
              lastName: lname.text.trim(),
              gender: gender!,
              dob: dob.text.trim(),
              phone: phone.text.trim(),
              nrc: nrc.text.trim(),
              address: address.text.trim(),
              nextOfKin: nextOfKin.text.trim(),
              artNumber: artNumber.text.trim(),
              artStatus: artStatus!,
              treatmentLine: treatmentLine!,
              artStartDate: artStartDate.text.trim(),
              nextAppointment: appointmentDate.text.trim(),
              notes: "",
              province: clinicianProvince,
              district: clinicianDistrict,
              facility: clinicianFacility,
            );

            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text("Patient Registered Successfully"),
                backgroundColor: Colors.green,
              ),
            );

            _formKey.currentState!.reset();
            gender = null;
            artStatus = null;
            treatmentLine = null;
            setState(() {});
          } catch (e) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(e.toString()),
                backgroundColor: Colors.red,
              ),
            );
          }
        },
        child: const Text(
          "Save Patient",
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
