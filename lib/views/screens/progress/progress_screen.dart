import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/app_styles.dart';
import 'package:bo_sand/views/custom_widgets/custom_header.dart';

import 'controller/progress_controller.dart';

class ProgressScreen extends GetView<ProgressController> {
  const ProgressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: const CustomAppBar(title: 'Progress'),
        backgroundColor: kScaffoldColor,
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          // mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              height: getHeight(24),
            ),
            Center(
              child: Container(
                width: getWidth(343),
                height: getHeight(183),
                decoration: BoxDecoration(
                    color: kSecondaryColor,
                    borderRadius: BorderRadius.circular(8)),
                child: Padding(
                  padding: EdgeInsets.symmetric(
                      horizontal: getWidth(10), vertical: getHeight(7)),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Container(
                            width: getWidth(35),
                            height: getHeight(47),
                            decoration: BoxDecoration(
                                color: kButtonTextColor,
                                borderRadius: BorderRadius.circular(10)),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.only(bottom: 7),
                                  child: Container(
                                    width: getWidth(18),
                                    height: getHeight(18),
                                    decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(18),
                                        border: Border.all(
                                            color: kPrimaryColor, width: 1)),
                                    child: const Icon(
                                      Icons.add,
                                      color: kPrimaryColor,
                                      size: 10,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(
                            height: getHeight(4),
                          ),
                          Text(
                            'BICEPS',
                            style: AppStyles.normalTextStyle()
                                .copyWith(fontSize: 10, color: kPrimaryColor),
                          )
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Container(
                            width: getWidth(35),
                            height: getHeight(66),
                            decoration: BoxDecoration(
                                color: kButtonTextColor,
                                borderRadius: BorderRadius.circular(10)),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.only(bottom: 7),
                                  child: Container(
                                    width: getWidth(18),
                                    height: getHeight(18),
                                    decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(18),
                                        border: Border.all(
                                            color: kBlueColor, width: 1)),
                                    child: const Icon(
                                      Icons.add,
                                      color: kBlueColor,
                                      size: 10,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(
                            height: getHeight(4),
                          ),
                          Text(
                            'CALVES',
                            style: AppStyles.normalTextStyle()
                                .copyWith(fontSize: 10, color: kBlueColor),
                          )
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Container(
                            width: getWidth(35),
                            height: getHeight(53),
                            decoration: BoxDecoration(
                                color: kButtonTextColor,
                                borderRadius: BorderRadius.circular(10)),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.only(bottom: 7),
                                  child: Container(
                                    width: getWidth(18),
                                    height: getHeight(18),
                                    decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(18),
                                        border: Border.all(
                                            color: kRedColor, width: 1)),
                                    child: const Icon(
                                      Icons.add,
                                      color: kRedColor,
                                      size: 10,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(
                            height: getHeight(4),
                          ),
                          Text(
                            'ABS',
                            style: AppStyles.normalTextStyle()
                                .copyWith(fontSize: 10, color: kRedColor),
                          )
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Container(
                            width: getWidth(35),
                            height: getHeight(110),
                            decoration: BoxDecoration(
                                color: kButtonTextColor,
                                borderRadius: BorderRadius.circular(10)),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.only(bottom: 7),
                                  child: Container(
                                    width: getWidth(18),
                                    height: getHeight(18),
                                    decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(18),
                                        border: Border.all(
                                            color: kGreenColor, width: 1)),
                                    child: const Icon(
                                      Icons.add,
                                      color: kGreenColor,
                                      size: 10,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(
                            height: getHeight(4),
                          ),
                          Text(
                            'CHEST',
                            style: AppStyles.normalTextStyle()
                                .copyWith(fontSize: 10, color: kGreenColor),
                          )
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Container(
                            width: getWidth(35),
                            height: getHeight(66),
                            decoration: BoxDecoration(
                                color: kButtonTextColor,
                                borderRadius: BorderRadius.circular(10)),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.only(bottom: 7),
                                  child: Container(
                                    width: getWidth(18),
                                    height: getHeight(18),
                                    decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(18),
                                        border: Border.all(
                                            color: kOrangeColor, width: 1)),
                                    child: const Icon(
                                      Icons.add,
                                      color: kOrangeColor,
                                      size: 10,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(
                            height: getHeight(4),
                          ),
                          Text(
                            'ARMS',
                            style: AppStyles.normalTextStyle()
                                .copyWith(fontSize: 10, color: kOrangeColor),
                          )
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Container(
                            width: getWidth(35),
                            height: getHeight(47),
                            decoration: BoxDecoration(
                                color: kButtonTextColor,
                                borderRadius: BorderRadius.circular(10)),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.only(bottom: 7),
                                  child: Container(
                                    width: getWidth(18),
                                    height: getHeight(18),
                                    decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(18),
                                        border: Border.all(
                                            color: kPurpleColor, width: 1)),
                                    child: const Icon(
                                      Icons.add,
                                      color: kPurpleColor,
                                      size: 10,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(
                            height: getHeight(4),
                          ),
                          Text(
                            'THIGH',
                            style: AppStyles.normalTextStyle()
                                .copyWith(fontSize: 10, color: kPurpleColor),
                          )
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Container(
                            width: getWidth(35),
                            height: getHeight(133),
                            decoration: BoxDecoration(
                                color: kButtonTextColor,
                                borderRadius: BorderRadius.circular(10)),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.only(bottom: 7),
                                  child: Container(
                                    width: getWidth(18),
                                    height: getHeight(18),
                                    decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(18),
                                        border: Border.all(
                                            color: kTealColor, width: 1)),
                                    child: const Icon(
                                      Icons.add,
                                      color: kTealColor,
                                      size: 10,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(
                            height: getHeight(4),
                          ),
                          Text(
                            'WAIST',
                            style: AppStyles.normalTextStyle()
                                .copyWith(fontSize: 10, color: kTealColor),
                          )
                        ],
                      )
                    ],
                  ),
                ),
              ),
            ),
            SizedBox(
              height: getHeight(30),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: getWidth(5)),
              child: Column(
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      RotatedBox(
                        quarterTurns: 3,
                        child: Text('Volume (weight × sets × reps)',
                            style: AppStyles.normalTextStyle().copyWith(
                              color: kChartTitle,
                            )),
                      ),
                      SizedBox(
                        width: getWidth(4),
                      ),
                      SizedBox(
                        width: getWidth(343),
                        height: getHeight(349),
                        child: Container(
                          decoration: BoxDecoration(
                            color: kSecondaryColor,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          padding: const EdgeInsets.all(15),
                          child: LineChart(
                            LineChartData(
                              gridData: FlGridData(
                                show: true,
                                drawHorizontalLine: true,
                                drawVerticalLine: true,
                                horizontalInterval: 200,
                                verticalInterval: 0.5,
                                getDrawingHorizontalLine: (value) => const FlLine(
                                  color: Color(0xFFD0D0D0),
                                  strokeWidth: 0.8,
                                  dashArray: [3],
                                ),
                                getDrawingVerticalLine: (value) => const FlLine(
                                  color: Color(0xFFD0D0D0),
                                  strokeWidth: 0.8,
                                  dashArray: [3],
                                ),
                              ),
                              titlesData: FlTitlesData(
                                topTitles: const AxisTitles(
                                  sideTitles: SideTitles(showTitles: false),
                                ),
                                rightTitles: const AxisTitles(
                                  sideTitles: SideTitles(showTitles: false),
                                ),
                                leftTitles: AxisTitles(
                                  sideTitles: SideTitles(
                                    showTitles: true,
                                    interval: 200,
                                    reservedSize: 40,
                                    getTitlesWidget: (value, meta) {
                                      return Text(
                                        value.toInt().toString(),
                                        style: AppStyles.normalTextStyle()
                                            .copyWith(
                                          fontSize: 12,
                                          color: kChartTitle,
                                        ),
                                      );
                                    },
                                  ),
                                ),
                                bottomTitles: AxisTitles(
                                  sideTitles: SideTitles(
                                    showTitles: true,
                                    interval: 1,
                                    reservedSize: 20,
                                    getTitlesWidget: (value, meta) {
                                      switch (value.toInt()) {
                                        case 1:
                                          return Text(
                                            'Day 1',
                                            style: AppStyles.normalTextStyle()
                                                .copyWith(
                                              fontSize: 10,
                                              color: kChartTitle,
                                            ),
                                          );
                                        case 2:
                                          return Text(
                                            'Day 2',
                                            style: AppStyles.normalTextStyle()
                                                .copyWith(
                                              fontSize: 10,
                                              color: kChartTitle,
                                            ),
                                          );
                                        case 3:
                                          return Text(
                                            'Day 3',
                                            style: AppStyles.normalTextStyle()
                                                .copyWith(
                                              fontSize: 10,
                                              color: kChartTitle,
                                            ),
                                          );
                                        case 4:
                                          return Text(
                                            'Day 4',
                                            style: AppStyles.normalTextStyle()
                                                .copyWith(
                                              fontSize: 10,
                                              color: kChartTitle,
                                            ),
                                          );
                                        case 5:
                                          return Text(
                                            'Day 5',
                                            style: AppStyles.normalTextStyle()
                                                .copyWith(
                                              fontSize: 10,
                                              color: kChartTitle,
                                            ),
                                          );
                                        default:
                                          return const Text('');
                                      }
                                    },
                                  ),
                                ),
                              ),
                              borderData: FlBorderData(
                                show: true,
                                border: const Border(
                                  left:
                                      BorderSide(color: Colors.black, width: 2),
                                  bottom:
                                      BorderSide(color: Colors.black, width: 2),
                                ),
                              ),
                              lineBarsData: [
                                LineChartBarData(
                                  spots: [
                                    const FlSpot(1, 2000),
                                    const FlSpot(2, 2400),
                                    const FlSpot(3, 2600),
                                    const FlSpot(4, 2800),
                                    const FlSpot(5, 3000),
                                  ],
                                  isCurved: true,
                                  color: kPrimaryColor,
                                  barWidth: 2,
                                  dotData: const FlDotData(show: true),
                                ),
                                LineChartBarData(
                                  spots: [
                                    const FlSpot(1, 1800),
                                    const FlSpot(2, 2200),
                                    const FlSpot(3, 2400),
                                    const FlSpot(4, 2600),
                                    const FlSpot(5, 2800),
                                  ],
                                  isCurved: true,
                                  color: kRedColor,
                                  barWidth: 2,
                                  dotData: const FlDotData(show: true),
                                ),
                                LineChartBarData(
                                  spots: [
                                    const FlSpot(1, 1600),
                                    const FlSpot(2, 2000),
                                    const FlSpot(3, 2200),
                                    const FlSpot(4, 2400),
                                    const FlSpot(5, 2600),
                                  ],
                                  isCurved: true,
                                  color: kGreenColor,
                                  barWidth: 2,
                                  dotData: const FlDotData(show: true),
                                ),
                              ],
                              minX: 1,
                              maxX: 5,
                              minY: 1600,
                              maxY: 3200,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 5),
                  Text('Days',
                      style: AppStyles.normalTextStyle().copyWith(
                        color: kChartTitle,
                      )),
                ],
              ),
            ),

            SizedBox(height: getHeight(37)),
            Center(
              child: GestureDetector(
                onTap: (){},
                child: Container(
                  width: getWidth(117),
                  height: getHeight(30),
                  decoration: BoxDecoration(
                    color: kSecondaryColor,
                    borderRadius: BorderRadius.circular(22),
                  ),
                  child: Center(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.add, color: kPrimaryColor, size: 15,),
                        SizedBox(width: getWidth(2),),
                        Text('Add Exercise', style: AppStyles.normalTextStyle(),)
                      ],
                    ),
                  ),
                ),
              ),
            )
            // ElevatedButton(
            //   onPressed: () {},
            //   style: ElevatedButton.styleFrom(
            //     backgroundColor: kPrimaryColor,
            //     shape: RoundedRectangleBorder(
            //       borderRadius: BorderRadius.circular(10),
            //     ),
            //   ),
            //   child: Text('+ Add Exercise'),
            // ),
          ],
        ),
      ),
    );
  }
}
