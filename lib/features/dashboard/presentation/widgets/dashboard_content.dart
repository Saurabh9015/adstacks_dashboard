import 'package:flutter/material.dart';
import '../../../../core/utils/responsive.dart';
import 'header.dart';
import 'top_rating_banner.dart';
import 'projects_section.dart';
import 'creators_section.dart';
import 'performance_chart.dart';
import 'right_panel.dart';

class DashboardContent extends StatelessWidget {
  const DashboardContent({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      // Vertical scrolling only
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const DashboardHeader(),
          const SizedBox(height: 16),
          const TopRatingBanner(),
          const SizedBox(height: 24),

          // RESPONSIVE ROW/COLUMN LOGIC
          LayoutBuilder(
            builder: (context, constraints) {
              if (Responsive.isMobile(context)) {
                return const Column(
                  children: [
                    ProjectsSection(),
                    SizedBox(height: 24),
                    CreatorsSection(),
                  ],
                );
              } else {
                return const Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(flex: 3, child: ProjectsSection()),
                    SizedBox(width: 24),
                    Expanded(flex: 2, child: CreatorsSection()),
                  ],
                );
              }
            },
          ),

          const SizedBox(height: 24),
          const PerformanceChart(),
          const SizedBox(height: 24),

          // Show Right Panel content at bottom if not on Desktop
          if (!Responsive.isDesktop(context)) ...[
            const RightPanel(),
            const SizedBox(height: 24),
          ],
        ],
      ),
    );
  }
}