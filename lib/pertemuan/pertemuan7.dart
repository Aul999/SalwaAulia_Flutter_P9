import 'package:flutter/material.dart';

class RadiobuttonPage extends StatefulWidget {
  const RadiobuttonPage({super.key});

  @override
  State<RadiobuttonPage> createState() => _RadiobuttonPageState();
}

class _RadiobuttonPageState extends State<RadiobuttonPage>
    with SingleTickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _umurController = TextEditingController();

  String? _selectedGender;
  String? _selectedJob;
  String? _selectedWorkType;

  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;

  final List<Map<String, dynamic>> _jobOptions = [
    {
      'value': 'Admin',
      'icon': Icons.support_agent,
      'color': const Color(0xFF2196F3),
    },
    {
      'value': 'Guru',
      'icon': Icons.school,
      'color': const Color(0xFF4CAF50),
    },
    {
      'value': 'Programmer',
      'icon': Icons.code,
      'color': const Color(0xFF9C27B0),
    },
    {
      'value': 'Pengusaha',
      'icon': Icons.business,
      'color': const Color(0xFFFF9800),
    },
    {
      'value': 'Desainer',
      'icon': Icons.design_services,
      'color': const Color(0xFFE91E63),
    },
  ];

  final List<Map<String, dynamic>> _workTypeOptions = [
    {
      'value': 'Full Time',
      'subtitle': 'Bekerja 40 jam/minggu',
      'icon': Icons.work,
      'color': const Color(0xFF00897B),
    },
    {
      'value': 'Part Time',
      'subtitle': 'Bekerja < 40 jam/minggu',
      'icon': Icons.access_time,
      'color': const Color(0xFFD200D1),
    },
    {
      'value': 'Freelance',
      'subtitle': 'Pekerja lepas',
      'icon': Icons.laptop,
      'color': const Color(0xFFF7BF42),
    },
    {
      'value': 'Kontrak',
      'subtitle': 'Perjanjian waktu tertentu',
      'icon': Icons.description,
      'color': const Color(0xFFD85100),
    },
  ];

  @override
  void initState() {
    super.initState();

    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );

    _fadeAnimation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeOut,
    );

    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    _nameController.dispose();
    _umurController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        title: const Text("Form RadioButton"),
        centerTitle: true,
        backgroundColor: const Color(0xFF00695C),
      ),
      body: FadeTransition(
        opacity: _fadeAnimation,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildSectionTitle("Data Diri"),

                const SizedBox(height: 12),

                _buildTextField(
                  controller: _nameController,
                  label: "Nama Lengkap",
                  icon: Icons.person,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Nama tidak boleh kosong";
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 16),

                _buildTextField(
                  controller: _umurController,
                  label: "Umur",
                  icon: Icons.cake,
                  keyboardType: TextInputType.number,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Umur tidak boleh kosong";
                    }

                    int? age = int.tryParse(value);

                    if (age == null || age < 17 || age > 100) {
                      return "Umur harus 17 - 100";
                    }

                    return null;
                  },
                ),

                const SizedBox(height: 24),

                _buildSectionTitle("Jenis Kelamin"),

                Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    children: [
                      RadioListTile<String>(
                        value: "Laki-laki",
                        groupValue: _selectedGender,
                        title: const Text("Laki-laki"),
                        onChanged: (value) {
                          setState(() {
                            _selectedGender = value;
                          });
                        },
                      ),
                      RadioListTile<String>(
                        value: "Perempuan",
                        groupValue: _selectedGender,
                        title: const Text("Perempuan"),
                        onChanged: (value) {
                          setState(() {
                            _selectedGender = value;
                          });
                        },
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 24),

                _buildSectionTitle("Pekerjaan"),

                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: _jobOptions.map((job) {
                    return ChoiceChip(
                      label: Text(job['value']),
                      avatar: Icon(
                        job['icon'],
                        color: Colors.white,
                        size: 18,
                      ),
                      selectedColor: job['color'],
                      labelStyle: TextStyle(
                        color: _selectedJob == job['value']
                            ? Colors.white
                            : Colors.black,
                      ),
                      selected: _selectedJob == job['value'],
                      onSelected: (selected) {
                        setState(() {
                          _selectedJob =
                              selected ? job['value'] : null;
                        });
                      },
                    );
                  }).toList(),
                ),

                const SizedBox(height: 24),

                _buildSectionTitle("Tipe Pekerjaan"),

                Column(
                  children: _workTypeOptions.map((work) {
                    return Card(
                      margin: const EdgeInsets.only(bottom: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: RadioListTile<String>(
                        value: work['value'],
                        groupValue: _selectedWorkType,
                        activeColor: work['color'],
                        secondary: Icon(
                          work['icon'],
                          color: work['color'],
                        ),
                        title: Text(work['value']),
                        subtitle: Text(work['subtitle']),
                        onChanged: (value) {
                          setState(() {
                            _selectedWorkType = value;
                          });
                        },
                      ),
                    );
                  }).toList(),
                ),

                const SizedBox(height: 30),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: _submitForm,
                    icon: const Icon(Icons.save),
                    label: const Text("Simpan"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF00695C),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.bold,
        color: Color(0xFF00695C),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    required String? Function(String?) validator,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return TextFormField(
      controller: controller,
      validator: validator,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
        ),
      ),
    );
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      if (_selectedGender == null) {
        _showMessage("Pilih jenis kelamin");
        return;
      }

      if (_selectedJob == null) {
        _showMessage("Pilih pekerjaan");
        return;
      }

      if (_selectedWorkType == null) {
        _showMessage("Pilih tipe pekerjaan");
        return;
      }

      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text("Data Berhasil Disimpan"),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildInfoRow("Nama", _nameController.text),
              _buildInfoRow("Umur", _umurController.text),
              _buildInfoRow("Gender", _selectedGender!),
              _buildInfoRow("Pekerjaan", _selectedJob!),
              _buildInfoRow("Tipe Kerja", _selectedWorkType!),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("OK"),
            ),
          ],
        ),
      );
    }
  }

  Widget _buildInfoRow(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Text(
            "$title : ",
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          Expanded(
            child: Text(value),
          ),
        ],
      ),
    );
  }

  void _showMessage(String text) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(text)),
    );
  }
}