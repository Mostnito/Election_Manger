import 'package:election_manager/models/candidate.dart';
import 'package:election_manager/services/api_service.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/candidate_provider.dart';

class UpdateCandidateScreen extends StatefulWidget {
  static const String routeName = '/update-candidate';

  const UpdateCandidateScreen({super.key});

  @override
  State<UpdateCandidateScreen> createState() => _UpdateCandidateScreenState();
}

class _UpdateCandidateScreenState extends State<UpdateCandidateScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _votesController = TextEditingController();
  late Candidate itemId =
      ModalRoute.of(context)!.settings.arguments as Candidate;
  String? selectedStatus;
  String? selectedParty;
  String? selectedDistrcit;

  List<String> _provinces = [];

  @override
  void initState() {
    super.initState();
    _loadProvinces(); // โหลด API
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    itemId = ModalRoute.of(context)!.settings.arguments as Candidate;
    _nameController.text = itemId.name;
    _votesController.text = itemId.votes.toString();
    selectedStatus ??= itemId.status;
    selectedParty ??= itemId.party;
    selectedDistrcit ??= itemId.district;
  }

  Future<void> _loadProvinces() async {
    try {
      final data = await fetchPosts();
      setState(() {
        _provinces = data;
      });
    } catch (e) {
      debugPrint('โหลดข้อมูลไม่สำเร็จ: $e');
    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(title: const Text('แก้ไข รายชื่อนักการเมือง')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(labelText: 'ชื่อ สกุล'),
                validator: (value) {
                  if (value!.isEmpty) return 'กรุณาป้อนชื่อผู้ใช้';
                  return null;
                },
              ),
              const SizedBox(height: 20),

              TextFormField(
                controller: _votesController,
                decoration: const InputDecoration(labelText: 'คะแนน'),
                validator: (value) {
                  if (value!.isEmpty) return 'กรุณาใส่คะแนน';
                  return null;
                },
              ),
              const SizedBox(height: 20),

              DropdownButtonFormField<String>(
                decoration: const InputDecoration(
                  labelText: 'เลือก เขต/จังหวัด ',
                  border: OutlineInputBorder(),
                ),
                value: selectedDistrcit,
                items: _provinces
                    .map(
                      (district) => DropdownMenuItem<String>(
                        value: district,
                        child: Text(district),
                      ),
                    )
                    .toList(),
                onChanged: (value) {
                  selectedDistrcit = value;
                },
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'กรุณาเลือกเขตหรือจังหวัด';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),

              DropdownButtonFormField<String>(
                decoration: const InputDecoration(
                  labelText: 'เลือกพรรค',
                  border: OutlineInputBorder(),
                ),
                value: selectedParty,
                items:
                    [
                          'พรรคประชาชอน',
                          'พรรคเพื่อใคร',
                          'พรรคประชาธิปป้า',
                          'พรรครวมไทยสร้างไร',
                          'พรรคภูมิใจใคร',
                        ]
                        .map(
                          (party) => DropdownMenuItem<String>(
                            value: party,
                            child: Text(party),
                          ),
                        )
                        .toList(),
                onChanged: (value) {
                  selectedParty = value;
                },
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'กรุณาเลือกพรรค';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),

              DropdownButtonFormField<String>(
                decoration: const InputDecoration(
                  labelText: 'สถานะการเลือกตั้ง',
                  border: OutlineInputBorder(),
                ),
                value: selectedStatus,
                items: ['เสร็จสิ้น', 'กำลังเลือกตั้ง']
                    .map(
                      (status) => DropdownMenuItem<String>(
                        value: status,
                        child: Text(status),
                      ),
                    )
                    .toList(),
                onChanged: (value) {
                  selectedStatus = value;
                },
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'กรุณาเลือกสถานะ';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () async {
                  final isValid = _formKey.currentState!.validate();
                  if (!isValid) {
                    return;
                  }
                  _formKey.currentState!.save();

                  // ใช้ context.read เพื่อเรียกเมธอดจาก Provider
                  context.read<CandidateProvider>().updateCandidate(
                    itemId.id!,
                    Candidate(
                      id: itemId.id,
                      name: _nameController.text,
                      party: selectedParty!,
                      district: selectedDistrcit!,
                      votes: int.tryParse(_votesController.text) ?? 0,
                      status: selectedStatus!,
                    ),
                  );
                  Navigator.of(context).pop();
                },
                child: const Text('อัพเดตรายชื่อ'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
