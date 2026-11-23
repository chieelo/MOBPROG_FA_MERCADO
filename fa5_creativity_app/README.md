# fa5_creativity_app

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Learn Flutter](https://docs.flutter.dev/get-started/learn-flutter)
- [Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Flutter learning resources](https://docs.flutter.dev/reference/learning-resources)

For help getting started with Flutter development, view the [online documentation](https://docs.flutter.dev/), which offers tutorials, samples, guidance on mobile development, and a full API reference.

## About Charot

Charot is a fun app that helps you find a new way to view life and make decisions based on fortune. It is perfect for indecisive people and those who believe in fate and what a pure oracle has to say.

## Features

1. **Yes or No Oracle** – Ask the oracle a closed-ended question (one that can be answered with Yes, No, or Maybe). When you click the reveal button, it will give you the answer you've been waiting for, accompanied by a meme that could either make or break the answer.

2. **Charot Tarot** – On the other tabs, we have Charot Tarot, which involves four important categories to choose from: Love, Life, Career, and Study.

   - **Love, Life, Career, and Study** – Charot will randomly give you a movie or a series associated with your chosen category. It might just be the answer or reference you've been looking for.

   Just like what tarot readers always say: *Take what resonates, leave what doesn't.* Charot!

## API used
1. **YesNoOracle API** - Random yes/no/maybe answers in 7 themed oracle voices (Magic 8 Ball, Tarot, and more). GET request returns a random yes, no, or maybe as JSON.
Base url: https://yesnooracle.app/api/oracle
Documentation link: https://yesnooracle.app/api

2. **Imgflip** - Gets an array of popular memes. 
Base url: https://api.imgflip.com/get_memes
Documentation link: https://imgflip.com/api

3. **TMDb** - Community-based movie data. 
Base url: https://api.themoviedb.org/3
Documentation link: https://developer.themoviedb.org/docs/getting-started
As for this API, I created an account first in https://www.themoviedb.org/. Go to settings, choose API tab and requested an API key. They gave me API Read Access Token that can be seen at the bottom in order to run the app with the TMDb feature. 
*Reference. This is the genre ids provided by the TMDb.*
  https://developer.themoviedb.org/reference/genre-movie-list
   {
   "genres": [
      {
         "id": 28,
         "name": "Action"
      },
      {
         "id": 12,
         "name": "Abenteuer" - adventure
      },
      {
         "id": 16,
         "name": "Animation"
      },
      {
         "id": 35,
         "name": "Komödie" - comedy
      },
      {
         "id": 80,
         "name": "Krimi"
      },
      {
         "id": 99,
         "name": "Dokumentarfilm"
      },
      {
         "id": 18,
         "name": "Drama"
      },
      {
         "id": 10751,
         "name": "Familie"
      },
      {
         "id": 14,
         "name": "Fantasy"
      },
      {
         "id": 36,
         "name": "Historie"
      },
      {
         "id": 27,
         "name": "Horror"
      },
      {
         "id": 10402,
         "name": "Musik"
      },
      {
         "id": 9648,
         "name": "Mystery"
      },
      {
         "id": 10749,
         "name": "Liebesfilm" - romantic film
      },
      {
         "id": 878,
         "name": "Science Fiction"
      },
      {
         "id": 10770,
         "name": "TV-Film"
      },
      {
         "id": 53,
         "name": "Thriller"
      },
      {
         "id": 10752,
         "name": "Kriegsfilm"
      },
      {
         "id": 37,
         "name": "Western"
      }
   ]
   }

   https://developer.themoviedb.org/reference/genre-tv-list

   {
   "genres": [
      {
         "id": 10759,
         "name": "Action & Adventure"
      },
      {
         "id": 16,
         "name": "Animation"
      },
      {
         "id": 35,
         "name": "Komödie"
      },
      {
         "id": 80,
         "name": "Krimi"
      },
      {
         "id": 99,
         "name": "Dokumentarfilm"
      },
      {
         "id": 18,
         "name": "Drama"
      },
      {
         "id": 10751,
         "name": "Familie"
      },
      {
         "id": 10762,
         "name": "Kids"
      },
      {
         "id": 9648,
         "name": "Mystery"
      },
      {
         "id": 10763,
         "name": "News"
      },
      {
         "id": 10764,
         "name": "Reality"
      },
      {
         "id": 10765,
         "name": "Sci-Fi & Fantasy"
      },
      {
         "id": 10766,
         "name": "Soap"
      },
      {
         "id": 10767,
         "name": "Talk"
      },
      {
         "id": 10768,
         "name": "War & Politics"
      },
      {
         "id": 37,
         "name": "Western"
      }
   ]
   }


## How to Run

Run the following command in your terminal:

```bash
flutter run --dart-define=TMDB_ACCESS_TOKEN=eyJhbGciOiJIUzI1NiJ9.eyJhdWQiOiI3ZWI0NTA4NjBjMjQ3ODQ3MjUyZGVjZGQ4MDI3M2NiMiIsIm5iZiI6MTc5NTM2MDc4MS4wNTYsInN1YiI6IjZiMDMwODBkMjJkYTA4ZTNlMDhmYzQzYyIsInNjb3BlcyI6WyJhcGlfcmVhZCJdLCJ2ZXJzaW9uIjoxfQ.7LPfUdkF_llnRgnTXYAuT5ws8O9dqOXXXBVHDeLDYJA
```
