import 'package:fa6_mercado/models/movies.dart';

class Movie {
  Movie._();

  static final List<Movies> movies = [
    const Movies(
      id: '1',
      title: 'The Hows of Us',
      year: '2018',
      ratings: '6.9',
    ),
    const Movies(
      id: '2',
      title: "She's Dating the Gangster",
      year: '2014',
      ratings: '7.1',
    ),
    const Movies(
      id: '3',
      title: 'Barcelona',
      year: '2016',
      ratings: '6.7',
    ),
    const Movies(
      id: '4',
      title: "Can't Help Falling in Love",
      year: '2017',
      ratings: '6.8',
    ),
    const Movies(
      id: '5',
      title: 'Crazy Beautiful You',
      year: '2015',
      ratings: '6.9',
    ),
  ];
}