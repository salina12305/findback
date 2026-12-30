import 'package:flutter/material.dart';
import 'package:findback/widget/admin_attention_card_widget.dart';
import 'package:findback/widget/admin_metric_card_widget.dart';
import 'package:findback/widget/admin_reunited_banner_widget.dart';

class AdminHomePage extends StatelessWidget {
  const AdminHomePage({super.key});

  static const Color _darkText = Color(0xFF191919);
  static const Color _mutedText = Color(0xFF6F6F79);

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(22, 10, 22, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Admin dashboard',
            style: TextStyle(
              color: _darkText,
              fontSize: 31,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.8,
            ),
          ),
          const Text(
            'Softwarica College · Main campus',
            style: TextStyle(color: _mutedText, fontSize: 16, height: 1.25),
          ),
          const SizedBox(height: 10),
          const Text(
            'Welcome back, Hari',
            style: TextStyle(
              color: _darkText,
              fontSize: 21,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 12),
          const Row(
            children: [
              Expanded(
                child: AdminMetricCardWidget(
                  value: '128',
                  label: 'Active reports',
                  hasBorder: false,
                ),
              ),
              SizedBox(width: 7),
              Expanded(
                child: AdminMetricCardWidget(
                  value: '18',
                  label: 'Claims to review',
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          const Row(
            children: [
              Expanded(
                child: AdminMetricCardWidget(
                  value: '3,642',
                  label: 'Total users',
                  hasBorder: false,
                ),
              ),
              SizedBox(width: 7),
              Expanded(
                child: AdminMetricCardWidget(
                  value: '8',
                  label: 'Reports under review',
                ),
              ),
            ],
          ),
          const SizedBox(height: 25),
          const Text(
            'Needs your attention',
            style: TextStyle(
              color: _darkText,
              fontSize: 24,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.4,
            ),
          ),
          const SizedBox(height: 18),
          const AdminAttentionCardWidget(
            count: '18',
            countBackground: Color(0xFFFFF1D7),
            countColor: Color(0xFFA96A12),
            title: 'Ownership claims',
            subtitle: 'Verify ownership requests',
          ),
          const SizedBox(height: 12),
          const AdminAttentionCardWidget(
            count: '3',
            countBackground: Color(0xFFFFF1D7),
            countColor: Color(0xFFA96A12),
            title: 'Flagged reports',
            subtitle: 'Review reports needing attention',
          ),
          const SizedBox(height: 16),
          const AdminAttentionCardWidget(
            count: '1',
            countBackground: Color(0xFFF1EBF7),
            countColor: Color(0xFF9A4AC7),
            title: 'Possible duplicate',
            subtitle: 'FB-1045 matches FB-1042',
          ),
          const SizedBox(height: 20),
          const AdminReunitedBannerWidget(
            itemCount: '1,248',
            message: 'Helping belongings find their way home.',
          ),
        ],
      ),
    );
  }
}
