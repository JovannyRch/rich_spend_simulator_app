import 'package:flutter/material.dart';

class FortuneProgressBar extends StatelessWidget {
  final double currentAmount;
  final double initialAmount;

  const FortuneProgressBar({
    super.key,
    required this.currentAmount,
    required this.initialAmount,
  });

  double get _percentage {
    if (initialAmount <= 0) return 0;
    final percentage = currentAmount / initialAmount;
    return percentage.clamp(0.0, 1.0);
  }

  Color get _progressColor {
    if (_percentage > 0.5) return Colors.green;
    if (_percentage > 0.25) return Colors.orange;
    return Colors.red;
  }

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: 0.0, end: _percentage),
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeInOut,
      builder: (context, animatedValue, child) {
        final animatedProgressColor = animatedValue > 0.5
            ? Colors.green
            : animatedValue > 0.25
                ? Colors.orange
                : Colors.red;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Remaining',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey.shade600,
                  ),
                ),
                Text(
                  '${(animatedValue * 100).toStringAsFixed(1)}%',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: animatedProgressColor,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 4),
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: LinearProgressIndicator(
                value: animatedValue,
                backgroundColor: Colors.grey.shade300,
                valueColor: AlwaysStoppedAnimation<Color>(animatedProgressColor),
                minHeight: 8,
              ),
            ),
          ],
        );
      },
    );
  }
}
