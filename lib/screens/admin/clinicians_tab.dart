import 'package:flutter/material.dart';
import '../../data/locations.dart';
import '../../providers/auth_provider.dart';
import 'package:provider/provider.dart';

class CliniciansTab extends StatefulWidget {
  const CliniciansTab({super.key});

  @override
  State<CliniciansTab> createState() => _CliniciansTabState();
}

class _CliniciansTabState extends State<CliniciansTab> {
  final _formKey = GlobalKey<FormState>();

  String? province;
  String? district;
  String? facility;
  String? name;
  String? username;
  String? password;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Card(
        color: const Color(0xFF1E1E1E),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Center(
                  child: Text(
                    "Create Clinician Account",
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold),
                  ),
                ),
                const SizedBox(height: 20),

                TextFormField(
                  style: const TextStyle(color: Colors.white),
                  decoration: const InputDecoration(labelText: "Full Name"),
                  validator: (v) => v!.isEmpty ? "Required" : null,
                  onSaved: (v) => name = v,
                ),

                const SizedBox(height: 12),

                TextFormField(
                  style: const TextStyle(color: Colors.white),
                  decoration: const InputDecoration(labelText: "Username"),
                  validator: (v) => v!.isEmpty ? "Required" : null,
                  onSaved: (v) => username = v,
                ),

                const SizedBox(height: 12),

                TextFormField(
                  obscureText: true,
                  style: const TextStyle(color: Colors.white),
                  decoration: const InputDecoration(labelText: "Password"),
                  validator: (v) => v!.isEmpty ? "Required" : null,
                  onSaved: (v) => password = v,
                ),

                const SizedBox(height: 20),

                DropdownButtonFormField<String>(
                  dropdownColor: Colors.black,
                  decoration: const InputDecoration(labelText: "Province"),
                  value: province,
                  items: ZambiaLocations.data.keys
                      .map((p) => DropdownMenuItem(
                            value: p,
                            child: Text(p,
                                style: const TextStyle(color: Colors.white)),
                          ))
                      .toList(),
                  onChanged: (v) {
                    setState(() {
                      province = v;
                      district = null;
                      facility = null;
                    });
                  },
                ),

                if (province != null) ...[
                  const SizedBox(height: 12),
                  DropdownButtonFormField<String>(
                    dropdownColor: Colors.black,
                    decoration: const InputDecoration(labelText: "District"),
                    value: district,
                    items: ZambiaLocations.data[province]!.keys
                        .map((d) => DropdownMenuItem(
                              value: d,
                              child: Text(d,
                                  style: const TextStyle(color: Colors.white)),
                            ))
                        .toList(),
                    onChanged: (v) {
                      setState(() {
                        district = v;
                        facility = null;
                      });
                    },
                  ),
                ],

                if (district != null) ...[
                  const SizedBox(height: 12),
                  DropdownButtonFormField<String>(
                    dropdownColor: Colors.black,
                    decoration: const InputDecoration(labelText: "Facility"),
                    value: facility,
                    items: ZambiaLocations.data[province]![district]!
                        .map((f) => DropdownMenuItem(
                              value: f,
                              child: Text(f,
                                  style: const TextStyle(color: Colors.white)),
                            ))
                        .toList(),
                    onChanged: (v) => setState(() => facility = v),
                  ),
                ],

                const SizedBox(height: 24),

                Align(
                  alignment: Alignment.centerRight,
                  child: ElevatedButton.icon(
                    icon: const Icon(Icons.save),
                    label: const Text("Create Clinician"),
                    onPressed: () {
                      if (!_formKey.currentState!.validate()) return;
                      _formKey.currentState!.save();

                      Provider.of<AuthProvider>(context, listen: false)
                          .createClinician(
                        name: name!,
                        username: username!,
                        password: password!,
                        province: province!,
                        district: district!,
                        facility: facility!,
                      );

                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                            content: Text("Clinician successfully created.")),
                      );
                    },
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
