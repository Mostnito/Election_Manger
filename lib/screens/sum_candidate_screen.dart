import 'package:election_manager/providers/candidate_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SumCandidateScreen extends StatefulWidget {
  static const routeName = '/sum';
  const SumCandidateScreen({super.key});

  @override
  State<SumCandidateScreen> createState() => _SumCandidateScreenState();
}

class _SumCandidateScreenState extends State<SumCandidateScreen> {
  List<Map<String, dynamic>> _sumData = [];

  @override
  void initState() {
    super.initState();
    _loadSumData();
  }

  Future<void> _loadSumData() async {
    final provider = Provider.of<CandidateProvider>(context, listen: false);
    final data = await provider.sumCandidate();

    setState(() {
      _sumData = data;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('สรุปคะแนนรวม')),
      body: ListView.builder(
        itemCount: _sumData.length,
        itemBuilder: (context, index) {
          final item = _sumData[index];
          return Card(
            color: Colors.lightBlueAccent,
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: const Color.fromRGBO(7, 73, 255, 1),
                child: Text(
                  '${index + 1}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              title: Text(
                item['party'],
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
              trailing: Text(
                '${item['total_votes']} คะแนน',
                style: TextStyle(
                  color: const Color.fromARGB(255, 6, 64, 255),
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
