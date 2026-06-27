import 'package:flutter/material.dart';
import '../../../../core/utils/responsive.dart';
import 'package:flutter/material.dart';

import '../widgets/dashboard_content.dart';
import '../widgets/right_panel.dart';
import '../widgets/sidebar.dart';



class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: !Responsive.isDesktop(context) ? const Sidebar() : null,
// Part of the code I provided in Step 5
      body: SafeArea(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // SIDEBAR: Only visible on Desktop
            if (Responsive.isDesktop(context))
              const Expanded(flex: 2, child: Sidebar()),

            // MAIN CONTENT: Always visible, adjusts padding/layout internally
            const Expanded(flex: 7, child: DashboardContent()),

            // RIGHT PANEL: Only visible on Desktop
            if (Responsive.isDesktop(context))
              const Expanded(flex: 3, child: RightPanel()),
          ],
        ),
      ),    );
  }
}