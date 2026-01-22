
class MatchModel {
  final String id;
  final String team1;
  final String team2;
  final String score1;
  final String score2;
  final String overs;
  final String status; // e.g., "Live", "Completed"
  final String toss;

  MatchModel({
    required this.id,
    required this.team1,
    required this.team2,
    required this.score1,
    required this.score2,
    required this.overs,
    required this.status,
    required this.toss,
  });

  factory MatchModel.fromMap(Map<String, dynamic> data, String documentId) {
    return MatchModel(
      id: documentId,
      team1: data['team1'] ?? 'Team A',
      team2: data['team2'] ?? 'Team B',
      score1: data['score1'] ?? '0/0',
      score2: data['score2'] ?? '0/0',
      overs: data['overs'] ?? '0.0',
      status: data['status'] ?? 'Scheduled',
      toss: data['toss'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'team1': team1,
      'team2': team2,
      'score1': score1,
      'score2': score2,
      'overs': overs,
      'status': status,
      'toss': toss,
    };
  }
}
