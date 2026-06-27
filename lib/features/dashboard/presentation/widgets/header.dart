import 'package:flutter/material.dart';
import '../../../../core/utils/responsive.dart';

class DashboardHeader extends StatelessWidget {
  const DashboardHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Column(
        children: [
          // Row 1: Home Title, Actions, and Profile
          Row(
            children: [
              if (!Responsive.isDesktop(context))
                IconButton(
                  icon: const Icon(Icons.menu, color: Color(0xFF2B3674)),
                  onPressed: () => Scaffold.of(context).openDrawer(),
                ),
              const Text(
                'Home',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF2B3674),
                ),
              ),
              const Spacer(),

              // Top Action Icons
              _buildActionIcon(Icons.calendar_view_day_rounded),
              _buildActionIcon(Icons.notifications_none_rounded),
              _buildActionIcon(Icons.power_settings_new_rounded),

              const SizedBox(width: 12),

              // Profile Avatar
             /* const CircleAvatar(
                radius: 18,
                backgroundImage: NetworkImage('https://i.pravatar.cc/150?img=12'),
              ),*/
              const CircleAvatar(
                radius: 18,
                backgroundColor: Color(0xFFF4F7FE),
                backgroundImage: NetworkImage(
                  'https://images.unsplash.com/photo-1494790108377-be9c29b29330?q=80&w=150&auto=format&fit=crop',
                ),
              ),
            ],
          ),

          const SizedBox(height: 16), // Gap between Home line and Search line

          // Row 2: Custom Search Bar (Matching your image)
          Container(
            height: 50,
            padding: const EdgeInsets.symmetric(horizontal: 20),
            decoration: BoxDecoration(
              color: const Color(0xFF2B3674), // Dark Navy Background
              borderRadius: BorderRadius.circular(30), // Stadium shape
            ),
            child: const TextField(
              style: TextStyle(color: Colors.white),
              cursorColor: Colors.white,
              decoration: InputDecoration(
                hintText: 'Search',
                hintStyle: TextStyle(color: Colors.white54, fontSize: 16),
                border: InputBorder.none,
                // Placing Search Icon on the Right
                suffixIcon: Icon(
                  Icons.search,
                  color: Colors.white70,
                  size: 24,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionIcon(IconData icon) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 6),
      child: Icon(icon, color: const Color(0xFF000000) , size: 22),
    );
  }
}
