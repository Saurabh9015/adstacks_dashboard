import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';

class RightPanel extends StatelessWidget {
  const RightPanel({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
      decoration: const BoxDecoration(color: Color(0xFF111C44)),
      child: SingleChildScrollView(
        child: Column(
          children: [
            const Text(
              'GENERAL 10:00 AM TO 7:00 PM',
              style: TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 24),

            // White Calendar
            Container(
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(24)),
              padding: const EdgeInsets.all(12),
              child: TableCalendar(
                focusedDay: DateTime(2023, 10, 27),
                firstDay: DateTime.utc(2020),
                lastDay: DateTime.utc(2030),
                headerStyle: const HeaderStyle(
                  formatButtonVisible: false,
                  titleCentered: true,
                  titleTextStyle: TextStyle(color: Color(0xFF2B3674), fontWeight: FontWeight.bold),
                ),
                calendarStyle: const CalendarStyle(
                  todayDecoration: BoxDecoration(color: Color(0xFF4318FF), shape: BoxShape.circle),
                  defaultTextStyle: TextStyle(color: Color(0xFF2B3674), fontSize: 12),
                  weekendTextStyle: TextStyle(color: Color(0xFF2B3674), fontSize: 12),
                ),
                // Highlight specific days to match image
                selectedDayPredicate: (day) => day.day == 27 || day.day == 30,
              ),
            ),
            const SizedBox(height: 30),

            // Birthday Card
            _CelebrationCard(
              title: 'Today Birthday',
              count: 2,
              buttonText: 'Birthday Wishing',
              images: const [
                'https://images.unsplash.com/photo-1544005313-94ddf0286df2?w=100',
                'https://images.unsplash.com/photo-1554151228-14d9def656e4?w=100',
              ],
            ),
            const SizedBox(height: 20),

            // Anniversary Card
            _CelebrationCard(
              title: 'Anniversary',
              count: 3,
              buttonText: 'Anniversary Wishing',
              images: const [
                'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=100',
                'https://images.unsplash.com/photo-1506794778202-cad84cf45f1d?w=100',
                'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=100',
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _CelebrationCard extends StatelessWidget {
  final String title;
  final int count;
  final String buttonText;
  final List<String> images;

  const _CelebrationCard({required this.title, required this.count, required this.buttonText, required this.images});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF2B3674).withOpacity(0.4),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.auto_awesome, color: Colors.orangeAccent, size: 16),
              const SizedBox(width: 8),
              Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 15)),
              const SizedBox(width: 8),
              const Icon(Icons.auto_awesome, color: Colors.orangeAccent, size: 16),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: images.map((url) => Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: CircleAvatar(radius: 18, backgroundImage: NetworkImage(url)),
            )).toList(),
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text('Total  ', style: TextStyle(color: Colors.grey, fontSize: 14)),
              const Text('|  ', style: TextStyle(color: Colors.white24, fontSize: 20, fontWeight: FontWeight.w200)),
              Text('$count', style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
              const Text('  |', style: TextStyle(color: Colors.white24, fontSize: 20, fontWeight: FontWeight.w200)),
            ],
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFA389F4), // Lavender Button
              foregroundColor: Colors.white,
              minimumSize: const Size(double.infinity, 48),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              elevation: 0,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.send_rounded, size: 16),
                const SizedBox(width: 8),
                Text(buttonText, style: const TextStyle(fontWeight: FontWeight.bold)),
              ],
            ),
          )
        ],
      ),
    );
  }
}

