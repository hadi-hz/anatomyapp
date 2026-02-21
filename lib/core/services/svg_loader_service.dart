import 'package:anatomyapp/core/model/anatomy_body_model.dart';
import 'package:flutter/services.dart';
import 'package:path_drawing/path_drawing.dart';
import 'package:xml/xml.dart';

class SvgLoaderService {
  static Future<List<BodyPart>> loadBodyParts(String assetPath) async {
    final svgString = await rootBundle.loadString(assetPath);
    final document = XmlDocument.parse(svgString);
    final paths = document.findAllElements('path');

    List<BodyPart> parts = [];

    for (var p in paths) {
      final id = p.getAttribute('id') ?? 'unknown';
      final d = p.getAttribute('d');
      if (d == null) continue;

      final path = parseSvgPathData(d);
      parts.add(BodyPart(id: id, name: id, path: path));
    }

    return parts;
  }
}