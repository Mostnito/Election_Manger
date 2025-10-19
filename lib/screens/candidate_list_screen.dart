import 'package:election_manager/screens/add_candidate_screen.dart';
import 'package:election_manager/screens/sum_candidate_screen.dart';
import 'package:election_manager/screens/update_candidate_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/candidate_provider.dart';

class CandidateListScreen extends StatelessWidget {
  static const String routeName = '/';

  const CandidateListScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('รายชื่อผู้สมัครเลือกตั้ง')),
      body: Consumer<CandidateProvider>(
        builder: (context, txProvider, child) => txProvider.candidates.isEmpty
            ? const Center(child: Text('ไม่มีรายชื่อผู้สมัครเลือกตั้ง'))
            : ListView.builder(
                itemCount: txProvider.candidates.length,
                itemBuilder: (ctx, i) {
                  final tx = txProvider.candidates[i];
                  return ListTile(
                    leading: CircleAvatar(
                      maxRadius: 18,
                      backgroundColor: tx.status == "เสร็จสิ้น"
                          ? const Color.fromARGB(255, 92, 211, 96)
                          : const Color.fromARGB(255, 255, 251, 33),
                      child: tx.status == "เสร็จสิ้น"
                          ? const Icon(Icons.check)
                          : const Icon(Icons.hourglass_top),
                    ),

                    title: Text("ชื่อ ${tx.name}"),
                    subtitle: Text("พรรค ${tx.party}  เขต ${tx.district}"),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          '${tx.votes} คะแนน',
                          style: TextStyle(
                            color: tx.status == "เสร็จสิ้น"
                                ? const Color.fromARGB(255, 6, 173, 12)
                                : const Color.fromARGB(255, 235, 55, 55),
                            fontSize: 12,
                          ),
                        ),
                        IconButton(
                          icon: Icon(
                            Icons.edit,
                            color: const Color.fromARGB(255, 228, 200, 115),
                          ),
                          onPressed: () {
                            Navigator.of(context).pushNamed(
                              UpdateCandidateScreen.routeName,
                              arguments: tx,
                            );
                          },
                        ),
                        IconButton(
                          icon: const Icon(
                            Icons.delete,
                            color: Color.fromARGB(255, 238, 89, 79),
                          ),
                          onPressed: () {
                            // เรียกเมธอด delete
                            context.read<CandidateProvider>().deleteCandidate(
                              tx.id!,
                            );
                          },
                        ),
                      ],
                    ),
                  );
                },
              ),
      ),
      floatingActionButton: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton(
            heroTag: 'sum',
            onPressed: () {
              Navigator.of(context).pushNamed(SumCandidateScreen.routeName);
            },
            tooltip: 'สรุปผล',
            child: const Icon(Icons.visibility),
          ),
          const SizedBox(width: 16),
          FloatingActionButton(
            heroTag: 'add',
            onPressed: () {
              Navigator.of(context).pushNamed(AddCandidateScreen.routeName);
            },
            tooltip: 'เพิ่มรายการ',
            child: const Icon(Icons.add),
          ),
        ],
      ),
    );
  }
}
