class Rating {
  final String id;
  final String userId;
  final String ratedUserId;
  final double score;

  Rating({
    required this.id,
    required this.userId,
    required this.ratedUserId,
    required this.score,
  });
}
