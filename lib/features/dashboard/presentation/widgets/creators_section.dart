import 'package:flutter/material.dart';

class CreatorsSection extends StatelessWidget {
  const CreatorsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      // Ensure the container takes full available width but doesn't go infinite
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFF111C44),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text(
            'Top Creators',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 24),

          // HEADER ROW - Fixed with finite constraints
          Row(
            children: [
              Expanded(
                flex: 3,
                child: Text('Name',
                    style: TextStyle(color: Color(0xFFA3AED0), fontSize: 13)),
              ),
              Expanded(
                flex: 2,
                child: Text('Artworks',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Color(0xFFA3AED0), fontSize: 13)),
              ),
              Expanded(
                flex: 2,
                child: Text('Rating',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Color(0xFFA3AED0), fontSize: 13)),
              ),
            ],
          ),
          const SizedBox(height: 12),
          const Divider(color: Colors.white10, height: 1),
          const SizedBox(height: 12),

          // List of Creators
          _buildCreatorRow('@maddison_c21', '9821', 0.85, 'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=150'),
          _buildCreatorRow('@karl.will02', '7032', 0.65, 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=150'),
          _buildCreatorRow('@maddison_c21', '9821', 0.95, 'https://images.unsplash.com/photo-1573496359142-b8d87734a5a2?w=150'),
          _buildCreatorRow('@maddison_c21', '9821', 0.75, 'https://images.unsplash.com/photo-1580489944761-15a19d654956?w=150'),
        ],
      ),
    );
  }

  Widget _buildCreatorRow(String name, String artworks, double rating, String imgUrl) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          Expanded(
            flex: 3,
            child: Row(
              children: [
                CircleAvatar(
                  radius: 16,
                  backgroundImage: NetworkImage(imgUrl),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    name,
                    style: const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w500),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            flex: 2,
            child: Text(
              artworks,
              style: const TextStyle(color: Colors.white70, fontSize: 13),
              textAlign: TextAlign.center,
            ),
          ),
          Expanded(
            flex: 2,
            child: Center(
              child: SizedBox(
                width: 60,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: LinearProgressIndicator(
                    value: rating,
                    minHeight: 8,
                    backgroundColor: Colors.white10,
                    color: const Color(0xFF4318FF),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}