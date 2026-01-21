class PopularDestination {
  final String image;
  final String country;
  final String category;
  final String placeName;
  final double rating;
  final String city;
  final String nation;

  PopularDestination({
    required this.image,
    required this.country,
    required this.category,
    required this.placeName,
    required this.rating,
    required this.city,
    required this.nation,
  });
}

final List<PopularDestination> popularDestinations = [
  PopularDestination(
    image: 'assets/images/disney_japan.png',
    country: 'Japan',
    category: 'Disneyland',
    placeName: 'Disneyland Japan',
    rating: 4.7,
    city: 'Tokyo',
    nation: 'Japan',
  ),
  PopularDestination(
    image: 'assets/images/eifel.png',
    country: 'France',
    category: 'Tower',
    placeName: 'Eiffel Tower',
    rating: 4.8,
    city: 'Paris',
    nation: 'France',
  ),
  PopularDestination(
    image: 'assets/images/namsan.png',
    country: 'Korea',
    category: 'Historical',
    placeName: 'Namsan Tower',
    rating: 4.6,
    city: 'Seoul',
    nation: 'Korea',
  ),
];
