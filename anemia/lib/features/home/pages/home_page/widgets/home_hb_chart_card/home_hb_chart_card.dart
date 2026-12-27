import 'package:anemia_ui/anemia_ui.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

final class HomeHbChartCard extends StatelessWidget {
  final List<BloodRecordEntity> records;
  final VoidCallback onAddRecord;

  const HomeHbChartCard({
    super.key,
    required this.records,
    required this.onAddRecord,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final tr = context.tr;

    if (records.isEmpty) {
      return AnemiaCard(
        color: colors.primary.withValues(alpha: 0.04),
        borderColor: colors.primary.withValues(alpha: 0.2),
        onTap: onAddRecord,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: colors.primary.withValues(alpha: 0.12),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.auto_graph_rounded,
                  color: colors.primary,
                  size: 26,
                ),
              ),
              const Gap(14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      tr.home.hbChartTitle,
                      style: context.headlineSmallTextStyle.copyWith(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: colors.textPrimary,
                      ),
                    ),
                    const Gap(2),
                    Text(
                      tr.home.hbChartEmptySubtitle,
                      style: context.bodySmallTextStyle.copyWith(
                        color: colors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.add_circle_outline_rounded,
                color: colors.primary,
                size: 22,
              ),
            ],
          ),
        ),
      );
    }

    // Chronological ordering (oldest to newest for X-axis)
    final sorted = records.reversed.toList();
    final latestRecord = sorted.last;
    final hasMultiple = sorted.length >= 2;

    double diff = 0;
    double percentChange = 0;
    if (hasMultiple) {
      final prevRecord = sorted[sorted.length - 2];
      diff = latestRecord.hemoglobin - prevRecord.hemoglobin;
      if (prevRecord.hemoglobin > 0) {
        percentChange = (diff / prevRecord.hemoglobin) * 100;
      }
    }

    final hbValues = sorted.map((r) => r.hemoglobin).toList();
    final minHb = hbValues.reduce((a, b) => a < b ? a : b);
    final maxHb = hbValues.reduce((a, b) => a > b ? a : b);
    final chartMinY = (minHb - 2.0).clamp(0.0, 30.0).floorToDouble();
    final chartMaxY = (maxHb + 2.5).clamp(17.0, 30.0).ceilToDouble();

    final spots = List.generate(
      sorted.length,
      (i) => FlSpot(i.toDouble(), sorted[i].hemoglobin),
    );

    return AnemiaCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: colors.primary.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(
                      Icons.insights_rounded,
                      color: colors.primary,
                      size: 20,
                    ),
                  ),
                  const Gap(10),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        tr.home.hbChartTitle,
                        style: context.headlineSmallTextStyle.copyWith(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: colors.textPrimary,
                        ),
                      ),
                      const Gap(2),
                      Text(
                        tr.home.recentTestsRecorded(count: sorted.length),
                        style: context.bodySmallTextStyle.copyWith(
                          fontSize: 11,
                          color: colors.textMuted,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              if (hasMultiple)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: (diff >= 0 ? colors.success : colors.warning)
                        .withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        diff >= 0
                            ? Icons.trending_up_rounded
                            : Icons.trending_down_rounded,
                        size: 16,
                        color: diff >= 0 ? colors.success : colors.warning,
                      ),
                      const Gap(4),
                      Text(
                        '${diff >= 0 ? '+' : ''}${context.localizeNumbers(diff.toStringAsFixed(1))} (${context.localizeNumbers(percentChange.abs().toStringAsFixed(1))}%)',
                        style: context.labelSmallTextStyle.copyWith(
                          fontWeight: FontWeight.w700,
                          color: diff >= 0 ? colors.success : colors.warning,
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
          const Gap(20),
          if (!hasMultiple)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: colors.backgroundSecondary,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.info_outline_rounded,
                    size: 18,
                    color: colors.textMuted,
                  ),
                  const Gap(10),
                  Expanded(
                    child: Text(
                      tr.home.hbChartSingleRecordSubtitle,
                      style: context.bodySmallTextStyle.copyWith(
                        color: colors.textSecondary,
                      ),
                    ),
                  ),
                ],
              ),
            )
          else
            SizedBox(
              height: 180,
              child: LineChart(
                LineChartData(
                  minY: chartMinY,
                  maxY: chartMaxY,
                  minX: 0,
                  maxX: (sorted.length - 1).toDouble(),
                  gridData: FlGridData(
                    show: true,
                    drawVerticalLine: false,
                    horizontalInterval: 2,
                    getDrawingHorizontalLine: (value) {
                      return FlLine(color: colors.borderLight, strokeWidth: 1);
                    },
                  ),
                  titlesData: FlTitlesData(
                    show: true,
                    topTitles: const AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                    rightTitles: const AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                    leftTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        reservedSize: 32,
                        interval: 2,
                        getTitlesWidget: (value, meta) {
                          if (value == meta.min || value == meta.max) {
                            return const SizedBox.shrink();
                          }
                          return Text(
                            context.localizeNumbers(value.toInt()),
                            style: context.bodySmallTextStyle.copyWith(
                              fontSize: 10,
                              color: colors.textMuted,
                            ),
                          );
                        },
                      ),
                    ),
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        reservedSize: 26,
                        interval: 1,
                        getTitlesWidget: (value, meta) {
                          final index = value.toInt();
                          if (index >= 0 && index < sorted.length) {
                            final date = sorted[index].date;
                            final dateStr =
                                '${context.localizeNumbers(date.day)}/${context.localizeNumbers(date.month)}';
                            return Padding(
                              padding: const EdgeInsets.only(top: 6),
                              child: Text(
                                dateStr,
                                style: context.bodySmallTextStyle.copyWith(
                                  fontSize: 10,
                                  color: colors.textMuted,
                                ),
                              ),
                            );
                          }
                          return const SizedBox.shrink();
                        },
                      ),
                    ),
                  ),
                  borderData: FlBorderData(show: false),
                  rangeAnnotations: RangeAnnotations(
                    horizontalRangeAnnotations: [
                      HorizontalRangeAnnotation(
                        y1: 12,
                        y2: 16,
                        color: colors.success.withValues(alpha: 0.08),
                      ),
                    ],
                  ),
                  extraLinesData: ExtraLinesData(
                    horizontalLines: [
                      HorizontalLine(
                        y: 12,
                        color: colors.success.withValues(alpha: 0.6),
                        strokeWidth: 1.5,
                        dashArray: [6, 4],
                        label: HorizontalLineLabel(
                          show: true,
                          alignment: Alignment.topRight,
                          padding: const EdgeInsets.only(right: 6, bottom: 2),
                          style: context.labelSmallTextStyle.copyWith(
                            fontSize: 9.5,
                            color: colors.success,
                            fontWeight: FontWeight.w600,
                          ),
                          labelResolver: (_) => tr.home.normalMin,
                        ),
                      ),
                      HorizontalLine(
                        y: 16,
                        color: colors.success.withValues(alpha: 0.35),
                        strokeWidth: 1.2,
                        dashArray: [4, 4],
                        label: HorizontalLineLabel(
                          show: true,
                          alignment: Alignment.bottomRight,
                          padding: const EdgeInsets.only(right: 6, top: 2),
                          style: context.labelSmallTextStyle.copyWith(
                            fontSize: 9,
                            color: colors.success.withValues(alpha: 0.8),
                            fontWeight: FontWeight.w500,
                          ),
                          labelResolver: (_) => tr.home.normalMax,
                        ),
                      ),
                    ],
                  ),
                  lineTouchData: LineTouchData(
                    handleBuiltInTouches: true,
                    touchTooltipData: LineTouchTooltipData(
                      getTooltipColor: (_) => colors.backgroundSurface,
                      tooltipRoundedRadius: 8,
                      tooltipBorder: BorderSide(color: colors.borderDefault),
                      getTooltipItems: (touchedSpots) {
                        return touchedSpots.map((spot) {
                          final index = spot.x.toInt();
                          if (index < 0 || index >= sorted.length) {
                            return null;
                          }
                          final rec = sorted[index];
                          final dateStr =
                              '${rec.date.year}-${rec.date.month.toString().padLeft(2, '0')}-${rec.date.day.toString().padLeft(2, '0')}';
                          return LineTooltipItem(
                            '${context.localizeNumbers(spot.y.toStringAsFixed(1))} ${tr.blood.hemoglobinUnit}\n',
                            context.labelMediumTextStyle.copyWith(
                              fontWeight: FontWeight.w800,
                              color: colors.primary,
                            ),
                            children: [
                              TextSpan(
                                text: dateStr,
                                style: context.bodySmallTextStyle.copyWith(
                                  color: colors.textMuted,
                                  fontSize: 10.5,
                                ),
                              ),
                            ],
                          );
                        }).toList();
                      },
                    ),
                  ),
                  lineBarsData: [
                    LineChartBarData(
                      spots: spots,
                      isCurved: true,
                      curveSmoothness: 0.35,
                      color: colors.primary,
                      barWidth: 3.5,
                      isStrokeCapRound: true,
                      dotData: FlDotData(
                        show: true,
                        getDotPainter: (spot, percent, barData, index) {
                          return FlDotCirclePainter(
                            radius: 4.5,
                            color: Colors.white,
                            strokeWidth: 2.5,
                            strokeColor: colors.primary,
                          );
                        },
                      ),
                      belowBarData: BarAreaData(
                        show: true,
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            colors.primary.withValues(alpha: 0.22),
                            colors.primary.withValues(alpha: 0),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}
