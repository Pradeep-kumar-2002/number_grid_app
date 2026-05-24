import 'package:flutter/material.dart';
import '../models/number_rule.dart';

class NumberGrid extends StatelessWidget {
  final NumberRule highlightRule;
  const NumberGrid({
    super.key,
    required this.highlightRule,
  });

  @override
  Widget build(BuildContext context) {
    // Generate numbers from 1 to 100
    final List<int> numbers = List.generate(100, (index) => index + 1);
    
    return GridView.builder(
      padding: const EdgeInsets.all(12),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 10, // 10 columns for numbers 1-100
        crossAxisSpacing: 6,
        mainAxisSpacing: 6,
        childAspectRatio: 1.0, // Square cells
      ),
      itemCount: numbers.length,
      itemBuilder: (context, index) {
        final number = numbers[index];
        final bool shouldHighlight = highlightRule.matches(number);
        
        return _buildNumberCard(number, shouldHighlight);
      },
    );
  }

  Widget _buildNumberCard(int number, bool highlighted) {
    return Container(
      decoration: BoxDecoration(
        color: highlighted ? Colors.amber.shade300 : Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: highlighted ? Colors.amber.shade700 : Colors.grey.shade300,
          width: highlighted ? 2 : 1,
        ),
        boxShadow: highlighted
            ? [
                BoxShadow(
                  color: Colors.amber.withOpacity(0.3),
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ]
            : null,
      ),
      child: Center(
        child: Text(
          number.toString(),
          style: TextStyle(
            fontSize: 16,
            fontWeight: highlighted ? FontWeight.bold : FontWeight.normal,
            color: highlighted ? Colors.brown.shade800 : Colors.black87,
          ),
        ),
      ),
    );
  }
}