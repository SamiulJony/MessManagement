import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mess_management/commonWidget/color.dart';

class TextFromFieldReusable extends StatelessWidget {
  TextFromFieldReusable({
    super.key,
    this.controller,
    this.onSaveFunction,
    this.hintText,
    this.icon,
    this.keybordType,
    this.onTab,
    this.lebelText,
    this.onChangeFunction,
    this.prefixIcon,
    this.prefixIconColor,
    this.suffixIcon,
    this.validator,
    this.maxLine,
    this.maxLength,
    this.inputFormatters,
    this.readOnly,
    this.paddingWidth,
  });

  final TextEditingController? controller;
  final dynamic onChangeFunction;
  final Function(String?)? onSaveFunction;
  final dynamic icon;
  final dynamic suffixIcon;
  final dynamic prefixIcon;
  final dynamic validator;
  final String? hintText;
  final String? lebelText;
  final dynamic onTab;
  final dynamic keybordType;
  final Color? prefixIconColor;
  final int? maxLine;
  final int? maxLength;
  final List<TextInputFormatter>? inputFormatters;
  final colorsClass = ColorCommonWidget();
  final double? paddingWidth;
  final bool? readOnly;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: paddingWidth ?? 0.h, vertical: 5.h),
      child: TextFormField(
        controller: controller,
        validator: validator,
        onChanged: onChangeFunction,
        onSaved: onSaveFunction,
        keyboardType: keybordType,
        inputFormatters: inputFormatters,
        maxLength: maxLength,
        onTap: onTab,
        style: GoogleFonts.workSans(
          fontSize: 14,
          fontWeight: FontWeight.w400,
          color: Theme.of(context).textTheme.bodyLarge?.color,
        ),
        readOnly: readOnly ?? false,
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: GoogleFonts.workSans(fontSize: 15, fontWeight: FontWeight.w400),
          contentPadding: EdgeInsets.symmetric(vertical: 15.h, horizontal: 10.w),
          suffixIcon: suffixIcon,
          filled: true,
          fillColor: colorsClass.colorsTransparent,
          prefixIcon: prefixIcon,
          prefixIconColor: prefixIconColor,
          labelStyle: TextStyle(
            fontSize: 14,
            color: Theme.of(context).textTheme.bodyLarge?.color,
          ),
          labelText: lebelText,
          floatingLabelBehavior: FloatingLabelBehavior.always,
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide(width: 1.5, color: colorsClass.colorRedN),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide(width: 1.5, color: colorsClass.colorRedN),
          ),
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(
              color: Theme.of(context).hintColor.withOpacity(0.20),
              width: 1,
            ),
            borderRadius: BorderRadius.circular(8),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide(width: 2, color: colorsClass.colorPrimary),
          ),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
        ),
        maxLines: maxLine ?? 1,
      ),
    );
  }
}

class TextFromFieldReusablePassword extends StatefulWidget {
  const TextFromFieldReusablePassword({
    super.key,
    this.controller,
    this.hintText,
    this.onTab,
    this.lebelText,
    this.onChangeFunction,
    this.onSaveFunction,
    this.prefixIcon,
    this.prefixIconColor,
    this.validator,
    this.keybordType,
    this.fildColor,
    this.paddingWidth,
  });
  final TextEditingController? controller;
  final Function(String)? onChangeFunction;
  final Function(String?)? onSaveFunction;
  final dynamic prefixIcon;
  final dynamic validator;
  final String? hintText;
  final double? paddingWidth;
  final String? lebelText;
  final dynamic onTab;
  final Color? fildColor;
  final dynamic keybordType;
  final Color? prefixIconColor;

  @override
  State<TextFromFieldReusablePassword> createState() => _ReusableTextFieldState();
}

class _ReusableTextFieldState extends State<TextFromFieldReusablePassword> {
  bool _obscureText = true;
  final colorsClass = ColorCommonWidget();
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: widget.paddingWidth ?? 0.h, vertical: 5.h),
      child: TextFormField(
        controller: widget.controller,
        obscureText: _obscureText,
        onChanged: widget.onChangeFunction,
        onSaved: widget.onSaveFunction,
        validator: widget.validator,
        keyboardType: widget.keybordType,
        style: GoogleFonts.workSans(
          fontSize: 14,
          color: Theme.of(context).textTheme.bodyLarge?.color,
        ),
        decoration: InputDecoration(
          filled: true,
          contentPadding: EdgeInsets.symmetric(vertical: 15.h, horizontal: 10.w),
          fillColor: widget.fildColor ?? colorsClass.colorsTransparent,
          floatingLabelBehavior: FloatingLabelBehavior.always,
          hintText: widget.hintText,
          hintStyle: GoogleFonts.workSans(fontSize: 15, fontWeight: FontWeight.w400),
          labelStyle: TextStyle(
            fontSize: 15,
            color: Theme.of(context).textTheme.bodyMedium?.color,
          ),
          suffixIcon: GestureDetector(
            onTap: () => setState(() => _obscureText = !_obscureText),
            child: Icon(
              _obscureText ? Icons.visibility_off : Icons.visibility,
              color: Theme.of(context).hintColor.withOpacity(0.5),
            ),
          ),
          prefixIcon: widget.prefixIcon,
          prefixIconColor: widget.prefixIconColor,
          labelText: widget.lebelText,
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(
              color: Theme.of(context).hintColor.withOpacity(0.20),
              width: 1,
            ),
            borderRadius: BorderRadius.circular(8),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide(width: 2, color: colorsClass.colorPrimary),
          ),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
        ),
      ),
    );
  }
}
