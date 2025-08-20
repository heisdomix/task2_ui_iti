import 'package:flutter/material.dart';

class Course {
  final String id;
  final String title;
  final String description;
  final String category;
  final List<Color> colors;
  final String svgAsset;
  final String favorites;
  final String listeners;
  final List<Lesson> lessons;

  Course({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.colors,
    required this.svgAsset,
    required this.favorites,
    required this.listeners,
    required this.lessons,
  });
}

class Lesson {
  final String title;
  final String duration;

  Lesson({
    required this.title,
    required this.duration,
  });
}

class CourseContent {
  static final List<Course> courses = [
    Course(
      id: '1',
      title: '7 Days of Calm',
      description: 'Ease the mind into a restful night\'s sleep with these deep, ambient tones.',
      category: 'Calm',
      colors: [Colors.blue, Colors.purple],
      svgAsset: 'assets/image1.svg',
      favorites: '24.234',
      listeners: '34.234',
      lessons: [
        Lesson(title: 'Focus Attention', duration: '10 MIN'),
        Lesson(title: 'Body Scan', duration: '5 MIN'),
        Lesson(title: 'Making Happiness', duration: '3 MIN'),
        Lesson(title: 'Mindful Breathing', duration: '8 MIN'),
        Lesson(title: 'Body Awareness', duration: '6 MIN'),
        Lesson(title: 'Emotional Balance', duration: '7 MIN'),
      ],
    ),
    Course(
      id: '2',
      title: 'Anxiety Release',
      description: 'Release tension and find peace with guided anxiety relief sessions.',
      category: 'Anxiety',
      colors: [Colors.orange, Colors.yellow],
      svgAsset: 'assets/image2.svg',
      favorites: '18.567',
      listeners: '28.901',
      lessons: [
        Lesson(title: 'Calm Your Mind', duration: '12 MIN'),
        Lesson(title: 'Release Tension', duration: '8 MIN'),
        Lesson(title: 'Find Peace', duration: '6 MIN'),
        Lesson(title: 'Stress Relief', duration: '10 MIN'),
      ],
    ),
    Course(
      id: '3',
      title: 'Ocean Waves',
      description: 'Drift away with the soothing sounds of ocean waves and gentle guidance.',
      category: 'Sleep',
      colors: [Colors.green, Colors.blue],
      svgAsset: 'assets/image3.svg',
      favorites: '31.456',
      listeners: '42.789',
      lessons: [
        Lesson(title: 'Wave Meditation', duration: '15 MIN'),
        Lesson(title: 'Deep Sleep', duration: '20 MIN'),
        Lesson(title: 'Ocean Calm', duration: '12 MIN'),
        Lesson(title: 'Restful Night', duration: '18 MIN'),
      ],
    ),
    Course(
      id: '4',
      title: 'Sunrise',
      description: 'Start your day with positive energy and mindful morning practices.',
      category: 'Morning',
      colors: [Colors.green, Colors.yellow],
      svgAsset: 'assets/image4.svg',
      favorites: '22.123',
      listeners: '33.456',
      lessons: [
        Lesson(title: 'Morning Energy', duration: '8 MIN'),
        Lesson(title: 'Positive Start', duration: '6 MIN'),
        Lesson(title: 'Day Preparation', duration: '10 MIN'),
        Lesson(title: 'Mindful Morning', duration: '7 MIN'),
      ],
    ),
  ];

  static Course? getCourseById(String id) {
    try {
      return courses.firstWhere((course) => course.id == id);
    } catch (e) {
      return null;
    }
  }
}
