import 'dart:ui';
import 'package:flutter/material.dart';

class BodyPart {
  final String id;
  final String name;
  final Path path;
  Color color;

  BodyPart({
    required this.id,
    required this.name,
    required this.path,
    this.color = Colors.transparent,
  });
}