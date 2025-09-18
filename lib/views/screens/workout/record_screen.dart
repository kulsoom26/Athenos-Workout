import 'package:bo_sand/views/screens/workout/controller/workout_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/app_styles.dart';
import 'package:bo_sand/views/custom_widgets/custom_header.dart';
import 'package:fl_chart/fl_chart.dart';

class RecordScreen extends GetView<WorkoutController> {
  const RecordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final String unitType = Get.arguments as String;
    print(unitType);
    return SafeArea(
      child: Scaffold(
        appBar: const CustomAppBar(title: 'Records'),
        backgroundColor: kScaffoldColor,
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: getWidth(16)),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                SizedBox(
                  height: getHeight(20),
                ),
                Text(
                  'Record',
                  style: AppStyles.normalTextStyle()
                      .copyWith(fontSize: 16.sp, fontWeight: FontWeight.w500),
                ),
                SizedBox(
                  height: getHeight(16),
                ),
                Container(
                  width: Get.width,
                  height: getHeight(37),
                  padding: EdgeInsets.symmetric(horizontal: getWidth(16)),
                  decoration: BoxDecoration(
                    color: kSecondaryColor,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        unitType == "WR"? 'Best 1 RM': "Best Time",
                        style: AppStyles.normalTextStyle()
                            .copyWith(fontSize: 14.sp),
                      ),
                      Row(
                        children: [
                          SizedBox(
                            width: getWidth(70),
                            child: TextField(
                              controller: TextEditingController(
                                  text:
                                      unitType == "WR"? "${controller.exerciseRecord.value.best1RM} Kg": "${controller.exerciseRecord.value.maxTime} Mins"),
                              cursorColor: Colors.white,
                              keyboardType: TextInputType.text,
                              style: AppStyles.normalTextStyle().copyWith(
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w500,
                              ),
                              decoration: const InputDecoration(
                                border: InputBorder.none,
                                isDense: true,
                                contentPadding: EdgeInsets.zero,
                              ),
                            ),
                          ),
                          // Image.asset(
                          //   kEditIcon,
                          //   color: kWhiteColor,
                          //   width: getWidth(13),
                          // ),
                        ],
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: getHeight(12),
                ),
                Container(
                  width: Get.width,
                  height: getHeight(37),
                  padding: EdgeInsets.symmetric(horizontal: getWidth(16)),
                  decoration: BoxDecoration(
                    color: kSecondaryColor,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        unitType == "DT"?"Max Distance":'Max Weight',
                        style: AppStyles.normalTextStyle()
                            .copyWith(fontSize: 14.sp),
                      ),
                      Text(
                       unitType == "DT"?'${controller.exerciseRecord.value.maxDistance} Km' :'${controller.exerciseRecord.value.maxWeight} Kg',
                        style: AppStyles.normalTextStyle().copyWith(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: getHeight(12),
                ),
                Container(
                  width: Get.width,
                  height: getHeight(37),
                  padding: EdgeInsets.symmetric(horizontal: getWidth(16)),
                  decoration: BoxDecoration(
                    color: kSecondaryColor,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        unitType == "WR"?'Max Volume':unitType == "DT"?"Pace": "TotalTUT",
                        style: AppStyles.normalTextStyle()
                            .copyWith(fontSize: 14.sp),
                      ),
                      Text(
                       unitType == "WR"? '${controller.exerciseRecord.value.maxVolume} Kg':unitType == "DT"?'${controller.exerciseRecord.value.maxPace}':'${controller.exerciseRecord.value.maxTUT} Kgs',
                        style: AppStyles.normalTextStyle().copyWith(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: getHeight(12),
                ),
                const Divider(
                  color: kWhiteColor,
                ),
                SizedBox(
                  height: getHeight(22),
                ),
                Text(
                  'Progress',
                  style: AppStyles.normalTextStyle()
                      .copyWith(fontSize: 16.sp, fontWeight: FontWeight.w500),
                ),
                SizedBox(
                  height: getHeight(16),
                ),
                Container(
                  width: double.infinity,
                  height: getHeight(239),
                  padding: const EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: Colors.white.withOpacity(0.3),
                      width: 2,
                    ),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Container(
                            width: getWidth(64),
                            height: getHeight(37),
                            decoration: BoxDecoration(
                              color: kSecondaryColor,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Center(
                              child: Text(
                               unitType == "WR"? '1 RM':'Time',
                                  style: AppStyles.normalTextStyle().copyWith(
                                      fontSize: 15.sp,
                                      fontWeight: FontWeight.w500)),
                            ),
                          ),
                          SizedBox(width: getWidth(7)),
                          Container(
                            width: getWidth(84),
                            height: getHeight(37),
                            decoration: BoxDecoration(
                              color: kSecondaryColor,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Center(
                              child: Text(
                                unitType == "WR"?'Volume': unitType == "DT"?'Distance':'TUT',
                                  style: AppStyles.normalTextStyle().copyWith(
                                      fontSize: 15.sp,
                                      fontWeight: FontWeight.w500)),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: getHeight(20)),
                      Expanded(
  child: LineChart(
    LineChartData(
      gridData: const FlGridData(show: false),
      titlesData: const FlTitlesData(show: false),
      borderData: FlBorderData(show: false),
      lineBarsData: [
        LineChartBarData(
          isCurved: true,
          spots: controller.exerciseRecord.value.sets
              .asMap()
              .entries
              .map((e) {
                final set = e.value;
                double yValue = 0;

                switch (unitType) {
                  case 'WR':
                    yValue = ((set.oneRM ?? 0) + (set.volume ?? 0)) / 2;
                    break;
                  case 'DT':
                    yValue = ((set.min ?? 0) + (set.distance ?? 0)) / 2;
                    break;
                  case 'WT':
                    yValue = ((set.min ?? 0) + (set.tut ?? 0)) / 2;
                    break;
                  default:
                    yValue = 0;
                }

                return FlSpot(e.key.toDouble(), yValue);
              })
              .toList(),
          color: kPrimaryColor,
          barWidth: 2,
          isStrokeCapRound: true,
          dotData: const FlDotData(show: true),
          belowBarData: BarAreaData(
            show: true,
            gradient: LinearGradient(
              colors: [
                kPrimaryColor.withOpacity(0.5),
                Colors.black.withOpacity(0.1),
              ],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
        ),
      ],
    ),
  ),
),
                    ],
                  ),
                ),
                SizedBox(
                  height: getHeight(12),
                ),
                const Divider(
                  color: kWhiteColor,
                ),
                SizedBox(
                  height: getHeight(22),
                ),
                Text(
                  'History',
                  style: AppStyles.normalTextStyle()
                      .copyWith(fontSize: 16.sp, fontWeight: FontWeight.w500),
                ),
                SizedBox(
                  height: getHeight(10),
                ),
                Align(
                  alignment: Alignment.topRight,
                  child: Text(
                    'Dated: ${DateFormat("d'th' MMM-yyyy").format(DateTime.now())}',
                    style:
                        AppStyles.normalTextStyle().copyWith(fontSize: 14.sp),
                  ),
                ),
                SizedBox(
                  height: getHeight(10),
                ),
                Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    border: Border.all(color: kWhiteColor, width: 1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        decoration: const BoxDecoration(
                          color: kPrimaryColor,
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(10),
                            topRight: Radius.circular(10),
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Center(
                                child: Text(
                                    unitType == "WR"? '1RM: 1${controller.exerciseRecord.value.best1RM}': 'Time: 1${controller.exerciseRecord.value.maxTime} ',
                                    style: AppStyles.normalTextStyle().copyWith(
                                        color: Colors.black,
                                        fontSize: 15.sp,
                                        fontWeight: FontWeight.bold)),
                              ),
                            ),
                            Expanded(
                              child: Center(
                                child: Text(
                                  unitType== "DT" ? 'Distance: ${controller.exerciseRecord.value.maxDistance}': 'Weight: ${controller.exerciseRecord.value.maxWeight}',
                                    style: AppStyles.normalTextStyle().copyWith(
                                        color: Colors.black,
                                        fontSize: 15.sp,
                                        fontWeight: FontWeight.bold)),
                              ),
                            ),
                            Expanded(
                              child: Center(
                                child: Text(
                                   unitType == "WR"? 'Volume: ${controller.exerciseRecord.value.maxVolume}':unitType == "WT"? 'TUT: ${controller.exerciseRecord.value.maxTUT}':'Pace: ${controller.exerciseRecord.value.maxPace}',
                                    style: AppStyles.normalTextStyle().copyWith(
                                        color: Colors.black,
                                        fontSize: 15.sp,
                                        fontWeight: FontWeight.bold)),
                              ),
                            ),
                          ],
                        ),
                      ),
                      ...List.generate(
                          controller.exerciseRecord.value.sets.length, (index) {
                        final set = controller.exerciseRecord.value.sets[index];
                        return Container(
                          color: index % 2 == 0
                              ? Colors.transparent
                              : kSecondaryColor,
                          padding: const EdgeInsets.symmetric(
                              vertical: 10, horizontal: 15),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Center(
                                  child: Text('${index + 1}. 1RM',
                                      style: AppStyles.normalTextStyle()
                                          .copyWith(fontSize: 14.sp)),
                                ),
                              ),
                              Expanded(
                                child: Center(
                                  child: Text('${set.weight} kg',
                                      style: AppStyles.normalTextStyle()
                                          .copyWith(fontSize: 14.sp)),
                                ),
                              ),
                              Expanded(
                                child: Center(
                                  child: Text('${set.volume} vol',
                                      style: AppStyles.normalTextStyle()
                                          .copyWith(fontSize: 14.sp)),
                                ),
                              ),
                            ],
                          ),
                        );
                      }),
                    ],
                  ),
                ),
                SizedBox(
                  height: getHeight(20),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
