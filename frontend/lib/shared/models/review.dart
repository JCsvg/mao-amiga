class Review {
  const Review({
    required this.authorName,
    required this.rating,
    required this.date,
    this.comment,
  });

  final String authorName;
  final double rating;
  final String date;
  final String? comment;
}
