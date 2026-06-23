import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Doughnut Chart Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const DoughnutChartWithLegend(),
    );
  }
}

class ChartData {
  ChartData(this.category, this.value, this.color);
  final String category;
  final double value;
  final Color color;
}

class DoughnutChartWithLegend extends StatelessWidget {
  const DoughnutChartWithLegend({super.key});

  @override
  Widget build(BuildContext context) {
    final List<ChartData> chartData = [
      ChartData('Normal', 43, const Color(0xFF3BFFC5)),
      ChartData('Interrupt', 28, const Color(0xFF44A7FF)),
      ChartData('Alarm', 7, const Color(0xFFFF9C4A)),
      ChartData('Fault', 10, const Color(0xFFF8D834)),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('设备分布统计')),
      body: Center(
        child: Container(
          height: 300,
          padding: const EdgeInsets.all(16),
          child: SfCircularChart(
            title: ChartTitle(text: ''),
            legend: Legend(
              isVisible: true,
              position: LegendPosition.bottom,
              textStyle: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
            series: <CircularSeries>[
              DoughnutSeries<ChartData, String>(
                dataSource: chartData,
                xValueMapper: (ChartData data, _) => data.category,
                yValueMapper: (ChartData data, _) => data.value,
                pointColorMapper: (ChartData data, _) => data.color,
                radius: '70%',
                innerRadius: '65%',
                onPointTap: (ChartPointDetails details) {
                  ///todo
                  debugPrint(
                    "details ==> ${chartData[details.pointIndex ?? 0].category}",
                  );
                },
                dataLabelSettings: const DataLabelSettings(
                  isVisible: true,
                  labelPosition: ChartDataLabelPosition.outside,
                  //formatter: _dataLabelFormatter,
                ),
                enableTooltip: true,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

String _dataLabelFormatter(
  int index,
  dynamic data,
  dynamic point,
  dynamic series,
  dynamic pointIndex,
) {
  return '${data.value}%';
}
