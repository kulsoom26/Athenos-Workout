import 'dart:developer';

import 'package:bo_sand/utils/app_images.dart';
import 'package:bo_sand/views/custom_widgets/custom_snackbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/app_strings.dart';
import '../../../utils/app_styles.dart';
import 'package:bo_sand/views/custom_widgets/custom_header.dart';
import 'package:intl/intl.dart';
import '../../custom_widgets/custom_button.dart';
import 'controller/workout_controller.dart';

class WorkoutScreen extends GetView<WorkoutController> {
  const WorkoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final int index = Get.arguments as int;

    controller.setIncompleteExercisesAtIndex(index);

    String formattedDate = DateFormat("MMMM d, y").format(DateTime.now());
    return Scaffold(
      appBar: CustomAppBar(
        title: 'Workout',
        actions: [
          Padding(
            padding: EdgeInsets.only(right: getWidth(20)),
            child: Row(
              children: [
                const Icon(
                  Icons.timer_outlined,
                  color: kWhiteColor,
                ),
                SizedBox(width: getWidth(5)),
                Obx(() => Text(
                      controller.timerText,
                      style: AppStyles.normalTextStyle()
                          .copyWith(fontWeight: FontWeight.w500, fontSize: 16),
                    )),
              ],
            ),
          )
        ],
      ),
      backgroundColor: kScaffoldColor,
      body: Obx(
        () => controller.isLoading.value
            ? const Center(
                child: CircularProgressIndicator(),
              )
            : Padding(
                padding: EdgeInsets.symmetric(horizontal: getWidth(20)),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    // mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SizedBox(
                        height: getHeight(18),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Day ${controller.day}",
                            style: AppStyles.normalTextStyle().copyWith(
                                fontSize: 16, fontWeight: FontWeight.w500),
                          ),
                          SizedBox(
                            width: getWidth(67),
                          ),
                          Text(
                            formattedDate,
                            style: AppStyles.normalTextStyle().copyWith(
                                fontSize: 16, fontWeight: FontWeight.w500),
                          ),
                        ],
                      ),
                      SizedBox(
                        height: getHeight(32),
                      ),
                      for (int j = 0;
                          j < controller.incompleteExercises.length;
                          j++) ...[
                        Obx(
                          () => controller.collapseTab[j].value
                              ? Container(
                                  width: getWidth(353),
                                  decoration: BoxDecoration(
                                      color: kSecondaryColor,
                                      borderRadius: BorderRadius.circular(8)),
                                  child: Padding(
                                    padding: EdgeInsets.symmetric(
                                        horizontal: getWidth(12),
                                        vertical: getHeight(13)),
                                    child: Row(
                                      children: [
                                        GestureDetector(
                                          onTap: () {
                                            controller.collapseTab[j].value =
                                                !controller
                                                    .collapseTab[j].value;
                                          },
                                          child: const Icon(
                                            Icons.keyboard_arrow_up,
                                            color: kWhiteColor,
                                          ),
                                        ),
                                        Text(
                                          controller.incompleteExercises[j]
                                              .exercise.name,
                                          style: AppStyles.normalTextStyle()
                                              .copyWith(
                                            fontSize: 16,
                                            fontWeight: FontWeight.w500,
                                          ),
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                        const Spacer(),
                                        PopupMenuButton<String>(
                                          menuPadding: const EdgeInsets.all(0),
                                          padding: const EdgeInsets.all(0),
                                          onSelected: (value) async {
                                            switch (value) {
                                              case 'info':
                                                await controller
                                                    .fetchExerciseInfo(controller
                                                        .incompleteExercises[j]
                                                        .exercise
                                                        .id);
                                                Get.toNamed(
                                                  kExerciseDetailsScreenRoute,
                                                );

                                                break;
                                              case 'swap':
                                                if (controller.currentUser.value
                                                    .paidUser) {
                                                  controller
                                                          .swapDayIndex.value =
                                                      controller.day - 1;
                                                  controller.swapExerciseIndex
                                                      .value = controller
                                                          .incompleteExercisesWithIndex[
                                                      j]['index'];
                                                  Get.toNamed(
                                                      kSwapExerciseScreenRoute,
                                                      arguments: {
                                                        "dayIndex":
                                                            controller.day - 1,
                                                        "exerciseIndex": controller
                                                                .incompleteExercisesWithIndex[
                                                            j]['index'],
                                                        "isCustom": false
                                                      });
                                                  break;
                                                } else {
                                                  Get.toNamed(
                                                      kSubscriptionScreenRoute);
                                                  break;
                                                }

                                              case 'records':
                                                if (controller.currentUser.value
                                                    .paidUser) {
                                                  await controller
                                                      .fetchExerciseRecord(
                                                          controller
                                                              .incompleteExercises[
                                                                  j]
                                                              .exercise
                                                              .id);
                                                  print(controller
                                                      .incompleteExercises[j]
                                                      .exercise
                                                      .unitsType);
                                                  Get.toNamed(
                                                      kRecordsScreenRoute,
                                                      arguments: controller
                                                          .incompleteExercises[
                                                              j]
                                                          .exercise
                                                          .unitsType);
                                                  break;
                                                } else {
                                                  Get.toNamed(
                                                      kSubscriptionScreenRoute);
                                                  break;
                                                }

                                              case 'remove_set':
                                                controller.handleRemoveSet(
                                                    controller.day - 1,
                                                    controller
                                                            .incompleteExercisesWithIndex[
                                                        j]['index']);
                                                break;
                                              case 'remove':
                                                if (controller.currentUser.value
                                                    .paidUser) {
                                                  controller.handleRemoveExercise(
                                                      controller.day - 1,
                                                      controller
                                                              .incompleteExercisesWithIndex[
                                                          j]['index']);
                                                  break;
                                                } else {
                                                  Get.toNamed(
                                                      kSubscriptionScreenRoute);
                                                  break;
                                                }
                                            }
                                          },
                                          icon: const Icon(
                                            Icons.menu,
                                            color: kWhiteColor,
                                          ),
                                          color: kScaffoldColor,
                                          itemBuilder: (context) => [
                                            PopupMenuItem(
                                              value: 'info',
                                              child: Text('Info',
                                                  style: AppStyles
                                                      .normalTextStyle()),
                                            ),
                                            PopupMenuItem(
                                              value: 'swap',
                                              child: Text('Swap',
                                                  style: AppStyles
                                                      .normalTextStyle()),
                                            ),
                                            PopupMenuItem(
                                              value: 'records',
                                              child: Text('Records',
                                                  style: AppStyles
                                                      .normalTextStyle()),
                                            ),
                                            PopupMenuItem(
                                              value: 'remove_set',
                                              child: Text('Remove Set',
                                                  style: AppStyles
                                                      .normalTextStyle()),
                                            ),
                                            PopupMenuItem(
                                              value: 'remove',
                                              child: Text('Remove',
                                                  style: AppStyles
                                                      .normalTextStyle()),
                                            ),
                                          ],
                                        )
                                      ],
                                    ),
                                  ))
                              : Container(
                                  width: getWidth(353),
                                  decoration: BoxDecoration(
                                      color: kSecondaryColor,
                                      borderRadius: BorderRadius.circular(8)),
                                  child: Padding(
                                    padding: EdgeInsets.symmetric(
                                        horizontal: getWidth(12),
                                        vertical: getHeight(13)),
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          children: [
                                            GestureDetector(
                                              onTap: () {
                                                controller
                                                        .collapseTab[j].value =
                                                    !controller
                                                        .collapseTab[j].value;
                                              },
                                              child: const Icon(
                                                Icons.keyboard_arrow_down,
                                                color: kWhiteColor,
                                              ),
                                            ),
                                            Text(
                                              controller.incompleteExercises[j]
                                                  .exercise.name,
                                              style: AppStyles.normalTextStyle()
                                                  .copyWith(
                                                fontSize: 16,
                                                fontWeight: FontWeight.w500,
                                              ),
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                            const Spacer(),
                                            PopupMenuButton<String>(
                                              menuPadding:
                                                  const EdgeInsets.all(0),
                                              padding: const EdgeInsets.all(0),
                                              onSelected: (value) async {
                                                switch (value) {
                                                  case 'info':
                                                    await controller
                                                        .fetchExerciseInfo(
                                                            controller
                                                                .incompleteExercises[
                                                                    j]
                                                                .exercise
                                                                .id);
                                                    Get.toNamed(
                                                      kExerciseDetailsScreenRoute,
                                                    );

                                                    break;

                                                  case 'swap':
                                                    if (controller.currentUser
                                                        .value.paidUser) {
                                                      controller.swapDayIndex
                                                              .value =
                                                          controller.day - 1;
                                                      controller
                                                          .swapExerciseIndex
                                                          .value = controller
                                                              .incompleteExercisesWithIndex[
                                                          j]['index'];
                                                      Get.toNamed(
                                                          kSwapExerciseScreenRoute,
                                                          arguments: {
                                                            "dayIndex":
                                                                controller.day -
                                                                    1,
                                                            "exerciseIndex":
                                                                controller
                                                                        .incompleteExercisesWithIndex[
                                                                    j]['index'],
                                                            "isCustom": false
                                                          });
                                                      break;
                                                    } else {
                                                      Get.toNamed(
                                                          kSubscriptionScreenRoute);
                                                      break;
                                                    }

                                                  case 'records':
                                                    if (controller.currentUser
                                                        .value.paidUser) {
                                                      await controller
                                                          .fetchExerciseRecord(
                                                              controller
                                                                  .incompleteExercises[
                                                                      j]
                                                                  .exercise
                                                                  .id);
                                                      print(controller
                                                          .incompleteExercises[
                                                              j]
                                                          .exercise
                                                          .unitsType);
                                                      Get.toNamed(
                                                          kRecordsScreenRoute,
                                                          arguments: controller
                                                              .incompleteExercises[
                                                                  j]
                                                              .exercise
                                                              .unitsType);
                                                      break;
                                                    } else {
                                                      Get.toNamed(
                                                          kSubscriptionScreenRoute);
                                                      break;
                                                    }

                                                  case 'remove_set':
                                                    controller.handleRemoveSet(
                                                        controller.day - 1,
                                                        controller
                                                                .incompleteExercisesWithIndex[
                                                            j]['index']);
                                                    break;
                                                  case 'remove':
                                                    if (controller.currentUser
                                                        .value.paidUser) {
                                                      controller
                                                          .handleRemoveExercise(
                                                              controller.day -
                                                                  1,
                                                              controller
                                                                      .incompleteExercisesWithIndex[
                                                                  j]['index']);
                                                      break;
                                                    } else {
                                                      Get.toNamed(
                                                          kSubscriptionScreenRoute);
                                                      break;
                                                    }
                                                }
                                              },
                                              icon: const Icon(
                                                Icons.menu,
                                                color: kWhiteColor,
                                              ),
                                              color: kScaffoldColor,
                                              itemBuilder: (context) => [
                                                PopupMenuItem(
                                                  value: 'info',
                                                  child: Text('Info',
                                                      style: AppStyles
                                                          .normalTextStyle()),
                                                ),
                                                PopupMenuItem(
                                                  value: 'swap',
                                                  child: Text('Swap',
                                                      style: AppStyles
                                                          .normalTextStyle()),
                                                ),
                                                PopupMenuItem(
                                                  value: 'records',
                                                  child: Text('Records',
                                                      style: AppStyles
                                                          .normalTextStyle()),
                                                ),
                                                PopupMenuItem(
                                                  value: 'remove_set',
                                                  child: Text('Remove Set',
                                                      style: AppStyles
                                                          .normalTextStyle()),
                                                ),
                                                PopupMenuItem(
                                                  value: 'remove',
                                                  child: Text('Remove',
                                                      style: AppStyles
                                                          .normalTextStyle()),
                                                ),
                                              ],
                                            )
                                          ],
                                        ),
                                        SizedBox(
                                          height: getHeight(17),
                                        ),
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            InkWell(
                                              onTap: () {
                                                controller.selectedTabs[j]
                                                    .value = 'CALVES';
                                                print(
                                                    "Changed: ${controller.selectedTabs[j].value}");
                                              },
                                              child: Obx(() => Container(
                                                    width: getWidth(88),
                                                    height: getHeight(30),
                                                    decoration: BoxDecoration(
                                                        color: controller
                                                                    .selectedTabs[
                                                                        j]
                                                                    .value ==
                                                                'CALVES'
                                                            ? kBlueColor
                                                                .withOpacity(
                                                                    0.5)
                                                            : kButtonTextColor,
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(8)),
                                                    child: Center(
                                                      child: Text(
                                                        controller
                                                            .incompleteExercises[
                                                                j]
                                                            .exercise
                                                            .category,
                                                        style: AppStyles
                                                                .normalTextStyle()
                                                            .copyWith(
                                                                fontSize: 13),
                                                      ),
                                                    ),
                                                  )),
                                            ),
                                            InkWell(
                                              onTap: () {
                                                controller.selectedTabs[j]
                                                    .value = 'Video';
                                                print(
                                                    "Changed: ${controller.selectedTabs[j].value}");
                                              },
                                              child: Obx(() => Container(
                                                    width: getWidth(88),
                                                    height: getHeight(30),
                                                    decoration: BoxDecoration(
                                                        color: controller
                                                                    .selectedTabs[
                                                                        j]
                                                                    .value ==
                                                                'Video'
                                                            ? kBlueColor
                                                                .withOpacity(
                                                                    0.5)
                                                            : kButtonTextColor,
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(8)),
                                                    child: Center(
                                                      child: Text(
                                                        'Video',
                                                        style: AppStyles
                                                                .normalTextStyle()
                                                            .copyWith(
                                                                fontSize: 13),
                                                      ),
                                                    ),
                                                  )),
                                            ),
                                            InkWell(
                                              onTap: () {
                                                controller.selectedTabs[j]
                                                    .value = 'Previous';
                                                print(
                                                    "Changed: ${controller.selectedTabs[j].value}");
                                              },
                                              child: Obx(() => Container(
                                                    width: getWidth(88),
                                                    height: getHeight(30),
                                                    decoration: BoxDecoration(
                                                        color: controller
                                                                    .selectedTabs[
                                                                        j]
                                                                    .value ==
                                                                'Previous'
                                                            ? kBlueColor
                                                                .withOpacity(
                                                                    0.5)
                                                            : kButtonTextColor,
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(8)),
                                                    child: Center(
                                                      child: Text(
                                                        'Previous',
                                                        style: AppStyles
                                                                .normalTextStyle()
                                                            .copyWith(
                                                                fontSize: 13),
                                                      ),
                                                    ),
                                                  )),
                                            ),
                                          ],
                                        ),
                                        SizedBox(
                                          height: getHeight(35),
                                        ),
                                        Obx(() {
                                          if (controller
                                                  .selectedTabs[j].value ==
                                              'CALVES') {
                                            return Center(
                                              child: Column(
                                                children: [
                                                  ...buildSetFields(
                                                      j, controller),
                                                  SizedBox(
                                                    height: getHeight(6),
                                                  ),
                                                  Row(
                                                    children: [
                                                      GestureDetector(
                                                        onTap: () {
                                                          controller
                                                                  .showNotesList[j]
                                                                  .value =
                                                              !controller
                                                                  .showNotesList[
                                                                      j]
                                                                  .value;
                                                        },
                                                        child: Container(
                                                          padding:
                                                              const EdgeInsets
                                                                  .all(10),
                                                          child: Row(
                                                            children: [
                                                              Image.asset(
                                                                kEditIcon,
                                                                width: getWidth(
                                                                    12),
                                                              ),
                                                              SizedBox(
                                                                width:
                                                                    getWidth(8),
                                                              ),
                                                              Text(
                                                                'Notes',
                                                                style: AppStyles
                                                                        .normalTextStyle()
                                                                    .copyWith(),
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                      ),
                                                      const Spacer(),
                                                      GestureDetector(
                                                        onTap: () {
                                                          controller.handleAddSet(
                                                              controller.day -
                                                                  1,
                                                              controller
                                                                      .incompleteExercisesWithIndex[
                                                                  j]['index']);
                                                        },
                                                        child: Container(
                                                          width: getWidth(117),
                                                          height: getHeight(30),
                                                          decoration:
                                                              BoxDecoration(
                                                            color:
                                                                kButtonTextColor,
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        22),
                                                          ),
                                                          child: Center(
                                                            child: Row(
                                                              mainAxisAlignment:
                                                                  MainAxisAlignment
                                                                      .center,
                                                              children: [
                                                                const Icon(
                                                                  Icons.add,
                                                                  color:
                                                                      kPrimaryColor,
                                                                  size: 15,
                                                                ),
                                                                SizedBox(
                                                                  width:
                                                                      getWidth(
                                                                          2),
                                                                ),
                                                                Text(
                                                                  'Add Sets',
                                                                  style: AppStyles
                                                                      .normalTextStyle(),
                                                                )
                                                              ],
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                  SizedBox(
                                                    height: getHeight(6),
                                                  ),
                                                  Obx(() =>
                                                      controller
                                                              .showNotesList[j]
                                                              .value
                                                          ? Padding(
                                                              padding: EdgeInsets
                                                                  .symmetric(
                                                                      horizontal:
                                                                          getWidth(
                                                                              10)),
                                                              child: TextField(
                                                                controller:
                                                                    controller
                                                                        .notesControllers[j],
                                                                style: AppStyles
                                                                        .normalTextStyle()
                                                                    .copyWith(
                                                                        fontSize:
                                                                            14.sp),
                                                                decoration:
                                                                    InputDecoration(
                                                                  fillColor:
                                                                      kScaffoldColor,
                                                                  filled: true,
                                                                  border:
                                                                      OutlineInputBorder(
                                                                    borderRadius:
                                                                        BorderRadius.circular(
                                                                            12),
                                                                    borderSide:
                                                                        BorderSide
                                                                            .none,
                                                                  ),
                                                                  hintText:
                                                                      'Enter your notes here...',
                                                                  hintStyle: AppStyles
                                                                          .normalTextStyle()
                                                                      .copyWith(
                                                                          fontSize: 14
                                                                              .sp,
                                                                          color:
                                                                              Colors.grey),
                                                                  suffixIcon:
                                                                      Container(
                                                                    width:
                                                                        getWidth(
                                                                            20),
                                                                    padding:
                                                                        const EdgeInsets
                                                                            .all(
                                                                            16),
                                                                    child: Image
                                                                        .asset(
                                                                      kEditIcon,
                                                                      width:
                                                                          getWidth(
                                                                              12),
                                                                      height:
                                                                          getWidth(
                                                                              12),
                                                                    ),
                                                                  ),
                                                                ),
                                                                onSubmitted:
                                                                    (value) {
                                                                  if (controller
                                                                          .notesControllers[
                                                                              j]
                                                                          .text ==
                                                                      '') {
                                                                    showCustomSnackbar(
                                                                        "Error",
                                                                        "Please enter the note for your exercise");
                                                                  } else {
                                                                    print(controller
                                                                        .incompleteExercises[
                                                                            j]
                                                                        .exercise
                                                                        .id);
                                                                    controller.handleAddExerciseNote(
                                                                        controller
                                                                            .incompleteExercises[
                                                                                j]
                                                                            .exercise
                                                                            .id,
                                                                        controller
                                                                            .notesControllers[j]
                                                                            .text);
                                                                  }
                                                                },
                                                              ),
                                                            )
                                                          : const SizedBox
                                                              .shrink()),
                                                ],
                                              ),
                                            );
                                          }
                                          if (controller
                                                  .selectedTabs[j].value ==
                                              'Video') {
                                            return Center(
                                              child: Image.asset(
                                                controller.incompleteExercises[j]
                                                            .exercise.gvideo !=
                                                        null
                                                    ? 'assets/exercise_images/${controller.incompleteExercises[j].exercise.gvideo}'
                                                    : kMale1,
                                                width: getWidth(210),
                                              ),
                                            );
                                          }
                                          return Container();
                                        })
                                      ],
                                    ),
                                  ),
                                ),
                        ),
                        SizedBox(
                          height: getHeight(10),
                        ),
                      ],
                      SizedBox(
                        height: getHeight(10),
                      ),
                      GestureDetector(
                        onTap: () async {
                          await controller.handleCompleteDay(
                              controller.day - 1, context);
                          await controller.fetchWorkoutSummary(context);
                          // summary();
                        },
                        child: GradientButton(
                          image: "",
                          backgroundColor: kPrimaryColor,
                          borderColor: kPrimaryColor,
                          width: double.infinity,
                          showIcon: false,
                          useSpace: false,
                          height: Adaptive.sp(29),
                          margin:
                              EdgeInsets.symmetric(horizontal: Adaptive.sp(12)),
                          useWithExpanded: false,
                          fontStyle: AppStyles.buttonTextStyle(),
                          text: "Finish Workout",
                          borderRadius: 19,
                        ),
                      ),
                      SizedBox(
                        height: getHeight(30),
                      ),
                    ],
                  ),
                ),
              ),
      ),
    );
  }
}

List<Widget> buildSetFields(int j, WorkoutController controller) {
  final unitType = controller.incompleteExercises[j].exercise.unitsType;
  final sets = controller.incompleteExercises[j].sets;

  return List.generate(sets.length, (i) {
    final weightKey = '$j-$i-weight';
    final repsKey = '$j-$i-reps';

    return Column(
      children: [
        Container(
          width: getWidth(319),
          height: getHeight(44),
          decoration: BoxDecoration(
            color: kScaffoldColor,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Padding(
            padding: EdgeInsets.only(left: getWidth(10)),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                /// Weight Field
                SizedBox(
                  width: getWidth(100),
                  child: TextField(
                    controller: controller.textControllers[weightKey],
                    keyboardType: TextInputType.number,
                    inputFormatters: [
                      FixedSuffixInputFormatter(
                        suffix: getSuffix(unitType!, 'weight'),
                      ),
                    ],
                    style: AppStyles.normalTextStyle().copyWith(
                      fontSize: 16.sp,
                      color: kWhiteColor,
                    ),
                    decoration: const InputDecoration(
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.zero,
                      isDense: true,
                    ),
                  ),
                ),

                /// Divider
                SizedBox(
                  height: getHeight(35),
                  child: VerticalDivider(
                    color: kPrimaryColor,
                    thickness: 1,
                    width: getWidth(10),
                  ),
                ),

                /// Reps Field
                SizedBox(
                  width: getWidth(80),
                  child: TextField(
                    controller: controller.textControllers[repsKey],
                    keyboardType: TextInputType.number,
                    inputFormatters: [
                      FixedSuffixInputFormatter(
                        suffix: sets[i].min == null ? " Reps" : " Mins",
                      ),
                    ],
                    style: AppStyles.normalTextStyle().copyWith(
                      fontSize: 16.sp,
                      color: kWhiteColor,
                    ),
                    decoration: const InputDecoration(
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.zero,
                      isDense: true,
                    ),
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    if (i < sets.length) {
                      controller.handleSetCompletion(
                        dayIndex: controller.day,
                        unitType: unitType,
                        exerciseIndex:
                            controller.incompleteExercisesWithIndex[j]['index'],
                        setIndex: i,
                        additionalIndex: j,
                        allSets: controller
                            .incompleteExercisesWithIndex[j]['exercise'].sets,
                        textControllers: controller.textControllers,
                        incompleteExercises: controller.incompleteExercises,
                      );
                    } else {
                      log('🚨 Set index out of bounds: $i');
                      showCustomSnackbar(
                          'Error', 'Invalid set selected. Please try again.');
                    }
                  },
                  child: Container(
                    width: getWidth(66),
                    decoration: BoxDecoration(
                      color: sets[i].recordBreaking
                          ? kGreenColor2
                          : sets[i].completed
                              ? kPrimaryColor
                              : kNotDOneColor,
                      borderRadius: const BorderRadius.only(
                        topRight: Radius.circular(8),
                        bottomRight: Radius.circular(8),
                      ),
                    ),
                    child: Center(
                      child: sets[i].recordBreaking
                          ? Image.asset(
                              kBadgeIcon,
                              width: getWidth(23),
                            )
                          : Text(
                              'DONE',
                              style: AppStyles.normalTextStyle().copyWith(
                                color: kButtonTextColor,
                                fontSize: 14,
                              ),
                            ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        SizedBox(height: getHeight(4)),
      ],
    );
  });
}

class FixedSuffixInputFormatter extends TextInputFormatter {
  final String suffix;

  FixedSuffixInputFormatter({required this.suffix});

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    String newText = newValue.text;

    if (newText.endsWith(suffix)) {
      newText = newText.substring(0, newText.length - suffix.length);
    }

    newText = newText.replaceAll(suffix, '');
    newText = newText.replaceAll(RegExp(r'[^\d\.]'), '');

    if (newText.isEmpty) {
      return TextEditingValue(
        text: suffix,
        selection: const TextSelection.collapsed(offset: 0),
      );
    }

    final composedText = '$newText$suffix';

    final cursorPosition = newText.length;

    return TextEditingValue(
      text: composedText,
      selection: TextSelection.collapsed(offset: cursorPosition),
    );
  }
}

String getSuffix(String unitType, String fieldType) {
  switch (unitType) {
    case 'WR':
      return fieldType == 'weight' ? ' kg' : ' Reps';
    case 'WT':
      return fieldType == 'weight' ? ' kg' : ' Mins';
    case 'DT':
      return fieldType == 'weight' ? ' km' : ' Mins';
    default:
      return '';
  }
}
