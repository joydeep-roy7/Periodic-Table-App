import 'package:flutter/material.dart';

class ChemicalElement {
  final int atomicNumber;
  final String symbol;
  final String name;
  final double atomicMass;
  final String category;
  final int period;
  final int group;

  const ChemicalElement({
    required this.atomicNumber,
    required this.symbol,
    required this.name,
    required this.atomicMass,
    required this.category,
    required this.period,
    required this.group,
  });
}


const categoryColors = {
  'alkali metal':          Color(0xFFFF6B6B),
  'alkaline earth metal':  Color(0xFFFFAA33),
  'transition metal':      Color(0xFFFFD166),
  'post-transition metal': Color(0xFF06D6A0),
  'metalloid':             Color(0xFF4ECDC4),
  'nonmetal':              Color(0xFF74B9FF),
  'halogen':               Color(0xFFA29BFE),
  'noble gas':             Color(0xFFFF7675),
  'lanthanide':            Color(0xFFE17055),
  'actinide':              Color(0xFF81ECEC),
};

Color categoryColor(String cat) =>
    categoryColors[cat] ?? const Color(0xFF636E72);