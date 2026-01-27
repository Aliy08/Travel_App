class PopularDestination {
  final String id;
  final String image;
  final String country;
  final String category;
  final String placeName;
  final double rating;
  final String city;
  final String nation;
  final int price;
  final String description;

  PopularDestination(
      {required this.id,
      required this.image,
      required this.country,
      required this.category,
      required this.placeName,
      required this.rating,
      required this.city,
      required this.nation,
      required this.price,
      required this.description});
}

final List<PopularDestination> popularDestinations = [
  PopularDestination(
      id: '1',
      image: 'assets/images/disney_japan.png',
      country: 'Japan',
      category: 'Disneyland',
      placeName: 'Disneyland Japan',
      rating: 4.7,
      city: 'Tokyo',
      nation: 'Japan',
      price: 59,
      description:
          "Disneyland Japan is a world-famous theme park located in Tokyo, Japan. It is one of the most popular tourist attractions in the country, offering a magical experience for visitors of all ages."),
  PopularDestination(
      id: '2',
      image: 'assets/images/eifel.png',
      country: 'France',
      category: 'Tower',
      placeName: 'Eiffel Tower',
      rating: 4.8,
      city: 'Paris',
      nation: 'France',
      price: 75,
      description:
          "The Eifell Tower is one of the most iconic landmarks in the world. Located in Paris, France, it offers breathtaking views of the city and is a must visit for tourists."),
  PopularDestination(
      id: '3',
      image: 'assets/images/namsan.png',
      country: 'Korea',
      category: 'Historical',
      placeName: 'Namsan Tower',
      rating: 4.6,
      city: 'Seoul',
      nation: 'Korea',
      price: 45,
      description:
          "Namsan Tower is a famous landmark in Seoul, South Korea. It offers panoramic views of the city and is a popular spot for tourists and locals alike."),
];
