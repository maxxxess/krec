import 'package:flutter/widgets.dart';

class Course {
  const Course({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.icon,
    required this.badge,
    required this.duration,
    required this.mode,
    required this.note,
    this.badgeIsDark = false,
    this.details,
  });

  final String id;
  final String title;
  final String description;
  final String category; // ai-ict, language, career, visa
  final IconData icon;
  final String badge;
  final bool badgeIsDark; // dark badge text instead of blue
  final String duration;
  final String mode;
  final String note;
  final CourseDetails? details; // null = no price or curriculum yet
}

class CourseDetails {
  const CourseDetails({
    required this.batch,
    required this.summary,
    required this.price,
    required this.priceNote,
    required this.facts,
    required this.modules,
    required this.benefits,
  });

  final String batch;
  final String summary;
  final String price;
  final String priceNote;
  final List<StatItem> facts;
  final List<CourseModule> modules;
  final List<String> benefits;
}

class CourseModule {
  const CourseModule(this.title, this.description, this.weeks);

  final String title;
  final String description;
  final String weeks;
}

/// Icon + title + text + small tag. Used by Home programs and learning methods.
class InfoItem {
  const InfoItem({
    required this.icon,
    required this.title,
    required this.description,
    required this.tag,
  });

  final IconData icon;
  final String title;
  final String description;
  final String tag;
}

class StatItem {
  const StatItem(this.value, this.label, [this.note = '']);

  final String value;
  final String label;
  final String note;
}

class ScheduleItem {
  const ScheduleItem(this.title, this.time);

  final String title;
  final String time;
}
