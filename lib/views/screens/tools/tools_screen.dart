import 'package:bo_sand/views/screens/tools/controller/tools_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/app_styles.dart';
import 'package:bo_sand/views/custom_widgets/custom_header.dart';

class ToolsScreen extends GetView<ToolsController> {
  const ToolsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(title: 'Tools', showBackButton: false,),
      backgroundColor: kScaffoldColor,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          for(int i = 0; i < controller.toolsList.length ; i++)...[
            Padding(
              padding: EdgeInsets.only(left: getWidth(20), right: getWidth(20), bottom: getHeight(10)),
              child: Container(
                decoration: BoxDecoration(
                  color: kSecondaryColor,
                  borderRadius: BorderRadius.circular(19)
                ),
                child: ListTile(
                  title: Text(controller.toolsList[i]['title'], style: AppStyles.normalTextStyle().copyWith(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.bold
                  ),),
                  trailing: const Icon(Icons.keyboard_arrow_right, color: kWhiteColor,),
                  subtitle: Text(controller.toolsList[i]['subtitle'], style: AppStyles.normalTextStyle().copyWith(
                    fontSize: 14.sp,
                  ),),
                  onTap: controller.toolsList[i]['onTap'],
                  splashColor: Colors.transparent,
                  hoverColor: Colors.transparent,
                  focusColor: Colors.transparent,
                ),
              ),
            )
          ]
         
        ],
      ),
    );
  }
}

