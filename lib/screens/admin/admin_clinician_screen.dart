import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/auth_provider.dart';
import '../../data/locations.dart';
import '../admin/widgets/admin_stat_card.dart';
import '../../models/app_user.dart';

class AdminClinicianScreen extends StatelessWidget {
  static const routeName = '/admin-clinicians';

  const AdminClinicianScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = Provider.of<AuthProvider>(context);
    final clinicians = auth.clinicians;

    final totalClinicians = clinicians.length;
    final provincesCovered =
        clinicians.map((c) => c.province).whereType<String>().toSet().length;
    final facilitiesCovered =
        clinicians.map((c) => c.facility).whereType<String>().toSet().length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Admin – Clinician Management'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              auth.logout();
              Navigator.of(context).pushNamedAndRemoveUntil(
                '/login',
                (route) => false,
              );
            },
          ),
        ],
      ),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final isWide = constraints.maxWidth >= 900;

            // ─────────────────────────────────────────────
            // HEADER STAT CARDS
            // ─────────────────────────────────────────────
            final headerStats = Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Row(
                children: [
                  Expanded(
                    child: AdminStatCard(
                      title: 'Clinicians',
                      value: '$totalClinicians',
                      icon: Icons.medical_information,
                      color: Colors.tealAccent,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: AdminStatCard(
                      title: 'Provinces Covered',
                      value: '$provincesCovered',
                      icon: Icons.map,
                      color: Colors.orangeAccent,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: AdminStatCard(
                      title: 'Facilities Covered',
                      value: '$facilitiesCovered',
                      icon: Icons.local_hospital,
                      color: Colors.purpleAccent,
                    ),
                  ),
                ],
              ),
            );

            // ─────────────────────────────────────────────
            // MAIN LAYOUT: WIDE or MOBILE
            // ─────────────────────────────────────────────
            final body = isWide
                ? Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        flex: 3,
                        child: _ClinicianListPanel(headerStats: headerStats),
                      ),
                      const SizedBox(width: 12),
                      const Expanded(
                        flex: 2,
                        child: _ClinicianCreatePanel(),
                      ),
                    ],
                  )
                : Column(
                    children: [
                      headerStats,
                      const SizedBox(height: 16),
                      const _ClinicianCreatePanel(),
                      const SizedBox(height: 24),
                      _ClinicianListPanel(headerStats: const SizedBox()),
                    ],
                  );

            return SingleChildScrollView(
              padding: const EdgeInsets.all(14),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1400),
                  child: body,
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// LEFT: CLINICIAN LIST + FILTERS
// ─────────────────────────────────────────────

class _ClinicianListPanel extends StatefulWidget {
  final Widget headerStats;

  const _ClinicianListPanel({required this.headerStats});

  @override
  State<_ClinicianListPanel> createState() => _ClinicianListPanelState();
}

class _ClinicianListPanelState extends State<_ClinicianListPanel> {
  String? filterProvince;
  String? filterDistrict;
  String? filterFacility;

  void _openEditDialog(AppUser c) {
    showDialog(
      context: context,
      builder: (ctx) {
        final name = TextEditingController(text: c.name);
        final username = TextEditingController(text: c.username);
        final password = TextEditingController(text: c.password);

        String? province = c.province;
        String? district = c.district;
        String? facility = c.facility;

        return StatefulBuilder(
          builder: (ctx, setStateDialog) {
            return AlertDialog(
              backgroundColor: const Color(0xFF1E1E1E),
              title: const Text("Edit Clinician",
                  style: TextStyle(color: Colors.white)),
              content: SingleChildScrollView(
                child: Column(
                  children: [
                    _textField(name, "Full Name"),
                    _textField(username, "Username"),
                    _textField(password, "Password", obscure: true),
                    const SizedBox(height: 10),

                    // Province dropdown
                    DropdownButtonFormField<String>(
                      dropdownColor: Colors.black,
                      value: province,
                      decoration: _dropStyle("Province"),
                      items: ZambiaLocations.data.keys
                          .map((p) => DropdownMenuItem(
                                value: p,
                                child: Text(p,
                                    style:
                                        const TextStyle(color: Colors.white)),
                              ))
                          .toList(),
                      onChanged: (v) {
                        setStateDialog(() {
                          province = v;
                          district = null;
                          facility = null;
                        });
                      },
                    ),

                    if (province != null)
                      DropdownButtonFormField<String>(
                        dropdownColor: Colors.black,
                        value: district,
                        decoration: _dropStyle("District"),
                        items: ZambiaLocations.data[province]!.keys
                            .map((d) => DropdownMenuItem(
                                  value: d,
                                  child: Text(d,
                                      style: const TextStyle(
                                          color: Colors.white)),
                                ))
                            .toList(),
                        onChanged: (v) {
                          setStateDialog(() {
                            district = v;
                            facility = null;
                          });
                        },
                      ),

                    if (district != null)
                      DropdownButtonFormField<String>(
                        dropdownColor: Colors.black,
                        value: facility,
                        decoration: _dropStyle("Facility"),
                        items: ZambiaLocations.data[province]![district]!
                            .map((f) => DropdownMenuItem(
                                  value: f,
                                  child: Text(f,
                                      style: const TextStyle(
                                          color: Colors.white)),
                                ))
                            .toList(),
                        onChanged: (v) => setStateDialog(() => facility = v),
                      ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  child: const Text("Cancel", style: TextStyle(color: Colors.grey)),
                  onPressed: () => Navigator.pop(ctx),
                ),
                ElevatedButton(
                  child: const Text("Save"),
                  onPressed: () {
                    Provider.of<AuthProvider>(context, listen: false)
                        .updateClinician(
                      id: c.id,
                      name: name.text.trim(),
                      username: username.text.trim(),
                      password: password.text.trim(),
                      province: province,
                      district: district,
                      facility: facility,
                    );
                    Navigator.pop(ctx);
                  },
                ),
              ],
            );
          },
        );
      },
    );
  }

  InputDecoration _dropStyle(String label) {
    return InputDecoration(
      labelText: label,
      labelStyle: const TextStyle(color: Colors.white70),
    );
  }

  Widget _textField(TextEditingController c, String label,
      {bool obscure = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: TextField(
        controller: c,
        obscureText: obscure,
        style: const TextStyle(color: Colors.white),
        decoration: InputDecoration(
          labelText: label,
          labelStyle: const TextStyle(color: Colors.white70),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final auth = Provider.of<AuthProvider>(context);
    List<AppUser> list = auth.clinicians;

    // Filters
    list = list.where((c) {
      if (filterProvince != null && c.province != filterProvince) return false;
      if (filterDistrict != null && c.district != filterDistrict) return false;
      if (filterFacility != null && c.facility != filterFacility) return false;
      return true;
    }).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        widget.headerStats,
        const SizedBox(height: 10),

        const Text(
          "Clinician List & Filters",
          style: TextStyle(color: Colors.white, fontSize: 18),
        ),
        const SizedBox(height: 10),

        // FILTERS CARD
        Card(
          color: const Color(0xFF1E1E1E),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              children: [
                DropdownButtonFormField<String>(
                  value: filterProvince,
                  dropdownColor: Colors.black,
                  decoration: _dropStyle("Province"),
                  items: [
                    const DropdownMenuItem(
                      value: null,
                      child:
                          Text("All Provinces", style: TextStyle(color: Colors.white70)),
                    ),
                    ...ZambiaLocations.data.keys.map(
                      (p) => DropdownMenuItem(
                        value: p,
                        child: Text(p, style: const TextStyle(color: Colors.white)),
                      ),
                    )
                  ],
                  onChanged: (v) {
                    setState(() {
                      filterProvince = v;
                      filterDistrict = null;
                      filterFacility = null;
                    });
                  },
                ),

                if (filterProvince != null)
                  DropdownButtonFormField<String>(
                    value: filterDistrict,
                    dropdownColor: Colors.black,
                    decoration: _dropStyle("District"),
                    items: [
                      const DropdownMenuItem(
                        value: null,
                        child: Text("All Districts",
                            style: TextStyle(color: Colors.white70)),
                      ),
                      ...ZambiaLocations.data[filterProvince]!.keys.map(
                        (d) => DropdownMenuItem(
                          value: d,
                          child: Text(d,
                              style: const TextStyle(color: Colors.white)),
                        ),
                      ),
                    ],
                    onChanged: (v) {
                      setState(() {
                        filterDistrict = v;
                        filterFacility = null;
                      });
                    },
                  ),

                if (filterDistrict != null)
                  DropdownButtonFormField<String>(
                    value: filterFacility,
                    dropdownColor: Colors.black,
                    decoration: _dropStyle("Facility"),
                    items: [
                      const DropdownMenuItem(
                        value: null,
                        child: Text("All Facilities",
                            style: TextStyle(color: Colors.white70)),
                      ),
                      ...ZambiaLocations.data[filterProvince]![filterDistrict]!
                          .map(
                            (f) => DropdownMenuItem(
                              value: f,
                              child: Text(f,
                                  style:
                                      const TextStyle(color: Colors.white)),
                            ),
                          )
                    ],
                    onChanged: (v) => setState(() => filterFacility = v),
                  ),
              ],
            ),
          ),
        ),

        const SizedBox(height: 12),

        // LIST
        Card(
          color: const Color(0xFF1E1E1E),
          child: ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: list.length,
            separatorBuilder: (_, __) => Divider(color: Colors.white10),
            itemBuilder: (_, i) {
              final c = list[i];
              return ListTile(
                leading: const CircleAvatar(
                  backgroundColor: Colors.teal,
                  child: Icon(Icons.person, color: Colors.white),
                ),
                title: Text(c.name, style: const TextStyle(color: Colors.white)),
                subtitle: Text(
                  "${c.province} / ${c.district} / ${c.facility}",
                  style: const TextStyle(color: Colors.white70),
                ),
                trailing: IconButton(
                  icon: const Icon(Icons.edit, color: Colors.tealAccent),
                  onPressed: () => _openEditDialog(c),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────
// RIGHT SIDE: CREATE CLINICIAN PANEL
// ─────────────────────────────────────────────

class _ClinicianCreatePanel extends StatefulWidget {
  const _ClinicianCreatePanel();

  @override
  State<_ClinicianCreatePanel> createState() => _ClinicianCreatePanelState();
}

class _ClinicianCreatePanelState extends State<_ClinicianCreatePanel> {
  final _formKey = GlobalKey<FormState>();

  String? province;
  String? district;
  String? facility;

  String name = "";
  String username = "";
  String password = "";

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    _formKey.currentState!.save();

    Provider.of<AuthProvider>(context, listen: false).createClinician(
      name: name,
      username: username,
      password: password,
      province: province!,
      district: district!,
      facility: facility!,
    );

    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text("Clinician created")));

    _formKey.currentState!.reset();
    setState(() {
      province = null;
      district = null;
      facility = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      color: const Color(0xFF1E1E1E),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              const Text(
                "Create Clinician",
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 18),

              _textField("Full Name", onSave: (v) => name = v!),
              _textField("Username", onSave: (v) => username = v!),
              _textField("Password", obscure: true, onSave: (v) => password = v!),

              const SizedBox(height: 18),

              // Province
              DropdownButtonFormField<String>(
                dropdownColor: Colors.black,
                value: province,
                decoration: _dropStyle("Province"),
                items: ZambiaLocations.data.keys
                    .map((p) => DropdownMenuItem(
                          value: p,
                          child: Text(p,
                              style: const TextStyle(color: Colors.white)),
                        ))
                    .toList(),
                validator: (v) => v == null ? "Required" : null,
                onChanged: (v) {
                  setState(() {
                    province = v;
                    district = null;
                    facility = null;
                  });
                },
              ),

              if (province != null)
                DropdownButtonFormField<String>(
                  dropdownColor: Colors.black,
                  value: district,
                  decoration: _dropStyle("District"),
                  items: ZambiaLocations.data[province]!.keys
                      .map((d) => DropdownMenuItem(
                            value: d,
                            child: Text(d,
                                style: const TextStyle(color: Colors.white)),
                          ))
                      .toList(),
                  validator: (v) => v == null ? "Required" : null,
                  onChanged: (v) {
                    setState(() {
                      district = v;
                      facility = null;
                    });
                  },
                ),

              if (district != null)
                DropdownButtonFormField<String>(
                  dropdownColor: Colors.black,
                  value: facility,
                  decoration: _dropStyle("Facility"),
                  items: ZambiaLocations.data[province]![district]!
                      .map((f) => DropdownMenuItem(
                            value: f,
                            child: Text(f,
                                style: const TextStyle(color: Colors.white)),
                          ))
                      .toList(),
                  validator: (v) => v == null ? "Required" : null,
                  onChanged: (v) => setState(() => facility = v),
                ),

              const SizedBox(height: 24),

              Align(
                alignment: Alignment.centerRight,
                child: ElevatedButton.icon(
                  icon: const Icon(Icons.save),
                  label: const Text("Save"),
                  onPressed: _submit,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  InputDecoration _dropStyle(String label) {
    return InputDecoration(
      labelText: label,
      labelStyle: const TextStyle(color: Colors.white70),
    );
  }

  Widget _textField(
    String label, {
    bool obscure = false,
    required FormFieldSetter<String> onSave,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextFormField(
        obscureText: obscure,
        style: const TextStyle(color: Colors.white),
        decoration: InputDecoration(
          labelText: label,
          labelStyle: const TextStyle(color: Colors.white70),
        ),
        validator: (v) => v == null || v.isEmpty ? "Required" : null,
        onSaved: onSave,
      ),
    );
  }
}
