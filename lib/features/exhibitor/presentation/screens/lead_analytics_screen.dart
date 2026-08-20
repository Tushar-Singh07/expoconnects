import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fl_chart/fl_chart.dart';
import '../providers/leads_provider.dart';

class LeadAnalyticsScreen extends ConsumerWidget {
  const LeadAnalyticsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final statsAsync = ref.watch(leadStatsNotifierProvider);
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.background,
      appBar: AppBar(
        title: const Text('Lead Insights'),
        backgroundColor: colorScheme.surface,
        surfaceTintColor: colorScheme.surface,
      ),
      body: statsAsync.when(
        data: (stats) => stats == null 
          ? _buildEmptyState(colorScheme)
          : SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildSectionTitle('LEAD QUALITY', colorScheme),
                  const SizedBox(height: 16),
                  _buildPieChart(stats, colorScheme),
                  const SizedBox(height: 40),
                  _buildSectionTitle('CAPTURE TREND', colorScheme),
                  const SizedBox(height: 16),
                  _buildLineChart(stats, colorScheme),
                ],
              ),
            ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, s) => Center(child: Text('Error: $e')),
      ),
    );
  }

  Widget _buildSectionTitle(String title, ColorScheme colorScheme) {
    return Text(title, style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: colorScheme.onSurfaceVariant, letterSpacing: 1.2));
  }

  Widget _buildEmptyState(ColorScheme colorScheme) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.insights_rounded, size: 80, color: colorScheme.onSurfaceVariant.withOpacity(0.5)),
          const SizedBox(height: 20),
          Text('No analytics available yet', style: TextStyle(color: colorScheme.onSurfaceVariant, fontSize: 18)),
          const SizedBox(height: 8),
          const Text('Capture more leads to see trends', style: TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }

  Widget _buildPieChart(dynamic stats, ColorScheme colorScheme) {
    final dist = stats.statusDistribution;
    final hotCount = dist['hot'] ?? 0;
    final warmCount = dist['warm'] ?? 0;
    final coldCount = dist['cold'] ?? 0;
    final total = hotCount + warmCount + coldCount;

    if (total == 0) {
      return Container(
        height: 250,
        decoration: BoxDecoration(
          color: colorScheme.surface,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: colorScheme.outlineVariant),
        ),
        child: const Center(child: Text('No lead distribution data')),
      );
    }

    return Container(
      height: 250,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: colorScheme.outlineVariant),
      ),
      child: PieChart(
        PieChartData(
          sectionsSpace: 4,
          centerSpaceRadius: 40,
          sections: [
            if (hotCount > 0)
              PieChartSectionData(
                value: hotCount.toDouble(), 
                color: Colors.red, 
                title: 'Hot', 
                radius: 50, 
                titleStyle: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12)
              ),
            if (warmCount > 0)
              PieChartSectionData(
                value: warmCount.toDouble(), 
                color: Colors.orange, 
                title: 'Warm', 
                radius: 50, 
                titleStyle: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12)
              ),
            if (coldCount > 0)
              PieChartSectionData(
                value: coldCount.toDouble(), 
                color: Colors.blue, 
                title: 'Cold', 
                radius: 50, 
                titleStyle: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12)
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildLineChart(dynamic stats, ColorScheme colorScheme) {
    final trend = stats.growthTrend;
    
    if (trend.isEmpty) {
      return Container(
        height: 250,
        decoration: BoxDecoration(
          color: colorScheme.surface,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: colorScheme.outlineVariant),
        ),
        child: const Center(child: Text('No trend data available')),
      );
    }

    final List<FlSpot> spots = trend.asMap().entries.map<FlSpot>((e) {
      final int count = e.value['count'] ?? 0;
      return FlSpot(e.key.toDouble(), count.toDouble());
    }).toList();

    return Container(
      height: 250,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: colorScheme.outlineVariant),
      ),
      child: LineChart(
        LineChartData(
          gridData: const FlGridData(show: false),
          titlesData: const FlTitlesData(
            show: true,
            topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
            rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
            bottomTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
          ),
          borderData: FlBorderData(show: false),
          lineBarsData: [
            LineChartBarData(
              spots: spots,
              isCurved: true,
              color: colorScheme.primary,
              barWidth: 4,
              dotData: const FlDotData(show: true),
              belowBarData: BarAreaData(show: true, color: colorScheme.primary.withOpacity(0.1)),
            ),
          ],
        ),
      ),
    );
  }
}
