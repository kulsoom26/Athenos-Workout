import 'package:flutter/material.dart';
import 'package:bo_sand/utils/app_colors.dart';
import 'package:bo_sand/utils/app_styles.dart';
import 'package:responsive_sizer/responsive_sizer.dart';


class CustomTextFormField extends StatefulWidget {
  final String hint;
  final Widget? prefixIcon;
  final Color? primaryColor;
  final Widget? suffixIcon;
  final EdgeInsets? contentPadding;
  final TextInputType textInputType;
  final TextEditingController? textEditingController;
  final FormFieldValidator<String?> validator;
  final void Function() onPressSuffix;
  final void Function() onClick;
  final void Function(String) onChange;
  final bool isPassword;
  final int? maxLines;
  final bool readOnly;
  final bool isPasswordVisible;
  final Color? bgColor;

  const CustomTextFormField({
    required this.hint,
    required this.validator,
    required this.textInputType,
    this.onPressSuffix = _defaultOnPressSuffix,
    this.onClick = _defaultOnPressSuffix,
    this.onChange = _defaultOnChangeSuffix,
    this.primaryColor,
    this.maxLines,
    this.isPassword = false,
    this.textEditingController,
    this.bgColor,
    this.readOnly = false,
    this.isPasswordVisible = true,
    this.contentPadding,
    this.prefixIcon,
    this.suffixIcon,
    super.key,
  });
  static void _defaultOnPressSuffix() {}
  static void _defaultOnChangeSuffix(String text) {}
  @override
  _CustomTextFormFieldState createState() => _CustomTextFormFieldState();
}

class _CustomTextFormFieldState extends State<CustomTextFormField> {
  final FocusNode _focusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    _focusNode.addListener(() {
      setState(() {});
    });
  }

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    return TextFormField(
      focusNode: _focusNode,
      controller: widget.textEditingController??TextEditingController(),
      cursorColor: (widget.primaryColor??kSecondaryColor),
      textAlign: TextAlign.start,
      maxLines: widget.maxLines??1,
      
      readOnly: widget.readOnly,
      keyboardType: widget.textInputType,
      obscureText: widget.isPassword && widget.isPasswordVisible,
      validator: widget.validator,
      onChanged: widget.onChange,
      style: AppStyles.inputTextStyle().copyWith(
        color:  widget.bgColor != null ? kTextfieldBgColor : kSecondaryColor
      ),
      decoration: InputDecoration(
        hintText: widget.hint,
        hintStyle: AppStyles.hintTextStyle().copyWith(
         color:  widget.bgColor != null ? kTextfieldBgColor : kHintColor
        ),
        // errorStyle: AppStyles.hintTextStyle().copyWith(fontSize: 13.sp),
        filled: true,
        fillColor: widget.bgColor ?? kTextfieldBgColor,
        isCollapsed: true,
        isDense: true,
        prefixIcon: widget.prefixIcon,
        suffixIcon: widget.isPassword
            ? IconButton(
          onPressed: widget.onPressSuffix,
          padding: EdgeInsets.zero,
          constraints: const BoxConstraints(),
          visualDensity: const VisualDensity(vertical: -4,horizontal: -4),
          icon: Icon(
            widget.isPasswordVisible
                ? Icons.visibility_outlined
                : Icons.visibility_off_outlined,
            color: _focusNode.hasFocus ? kSecondaryColor : kHintColor,
            size: Adaptive.sp(18),
          ),
        )
            : widget.suffixIcon,
        constraints: const BoxConstraints(),
        contentPadding: widget.contentPadding??
            EdgeInsets.symmetric(
              vertical: Adaptive.sp(15),
              horizontal: Adaptive.sp(14),
            ),
        prefixIconColor: _focusNode.hasFocus ? kSecondaryColor : kHintColor,
        suffixIconColor: _focusNode.hasFocus ? kSecondaryColor : kHintColor,
        prefixIconConstraints: const BoxConstraints(),
        border: OutlineInputBorder(
          borderSide: const BorderSide(color: kTextfieldBgColor),
          borderRadius: BorderRadius.circular(8),
        ),
        enabledBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: kTextfieldBgColor),
          borderRadius: BorderRadius.circular(8),
        ),
        errorStyle: AppStyles.textfieldsErrorTextStyle().copyWith(fontSize: 13.sp),
        focusedBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: (kTextfieldBgColor), width: 1.5),
          borderRadius: BorderRadius.circular(8),
        ),
        errorBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: kRedColor),
          borderRadius: BorderRadius.circular(8),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: kRedColor, width: 1.5),
          borderRadius: BorderRadius.circular(8),
        ),
        
      ),
      onTap: widget.onClick,
      textAlignVertical: TextAlignVertical.center,
    );
  }
}