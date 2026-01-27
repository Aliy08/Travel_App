import 'package:travel_app/models/destination_model.dart';

final List<DestinationModel> destinationDummyData = [
  DestinationModel(
    id: '1',
    name: 'Disneyland Japan',
    city: 'Tokyo',
    country: 'Japan',
    image: 'assets/images/disney_japan.png',
    gallery: [
      'assets/images/disney_japan.png',
    ],
    rating: 4.7,
    reviews: 320,
    price: 59,
    description:
        'Disneyland Japan is a world-famous theme park located in Tokyo, Japan.',
    category: 'Theme Park',
  ),

  DestinationModel(
    id: '2',
    name: 'Eiffel Tower',
    city: 'Paris',
    country: 'France',
    image: 'assets/images/eifel.png',
    gallery: [
      'assets/images/eifel.png',
    ],
    rating: 4.8,
    reviews: 540,
    price: 75,
    description:
        'The Eiffel Tower is one of the most iconic landmarks in the world.',
    category: 'Landmark',
  ),

  DestinationModel(
    id: '3',
    name: 'Namsan Tower',
    city: 'Seoul',
    country: 'Korea',
    image: 'assets/images/namsan.png',
    gallery: [
      'assets/images/namsan.png',
    ],
    rating: 4.6,
    reviews: 410,
    price: 45,
    description:
        'Namsan Tower offers panoramic views of Seoul and is a popular tourist destination.',
    category: 'Historical',
  ),
];
