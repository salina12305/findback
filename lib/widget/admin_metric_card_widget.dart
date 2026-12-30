import 'package:flutter/material.dart';

class AdminMetricCardWidget extends StatelessWidget {
  const AdminMetricCardWidget({
    super.key,
    required this.value,
    required this.label,
    this.hasBorder = true,
  });

  final String value;
  final String label;
  final bool hasBorder;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 112,
      padding: const EdgeInsets.fromLTRB(18, 12, 12, 12),
      decoration: BoxDecoration(
        color: hasBorder ? Colors.white : const Color(0xFFF7F5FB),
        border: Border.all(
          color: hasBorder ? const Color(0xFFE1DFE4) : const Color(0xFFEAE5EF),
        ),
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            value,
            style: const TextStyle(
              color: Color(0xFF1A1A1A),
              fontSize: 36,
              height: 1,
              fontWeight: FontWeight.w800,
              letterSpacing: -1,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: Color(0xFF6F6F79),
              fontSize: 15,
              height: 1.1,
            ),
          ),
        ],
      ),
    );
  }
}
