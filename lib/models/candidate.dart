class Candidate {
  final int? id;
  final String name;
  final String party;
  final String district;
  final int votes;
  final String status;

  Candidate({
    this.id,
    required this.name,
    required this.party,
    required this.district,
    required this.votes,
    required this.status,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'party': party,
      'district': district,
      'votes': votes,
      'status': status,
    };
  }

  factory Candidate.fromMap(Map<String, dynamic> map) {
    return Candidate(
      id: map['id'],
      name: map['name'],
      party: map['party'],
      district: map['district'],
      votes: map['votes'],
      status: map['status'],
    );
  }

}

