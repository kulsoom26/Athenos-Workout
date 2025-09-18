import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/app_styles.dart';
import 'package:bo_sand/views/custom_widgets/custom_header.dart';

import 'controller/history_controller.dart';

class HistoryScreen extends GetView<HistoryController> {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: const CustomAppBar(title: 'History'),
        backgroundColor: kScaffoldColor,
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: getWidth(20)),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: getHeight(21)),
                Text(
                  'Total Lifted',
                  style: AppStyles.titleTextStyle().copyWith(fontSize: 18),
                ),
                Text(
                  '100 KG',
                  style: AppStyles.headingTextStyle().copyWith(
                    fontSize: 28,
                    fontWeight: FontWeight.w600,
                    color: kPrimaryColor,
                  ),
                ),
                SizedBox(height: getHeight(10)),
                Text(
                  'Average Lifted',
                  style: AppStyles.titleTextStyle().copyWith(fontSize: 18),
                ),
                Text(
                  '10 KG',
                  style: AppStyles.headingTextStyle().copyWith(
                      fontSize: 28,
                      fontWeight: FontWeight.w600,
                      color: kWhiteColor),
                ),
                SizedBox(height: getHeight(15)),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Container(
                      width: getWidth(74),
                      height: getHeight(36),
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(
                              color: kPrimaryColor, width: getWidth(1.5))),
                      child: Center(
                        child: Obx(
                          ()=> DropdownButton<int>(
                            value: controller.selectedYear.value,
                            dropdownColor: kSecondaryColor,
                            style: AppStyles.normalTextStyle()
                                .copyWith(color: kPrimaryColor, fontSize: 14),
                            underline: const SizedBox(),
                            icon: const Icon(
                              Icons.arrow_drop_down,
                              color: kPrimaryColor,
                            ),
                            items: [2024, 2023, 2022, 2021, 2020]
                                .map(
                                  (year) => DropdownMenuItem<int>(
                                    value: year,
                                    child: Text(
                                      '$year',
                                      style: AppStyles.normalTextStyle().copyWith(
                                          color: kPrimaryColor, fontSize: 14),
                                    ),
                                  ),
                                )
                                .toList(),
                            onChanged: (value) {
                              if (value != null) {
                                controller.selectedYear.value = value;
                              }
                            },
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: getHeight(20)),
               SizedBox(
                  height: getHeight(400),
                  width: Get.width,
                  child: BarChart(
                    BarChartData(
                      groupsSpace: 38, 
                      borderData: FlBorderData(show: false),
                      gridData: const FlGridData(show: false),
                      titlesData: FlTitlesData(
                        leftTitles: AxisTitles(
                          sideTitles: SideTitles(
                            showTitles: true,
                            reservedSize: 50,
                            interval: 3, 
                            getTitlesWidget: (value, meta) {
                              if (value % 3 == 0 && value <= 20) {
                                return Padding(
                                  padding: const EdgeInsets.only(right: 8.0),
                                  child: Text(
                                    '${value.toInt()} kg',
                                    style: AppStyles.normalTextStyle().copyWith(
                                      fontSize: 12,
                                      color: kChartTitle,
                                    ),
                                  ),
                                );
                              }
                              return const SizedBox.shrink();
                            },
                          ),
                        ),
                        bottomTitles: AxisTitles(
                          sideTitles: SideTitles(
                            showTitles: true,
                            getTitlesWidget: (value, meta) {
                              const months = ['JAN', 'FEB', 'MAR', 'APR', 'MAY', 'JUN'];
                              if (value >= 0 && value < months.length) {
                                return Padding(
                                  padding: const EdgeInsets.only(top: 8.0),
                                  child: Text(
                                    months[value.toInt()],
                                    style: AppStyles.normalTextStyle().copyWith(
                                      fontSize: 12,
                                      color: kChartTitle,
                                    ),
                                  ),
                                );
                              }
                              return const SizedBox.shrink();
                            },
                          ),
                        ),
                      ),
                      barGroups: [
                        BarChartGroupData(x: 0, barRods: [
                          BarChartRodData(
                            toY: 20,
                            gradient: const LinearGradient(
                              colors: [Color(0xFFF8FF90), Color(0xFFEEFF00)],
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                            ),
                            width: 20, 
                            borderRadius: BorderRadius.circular(4),
                          ),
                        ]),
                        BarChartGroupData(x: 1, barRods: [
                          BarChartRodData(
                            toY: 16,
                            gradient: const LinearGradient(
                              colors: [Color(0xFFF8FF90), Color(0xFFEEFF00)],
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                            ),
                            width: 20,
                            borderRadius: BorderRadius.circular(4),
                          ),
                        ]),
                        BarChartGroupData(x: 2, barRods: [
                          BarChartRodData(
                            toY: 14,
                            gradient: const LinearGradient(
                              colors: [Color(0xFFF8FF90), Color(0xFFEEFF00)],
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                            ),
                            width: 20,
                            borderRadius: BorderRadius.circular(4),
                          ),
                        ]),
                        BarChartGroupData(x: 3, barRods: [
                          BarChartRodData(
                            toY: 18,
                            gradient: const LinearGradient(
                              colors: [Color(0xFFF8FF90), Color(0xFFEEFF00)],
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                            ),
                            width: 20,
                            borderRadius: BorderRadius.circular(4),
                          ),
                        ]),
                        BarChartGroupData(x: 4, barRods: [
                          BarChartRodData(
                            toY: 8,
                            gradient: const LinearGradient(
                              colors: [Color(0xFFF8FF90), Color(0xFFEEFF00)],
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                            ),
                            width: 20,
                            borderRadius: BorderRadius.circular(4),
                          ),
                        ]),
                        BarChartGroupData(x: 5, barRods: [
                          BarChartRodData(
                            toY: 6,
                            gradient: const LinearGradient(
                              colors: [Color(0xFFF8FF90), Color(0xFFEEFF00)],
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                            ),
                            width: 20,
                            borderRadius: BorderRadius.circular(4),
                          ),
                        ]),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
