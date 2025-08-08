class RecipesModel {
  String username;
  String profilePhoto;
  int rating;
  String photo;
  String title;
  String description;
  int timeRequired;
  int reviewsCount;
  int id; // Added to store recipe ID for navigation

  RecipesModel({
    required this.username,
    required this.profilePhoto,
    required this.rating,
    required this.photo,
    required this.title,
    required this.description,
    required this.timeRequired,
    required this.reviewsCount,
    required this.id,
  });

  factory RecipesModel.fromJson(Map<String, dynamic> json) {
    final user = json['user'] as Map<String, dynamic>;
    return RecipesModel(
      id: (json['id'] is double) ? json['id'].toInt() : json['id'],
      username: user['username'],
      profilePhoto: user['profilePhoto'],
      rating: (json['rating'] is double) ? json['rating'].toInt() : json['rating'],
      photo: json['photo'],
      title: json['title'],
      description: json['description'],
      timeRequired: (json['timeRequired'] is double) ? json['timeRequired'].toInt() : json['timeRequired'],
      reviewsCount: (json['reviewsCount'] is double) ? json['reviewsCount'].toInt() : json['reviewsCount'],
    );
  }
}