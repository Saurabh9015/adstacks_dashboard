import 'package:flutter/material.dart';

class ProjectsSection extends StatelessWidget {
  const ProjectsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        // Dark Navy background as seen in the screenshot
        color: const Color(0xFF111C44),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'All Projects',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 20),

          // Active Project (Red)
          _buildProjectItem(
            title: 'Technology behind the Blockchain',
            subtitle: 'Project #1',
           // imageUrl: 'https://images.unsplash.com/photo-1639762681485-074b7f938ba0?w=100',
            imageUrl: 'https://images.unsplash.com/photo-1642104704074-907c0698cbd9?q=80&w=150&auto=format&fit=crop',
            isActive: true,
          ),

          // Inactive Projects
          _buildProjectItem(
            title: 'Technology behind the Blockchain',
            subtitle: 'Project #1',
          //  imageUrl: 'https://images.unsplash.com/photo-1642104704074-907c0698cbd9?w=100',
            imageUrl:  'https://images.unsplash.com/photo-1639762681485-074b7f938ba0?q=80&w=150&auto=format&fit=crop',
            isActive: false,
          ),

          _buildProjectItem(
            title: 'Technology behind the Blockchain',
            subtitle: 'Project #1',
           // imageUrl: 'https://images.unsplash.com/photo-1639322537228-f710d846310a?w=100',
            imageUrl: 'https://images.unsplash.com/photo-1639322537228-f710d846310a?q=80&w=150&auto=format&fit=crop',
            isActive: false,
          ),
        ],
      ),
    );
  }

  Widget _buildProjectItem({
    required String title,
    required String subtitle,
    required String imageUrl,
    required bool isActive,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        // Conditional colors based on active state
        color: isActive ? const Color(0xFFE31A1A) : const Color(0xFF1B254B).withOpacity(0.5),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          // Project Image
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.network(
              imageUrl,
              width: 50,
              height: 50,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stack) => Container(
                width: 50, height: 50, color: Colors.blueGrey,
                child: const Icon(Icons.image, color: Colors.white70),
              ),
            ),
          ),
          const SizedBox(width: 16),

          // Text Details
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 4),
                RichText(
                  text: TextSpan(
                    style: TextStyle(
                      color: isActive ? Colors.white70 : Colors.grey,
                      fontSize: 12,
                    ),
                    children: [
                      TextSpan(text: '$subtitle  •  '),
                      const TextSpan(
                        text: 'See project details',
                        style: TextStyle(
                          decoration: TextDecoration.underline,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Edit Icon
          Icon(
            Icons.edit_outlined,
            size: 20,
            color: isActive ? Colors.white : Colors.white38,
          ),
        ],
      ),
    );
  }
}
