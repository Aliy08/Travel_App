class DestinationModel {
  final String id;
  final String name;
  final String city;
  final String country;
  final String image;
  final List<String> gallery;
  final double rating;
  final int reviews;
  final int price;
  final String description;
  final String category;

  DestinationModel({
    required this.id,
    required this.name,
    required this.city,
    required this.country,
    required this.image,
    required this.gallery,
    required this.rating,
    required this.reviews,
    required this.price,
    required this.description,
    required this.category,
  });
}
