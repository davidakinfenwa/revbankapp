// ignore_for_file: must_be_immutable



import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:revbankapp/core/theme/custom_typography.dart';
import 'package:revbankapp/core/utils/constants.dart';
import 'package:pinput/pinput.dart';
import 'package:dotted_border/dotted_border.dart';



class FormFieldInput extends StatefulWidget {
  const FormFieldInput({
    super.key,
    this.controller,
    this.padding,
    this.height = 54,
    this.isFocused = false,
    this.onSaved,
    this.onTap,
    this.cursorHeight,
    this.enable = true,
    this.validate,
    this.onTapData,
    this.width = double.maxFinite,
    this.obSecure = false,
    this.borderRadius = Sizing.kBorderRadius*3,
    this.scale = 0.7,
    this.hint,
    this.textInputType = TextInputType.text,
    this.prefixIcon,
    this.suffixIcon,
    this.onChanged,
    this.contentPadding,
    this.maxLength,
    this.maxLines,
    this.align,
    this.disableBorderColor,
    this.borderSideColor,
    this.hintStyle,
    this.autovalidateMode,
    this.inputFormatters,
    this.fontSize,
    this.readOnly = false,
  });

  final TextEditingController? controller;
  final Widget? prefixIcon, suffixIcon;
  final String? hint;
  final Function(String)? onSaved;
  final double height, width, borderRadius;
  final TextInputType textInputType;
  final Function(String?)? onChanged;
  final bool obSecure, enable;
  final Function()? onTap;
  final EdgeInsetsGeometry? contentPadding;
  final TextAlign? align;
  final Color? borderSideColor;
  final Color? disableBorderColor;
  final EdgeInsets? padding;
  final int? maxLength;
  final int? maxLines;
  final double? scale, cursorHeight, fontSize;
  final String? Function(String?)? validate;
  final Function? onTapData;
  final AutovalidateMode? autovalidateMode;
  final TextStyle? hintStyle;
  final List<TextInputFormatter>? inputFormatters;
  final bool readOnly;
  final bool isFocused;

  @override
  State<FormFieldInput> createState() => _FormFieldInputState();
}

class _FormFieldInputState extends State<FormFieldInput> {
  bool _obscureText = true;

  void _toggleObscureText() {
    setState(() {
      _obscureText = !_obscureText;
    });
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      inputFormatters: widget.inputFormatters,
      obscureText: widget.obSecure ? _obscureText : false,
      textAlign: widget.align ?? TextAlign.start,
      readOnly: widget.readOnly,
      cursorColor: CustomTypography.kBlackBill,
      style: Theme.of(context).textTheme.titleSmall!.copyWith(
        color: CustomTypography.kTextInputColor,
        fontSize: Sizing.kSizingText16,
        fontWeight: FontWeight.w400
      ),
       maxLength: widget.maxLength,
      maxLines: widget.maxLines ?? 1,
      controller: widget.controller,
      keyboardType: widget.textInputType,
      textAlignVertical: TextAlignVertical.center,
      enabled: widget.enable,
      decoration: InputDecoration(
        contentPadding: widget.contentPadding ??EdgeInsets.symmetric(vertical: Sizing.kHSpacing20-4, horizontal: Sizing.kWSpacing20,),
       prefixIconConstraints: const BoxConstraints(minHeight: 24, minWidth: 24),
        prefixIcon: widget.prefixIcon,
      //   labelText: widget.hint,
        
      //   labelStyle: Theme.of(context).textTheme.titleSmall!.copyWith(
      //   color: Color(0xff7E8CA0),
      //   fontSize: Sizing.kSizingText14,
      //   fontWeight: FontWeight.w400
      // ),
         hintText: widget.hint,
        suffixIconConstraints: const BoxConstraints(minHeight: 24, minWidth: 24),
        suffixIcon: widget.obSecure
            ? IconButton(
                icon: Icon(
                  _obscureText ? Icons.visibility_off : Icons.visibility,
                  color:Color(0xffBFBFBF),
                ),
                onPressed: _toggleObscureText,
              )
            : widget.suffixIcon,
            //hint: widget.hint,
        hintStyle: widget.hintStyle ??
            Theme.of(context).textTheme.titleSmall!.copyWith(
            color: Color(0xffBFBFBF),
            fontSize: Sizing.kSizingText16,
            fontWeight: FontWeight.w400,
            fontFamily: CustomTypography.fontNamePoppins
      ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(widget.borderRadius),
          borderSide:  BorderSide(color: CustomTypography.kPrimaryColor, width: 1),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(widget.borderRadius),
          borderSide:  BorderSide(color: CustomTypography.kGreyColor30, width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(widget.borderRadius),
          borderSide:  BorderSide(color: CustomTypography.kBlackColor, width: 1),
        ),
        errorStyle: Theme.of(context).textTheme.titleSmall!.copyWith(
              color: CustomTypography.kErrorColor.withOpacity(0.5),
              fontSize: Sizing.kSizingText14,
            ),
      ),
      onTap: widget.onTap,
      onChanged: (value) {
        setState(() {
          
        widget.onChanged?.call(value);
        });
      },
      validator: widget.validate,
    );
  }
}





class FormFieldDropdown<T> extends StatelessWidget {
  const FormFieldDropdown({
    super.key,
    required this.items,
    required this.onChanged,
    this.value,
    this.hint,
    this.borderRadius = 8,
    this.enable = true,
    this.validator,
    this.width = double.maxFinite,
    this.height = 54,
    this.prefixIcon,
    this.suffixIcon,
    this.contentPadding,
  });

  final List<DropdownMenuItem<T>> items;
  final T? value;
  final void Function(T?) onChanged;
  final String? hint;
  final double borderRadius, width, height;
  final bool enable;
  final String? Function(T?)? validator;
  final Widget? prefixIcon, suffixIcon;
  final EdgeInsetsGeometry? contentPadding;

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<T>(
      value: value,
      onChanged: enable ? onChanged : null,
      items: items,
      validator: validator,
      decoration: InputDecoration(
          contentPadding: contentPadding ??EdgeInsets.symmetric(vertical: Sizing.kHSpacing10, horizontal: Sizing.kWSpacing20,),
       
           prefixIconConstraints: const BoxConstraints(minHeight: 24, minWidth: 24),
        prefixIcon: prefixIcon,
        labelText: hint,
        
        labelStyle: Theme.of(context).textTheme.titleSmall!.copyWith(
        color: Color(0xff7E8CA0),
        fontSize: Sizing.kSizingText14,
        fontWeight: FontWeight.w400
      ),
       border: UnderlineInputBorder(
         // borderRadius: BorderRadius.circular(widget.borderRadius),
          borderSide:  BorderSide(color: CustomTypography.kPrimaryColor, width: 1),
        ),
        enabledBorder: UnderlineInputBorder(
        //  borderRadius: BorderRadius.circular(widget.borderRadius),
          borderSide:  BorderSide(color: CustomTypography.kGreyColor30, width: 1),
        ),
        focusedBorder: UnderlineInputBorder(
        //  borderRadius: BorderRadius.circular(widget.borderRadius),
          borderSide:  BorderSide(color: CustomTypography.kPrimaryColor, width: 1.5),
        ),
        errorStyle: Theme.of(context).textTheme.titleSmall!.copyWith(
              color: CustomTypography.kErrorColor.withOpacity(0.5),
              fontSize: Sizing.kSizingText14,
            ),
      ),
    );
  }
}








class ReusablePinInput extends StatefulWidget {
  const ReusablePinInput({
    super.key,
    this.length = 4,
    required this.onCompleted,
    this.onChanged,
    this.validator,
    this.fillColor = const Color(0xFF1C1C1E),
    this.focusedBorderColor = Colors.white,
    this.defaultBorderColor = Colors.transparent,
    this.textColor = Colors.white,
    this.pinController,
    this.focusNode,
    this.textDirection = TextDirection.ltr,
  });

  final int length;
  final void Function(String) onCompleted;
  final void Function(String)? onChanged;
  final String? Function(String?)? validator;

  // Customizable styling
  final Color fillColor;
  final Color focusedBorderColor;
  final Color defaultBorderColor;
  final Color textColor;

  final TextEditingController? pinController;
  final FocusNode? focusNode;
  final TextDirection textDirection;

  @override
  State<ReusablePinInput> createState() => _ReusablePinInputState();
}

class _ReusablePinInputState extends State<ReusablePinInput> {
  late final TextEditingController _controller;
  late final FocusNode _focusNode;

 // Track ownership
  late final bool _isControllerOwner;
  late final bool _isFocusNodeOwner;

  @override
  void initState() {
    super.initState();

    if (widget.pinController != null) {
      _controller = widget.pinController!;
      _isControllerOwner = false;
    } else {
      _controller = TextEditingController();
      _isControllerOwner = true;
    }

    if (widget.focusNode != null) {
      _focusNode = widget.focusNode!;
      _isFocusNodeOwner = false;
    } else {
      _focusNode = FocusNode();
      _isFocusNodeOwner = true;
    }
  }

  @override
  void dispose() {
    if (_isControllerOwner) {
      _controller.dispose();
    }
    if (_isFocusNodeOwner) {
      _focusNode.dispose();
    }
    super.dispose();
  }
  PinTheme _pinTheme({required bool isFocused}) {
    return PinTheme(
      width: 56,
      height: 56,
      textStyle: TextStyle(
        fontSize: 22,
        color: widget.textColor,
        fontWeight: FontWeight.w600,
      ),
      decoration: BoxDecoration(
        color: widget.fillColor,
        borderRadius: BorderRadius.circular(5),
        border: Border.all(
          color: isFocused ? widget.focusedBorderColor : widget.defaultBorderColor,
          width: 1.5,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: widget.textDirection,
      child: Pinput(
        length: widget.length,
        controller: _controller,
        focusNode: _focusNode,
        validator: widget.validator,
        onCompleted: widget.onCompleted,
        onChanged: widget.onChanged,
        hapticFeedbackType: HapticFeedbackType.lightImpact,
        defaultPinTheme: _pinTheme(isFocused: false),
        focusedPinTheme: _pinTheme(isFocused: true),
        submittedPinTheme: _pinTheme(isFocused: false),
        errorPinTheme: _pinTheme(isFocused: false).copyBorderWith(
          border: Border.all(color: Colors.redAccent),
        ),
        separatorBuilder: (index) => const SizedBox(width: 8),
      ),
    );
  }
}






class EditableNumberPlate extends StatefulWidget {
  final TextEditingController controller;
  final Function(String)? onChanged;
  final String hintText;

  const EditableNumberPlate({
    super.key,
    required this.controller,
    this.onChanged,
    this.hintText = 'Enter number',
  });

  @override
  State<EditableNumberPlate> createState() => _EditableNumberPlateState();
}

class _EditableNumberPlateState extends State<EditableNumberPlate> with SingleTickerProviderStateMixin {
  late AnimationController controller;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );
    controller.forward();
  }
  @override
  Widget build(BuildContext context) {
    return DottedBorder(
      options: RoundedRectDottedBorderOptions(
      radius: Radius.circular(8),
      dashPattern: const [6, 3],
      color: Colors.green.shade300,
      strokeWidth: 1.5,
      ),
  animation: Tween(begin: 0.0, end: 1.0).animate(CurvedAnimation(parent: controller, curve: Curves.easeInOut)),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 2),
        decoration: BoxDecoration(
           color: const Color(0xFFF9FBFD),
          border: Border.all(color: Color(0xFFF9FBFD), width: 0),
        ),
       
        child: TextFormField(
          controller: widget.controller,
          onChanged: widget.onChanged,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.w700,
            color: Color(0xFF0D152E),
            letterSpacing: 1.5,
          ),
          decoration: InputDecoration(
            isCollapsed: true,
            border: InputBorder.none,
            hintText: widget.hintText,
            hintStyle: const TextStyle(
              color: Colors.grey,
              fontWeight: FontWeight.w500,
              fontSize: 24,
            ),
          ),
        ),
      ),
    );
  }
}





class EditableNumberCenter extends StatefulWidget {
  final TextEditingController controller;
  final Function(String)? onChanged;
  final String hintText;
  final TextInputType inputType;
  final List<TextInputFormatter>? inputFormatter;

  const EditableNumberCenter({
    super.key,
    required this.controller,
    this.onChanged,
    this.hintText = 'Enter number',
    this.inputType = TextInputType.number,
    this.inputFormatter
  });

  @override
  State<EditableNumberCenter> createState() => _EditableNumberCenterState();
}

class _EditableNumberCenterState extends State<EditableNumberCenter> with SingleTickerProviderStateMixin {
  late AnimationController controller;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );
    controller.forward();
  }
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      inputFormatters:widget.inputFormatter ,
      keyboardType: widget.inputType,
      controller: widget.controller,
      onChanged: widget.onChanged,
      textAlign: TextAlign.center,
      style: const TextStyle(
        fontSize: 28,
        fontWeight: FontWeight.w700,
        color: Color(0xFF0D152E),
        letterSpacing: 1.5,
      ),
      decoration: InputDecoration(
        isCollapsed: true,
        border: InputBorder.none,
        hintText: widget.hintText,
        hintStyle: const TextStyle(
          color: Colors.grey,
          fontWeight: FontWeight.w500,
          fontSize: 24,
        ),
        enabledBorder: UnderlineInputBorder(borderSide:  BorderSide(color: CustomTypography.kGreyColor30, width: 1),),
        focusedBorder: UnderlineInputBorder(borderSide:  BorderSide(color: CustomTypography.kPrimaryColor, width: 1.5),),
        errorStyle: Theme.of(context).textTheme.titleSmall!.copyWith(color: CustomTypography.kErrorColor.withOpacity(0.5),fontSize: Sizing.kSizingText14,),
            ),

      

      
    );
  }
}



class FormFieldInputPreffix extends StatefulWidget {
  FormFieldInputPreffix(
      {super.key,
      this.controller,
      this.padding,
      this.isFocused = false,
      this.onSaved,
      this.onTap,
      this.cursorHeight,
      this.enable = true,
      this.validate,
      this.onTapData,
      // this.validateString,
      this.fillColor = Colors.transparent,
      this.width = double.maxFinite,
      this.obSecure = false,
      this.borderRadius = 10,
      this.scale = 0.7,
      this.hint,
      this.textInputType = TextInputType.text,
      this.prefixIcon,
      this.suffixIcon,
      this.onChanged,
      this.contentPadding,
      this.maxLength,
      this.maxLines,
      this.align,
      this.disableBorderColor,
      this.borderSideColor,
      this.hintStyle,
      this.autovalidateMode,
      this.inputFormatters,
      this.fontSize,
      this.readOnly = false});
  final TextEditingController? controller;
  final Widget? prefixIcon, suffixIcon;
  final String? hint;
  final Function(String)? onSaved;
  final double width, borderRadius;
  final TextInputType textInputType;
  final Function(String?)? onChanged;
  final Color fillColor;
  final bool obSecure, enable;
  final Function()? onTap;
  final EdgeInsetsGeometry? contentPadding;
  final TextAlign? align;
  final Color? borderSideColor;
  final Color? disableBorderColor;
  final EdgeInsets? padding;
  final int? maxLength;
  final int? maxLines;
  final double? scale, cursorHeight, fontSize;
  final String? Function(String?)? validate;
  final Function? onTapData;
  final AutovalidateMode? autovalidateMode;
  bool isFocused;
  final TextStyle? hintStyle;
  final List<TextInputFormatter>? inputFormatters;
  bool readOnly;

  @override
  State<FormFieldInputPreffix> createState() => _FormFieldInputPreffixState();
}

class _FormFieldInputPreffixState extends State<FormFieldInputPreffix> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      readOnly: widget.readOnly,
      cursorColor: CustomTypography.kWhiteColor,
      style: Theme.of(context).textTheme.titleSmall!.copyWith(color: CustomTypography.kWhiteColor, fontWeight: FontWeight.w700, fontSize: Sizing.kSizingText20,),
      controller: widget.controller,
      keyboardType: widget.textInputType,
      textAlignVertical: TextAlignVertical.center,
      enabled: widget.enable,
      decoration: InputDecoration(
        prefixIconConstraints:const BoxConstraints(minHeight: 24, minWidth: 24),
        prefixIcon: Padding(
          padding: const EdgeInsetsDirectional.only(start: 10),
          child: widget.prefixIcon,
        ),
        hintText: widget.hint,
        hintStyle: Theme.of(context).textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w400,
            color: CustomTypography.kGreyColor30,
            fontSize: Sizing.kSizingText14),
         border: UnderlineInputBorder(
         // borderRadius: BorderRadius.circular(widget.borderRadius),
          borderSide:  BorderSide(color: CustomTypography.kWhiteColor, width: 1),
        ),
        enabledBorder: UnderlineInputBorder(
        //  borderRadius: BorderRadius.circular(widget.borderRadius),
          borderSide:  BorderSide(color: CustomTypography.kWhiteColor, width: 1),
        ),
        focusedBorder: UnderlineInputBorder(
          borderSide:  BorderSide(color: CustomTypography.kWhiteColor, width: 1.5),
        ),
        contentPadding: const EdgeInsets.fromLTRB(90, 0, 0, 10),
      ),
      onTap: () {
        widget.onTap != null ? widget.onTap!() : () {};
      },
      onChanged: (value) {
        setState(() {
          widget.isFocused = value.isNotEmpty;
        });
        print(widget.isFocused);
        widget.onChanged?.call(value);
      },
      validator: widget.validate,
      // validator: (value) {
      //   return _emailOneTextFieldController.text.isEmpty
      //       ? 'Email one is required!'
      //       : null;
      // },
    );
  }
}