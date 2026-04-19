import 'package:flutter/material.dart';

import 'element.dart';

class ElementCell extends StatelessWidget {
  final ChemicalElement element;
  final bool highlighted;
  final VoidCallback onTap;

  const ElementCell({
    super.key,
    required this.element,
    required this.highlighted,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final color = categoryColor(element.category);
    final bg = highlighted ? color.withOpacity(0.18) : const Color(0xFF0D1220);
    final border = highlighted ? color.withOpacity(0.6) : Colors.white10;

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(6),
          border: Border.all(color: border, width: 1),
        ),
        child: highlighted
            ? Padding(
          padding: const EdgeInsets.all(3),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                '${element.atomicNumber}',
                style: TextStyle(
                  color: color.withOpacity(0.8),
                  fontSize: 8,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                element.symbol,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  height: 1.1,
                ),
              ),
              Text(
                element.name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: Colors.white60,
                  fontSize: 6.5,
                ),
              ),
              Text(
                element.atomicMass.toStringAsFixed(2),
                style: TextStyle(
                  color: color.withOpacity(0.7),
                  fontSize: 7,
                ),
              ),
            ],
          ),
        )
            : Center(
          child: Text(
            element.symbol,
            style: const TextStyle(
              color: Colors.white12,
              fontSize: 13,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}