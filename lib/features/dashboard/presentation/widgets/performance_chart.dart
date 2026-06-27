import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class PerformanceChart extends StatelessWidget {
  const PerformanceChart({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // --- HEADER SECTION (FIXED WITH WRAP) ---
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.start,
            spacing: 20, // Horizontal space between title and legends
            runSpacing: 12, // Vertical space if items wrap to next line
            children: [
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Over All Performance',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF2B3674),
                    ),
                  ),
                  Text(
                    'The Years',
                    style: TextStyle(
                      color: Color(0xFFA3AED0),
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
              // Legends Row
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _buildLegendItem('Pending Done', const Color(0xFFE28989)),
                  const SizedBox(width: 16),
                  _buildLegendItem('Project Done', const Color(0xFF4318FF)),
                ],
              )
            ],
          ),
          const SizedBox(height: 40),

          // --- CHART SECTION ---
          Stack(
            children: [
              SizedBox(
                height: 250,
                child: LineChart(
                  LineChartData(
                    gridData: FlGridData(
                      show: true,
                      drawVerticalLine: false,
                      getDrawingHorizontalLine: (value) => FlLine(
                        color: const Color(0xFFF1F4FA),
                        strokeWidth: 1,
                      ),
                    ),
                    titlesData: FlTitlesData(
                      rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                      topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                      leftTitles: AxisTitles(
                        sideTitles: SideTitles(
                          showTitles: true,
                          interval: 10,
                          reservedSize: 35,
                          getTitlesWidget: (value, meta) => Text(
                            value.toInt().toString(),
                            style: const TextStyle(color: Color(0xFFA3AED0), fontSize: 12),
                          ),
                        ),
                      ),
                      bottomTitles: AxisTitles(
                        sideTitles: SideTitles(
                          showTitles: true,
                          interval: 1,
                          getTitlesWidget: (value, meta) {
                            const years = ['2015', '2016', '2017', '2018', '2019', '2020'];
                            if (value >= 0 && value < years.length) {
                              return Padding(
                                padding: const EdgeInsets.only(top: 10),
                                child: Text(
                                  years[value.toInt()],
                                  style: const TextStyle(color: Color(0xFFA3AED0), fontSize: 12),
                                ),
                              );
                            }
                            return const SizedBox();
                          },
                        ),
                      ),
                    ),
                    borderData: FlBorderData(show: false),
                    lineTouchData: LineTouchData(
                      handleBuiltInTouches: true,
                      touchTooltipData: LineTouchTooltipData(
                        tooltipBgColor: const Color(0xFF111C44).withOpacity(0.8), // Using the older property name to match your version
                      ),
                    ),
                    lineBarsData: [
                      _generateLineData(
                        color: const Color(0xFFE28989),
                        spots: [
                          const FlSpot(0, 32),
                          const FlSpot(1, 10),
                          const FlSpot(2, 42),
                          const FlSpot(3, 10),
                          const FlSpot(4, 48),
                          const FlSpot(5, 28),
                        ],
                      ),
                      _generateLineData(
                        color: const Color(0xFF4318FF),
                        spots: [
                          const FlSpot(0, 22),
                          const FlSpot(1, 15),
                          const FlSpot(2, 45),
                          const FlSpot(3, 15),
                          const FlSpot(4, 38),
                          const FlSpot(5, 28),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              // --- TOOLTIP BADGE ---
              Positioned(
                top: 20,
                right: 40,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF6E48AA), Color(0xFF9D50BB)],
                    ),
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF6E48AA).withOpacity(0.4),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      )
                    ],
                  ),
                  child: const Column(
                    children: [
                      Text('2023', style: TextStyle(color: Colors.white70, fontSize: 10)),
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.circle, color: Colors.white, size: 6),
                          SizedBox(width: 4),
                          Text('55', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14)),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  LineChartBarData _generateLineData({required Color color, required List<FlSpot> spots}) {
    return LineChartBarData(
      spots: spots,
      isCurved: true,
      curveSmoothness: 0.35,
      color: color,
      barWidth: 4,
      isStrokeCapRound: true,
      dotData: const FlDotData(show: false),
      belowBarData: BarAreaData(
        show: true,
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            color.withOpacity(0.2),
            color.withOpacity(0.01),
          ],
        ),
      ),
    );
  }

  Widget _buildLegendItem(String label, Color color) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 8),
        Text(
          label,
          style: const TextStyle(
            color: Color(0xFFA3AED0),
            fontSize: 12,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
