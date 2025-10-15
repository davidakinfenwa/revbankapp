
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:revbankapp/core/theme/custom_typography.dart';
import 'package:revbankapp/core/utils/constants.dart';
import 'package:revbankapp/core/utils/width_constraints.dart';


class AppBarCustom extends StatelessWidget {
  final String title;
  final Widget? leading;
  final List<Widget>? actions;
  final VoidCallback? onPressed;
  final bool centerTitle;
  final Widget? titleWidget;
  final Color? backgroundColor;

  const AppBarCustom(BuildContext context, {
    super.key,
    required this.title,
    this.leading,
    this.actions,
    this.onPressed,
    this.centerTitle = false,
    this.titleWidget,
    this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Container(
          color: backgroundColor ?? CustomTypography.kTransparentColor,
          child: WidthConstraint(context).withHorizontalSymmetricalPadding(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Leading Icon
                if (leading == null)
                  GestureDetector(
                    onTap: onPressed ?? () => Navigator.pop(context),
                    child: SizedBox(
                      width: 20,
                      height:  20,
                      child: SvgPicture.asset(
                        "assets/svgs/backarrow.svg",
                      
                      ),
                    ),
                  )
                else
                  const SizedBox(width: 24), // placeholder spacing
                    
                // Title (centered or left-aligned)
                Expanded(
                  child: Align(
                    alignment: centerTitle ? Alignment.center : Alignment.centerLeft,
                    child: titleWidget ??
                        Text(
                          title,
                          style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                                color: CustomTypography.kSubAppsTextColors,
                                fontWeight: FontWeight.w600,
                                fontSize: 16.sp,
                              ),
                        ),
                  ),
                ),
                    
                // Actions
                if (actions != null && actions!.isNotEmpty)
                  Row(children: actions!)
                else
                  SizedBox(width: 24), // space filler
              ],
            ),
          ),
        ),
      
    );
  }
}










class AppBarCustomWithBlack extends StatelessWidget {
  final String title;
  final Widget? leading;
  final List<Widget>? actions;
  final VoidCallback? onPressed;
  final bool centerTitle;
  final Widget? titleWidget;
  final Color? backgroundColor;
  final Color? backArrorowColor;
  final double? toolbarHeight;


  const AppBarCustomWithBlack({
    super.key,
    required this.title,
    this.leading,
    this.actions,
    this.onPressed,
    this.centerTitle = true,
    this.titleWidget,
    this.backgroundColor,
    this.backArrorowColor,
    this.toolbarHeight
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      toolbarHeight: toolbarHeight,
      backgroundColor: backgroundColor ?? CustomTypography.kBlackBill,
      foregroundColor: backgroundColor ??  CustomTypography.kBlackBill,
      surfaceTintColor: backgroundColor ??  CustomTypography.kBlackBill,
      automaticallyImplyLeading: false,
      centerTitle: centerTitle,
      //leadingWidth: Sizing.kWSpacing20,
      title: titleWidget?? AppBarContent(title: title,backgroundColor: backgroundColor,),
      actions: actions ??
          [
            Padding(
              padding: const EdgeInsets.only(right: Sizing.kSizingText12),
              child:SizedBox()
            ),
          ],
    );
  }
}




class AppBarContent extends StatefulWidget {
  const AppBarContent({super.key, required this.title,this.backgroundColor});
  final  String title;
 final Color? backgroundColor;

  @override
  State<AppBarContent> createState() => _AppBarContentState();
}

class _AppBarContentState extends State<AppBarContent> {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.sizeOf(context).width,
      padding: EdgeInsets.symmetric(vertical: Sizing.kSizingMultiple),
      decoration: BoxDecoration(
       color:widget.backgroundColor ?? CustomTypography.kBlackBill,
      
      ),
      child:Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            //color: Colors.red,
            width: Sizing.kWSpacing30,
            //margin: const EdgeInsets.only(left: 10),
            child: IconButton(onPressed: (){Navigator.pop(context);}, icon: SvgPicture.asset("assets/svgs/backarrow.svg",
                color:widget.backgroundColor==null?CustomTypography.kWhiteColor: CustomTypography.kBlackBill,
              ),),
          ),
                           
        
          // Flexible(
          //   child: SizedBox(
           
          //     child: Text(
          //       widget.title,
          //       overflow: TextOverflow.ellipsis,
          //       style: Theme.of(context).textTheme.headlineLarge!.copyWith(
          //           fontWeight: FontWeight.w700,
          //           color: widget.backgroundColor==null?CustomTypography.kWhiteColor: CustomTypography.kBlackBill,
          //           fontSize: Sizing.kSizingText20),
          //     )
          //   ),
          // ),
         
        ],
      ),
      
    );
  }



}














class AppBarCustomWithFull extends StatelessWidget {
  final String title;
  final Widget? leading;
  final List<Widget>? actions;
  final VoidCallback? onPressed;
  final bool centerTitle;
  final Widget? titleWidget;
  final Color? backgroundColor;
  final Color? backArrorowColor;

  const AppBarCustomWithFull({
    super.key,
    required this.title,
    this.leading,
    this.actions,
    this.onPressed,
    this.centerTitle = true,
    this.titleWidget,
    this.backgroundColor,
    this.backArrorowColor
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      
      backgroundColor: backgroundColor ?? CustomTypography.kBlackbill24,
      foregroundColor: backgroundColor ??  CustomTypography.kBlackbill24,
      surfaceTintColor: backgroundColor ??  CustomTypography.kBlackbill24,
      automaticallyImplyLeading: false,
      centerTitle: centerTitle,
      leadingWidth: Sizing.kWSpacing20 * 2,
      leading: leading == null?null:
          Builder(
            builder: (context) {
              return Material(
               // color: Colors.transparent, // Transparent background
                child: InkWell(
                  onTap: onPressed ?? () {  FocusScope.of(context).unfocus(); Navigator.pop(context);},
                  borderRadius: BorderRadius.circular(16), // Optional ripple shape
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: SizedBox()
                    // SvgPicture.asset(
                    //  "assets/svgs/backarrow.svg",
                    // color:  backArrorowColor ?? CustomTypography.kBlackBill
                    // ),
                  ),
                ),
              );
            },
          ),
      title:titleWidget?? AppBarContent(title: title,backgroundColor: backgroundColor,),
      actions: actions ??
          [
            Padding(
              padding: const EdgeInsets.only(right: 16.0),
              child:SizedBox()
            ),
          ],
    );
  }
}




class AppBarContentFull extends StatefulWidget {
  const AppBarContentFull({super.key, required this.title,this.backgroundColor,this.leading=true});
  final  String title;
 final Color? backgroundColor;
 final bool? leading;

  @override
  State<AppBarContentFull> createState() => _AppBarContentFullState();
}

class _AppBarContentFullState extends State<AppBarContentFull> {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: Sizing.kSizingMultiple),
      decoration: BoxDecoration(
       // color:widget.backgroundColor ?? CustomTypography.kBlackbill24,
      ),
      child:Padding(
          padding: EdgeInsets.symmetric(vertical: 7),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
            widget.leading==true?  GestureDetector(
                onTap: () {
                  Navigator.pop(  context);
                },
                child: Row(
                  children: [
                    SizedBox(
                        width: Sizing.kWSpacing20,
                        height: Sizing.kHSpacing20,
                      child: SvgPicture.asset(
                           "assets/svgs/backarrow.svg",
                        color:widget.backgroundColor==null?CustomTypography.kWhiteColor: CustomTypography.kBlackBill,
                      ),
                    ),
                    SizedBox(
                      width: Sizing.kSizingMultiple,
                    ),
                  
                  ],
                ),
              ):SizedBox.shrink(),
              Flexible(
                child: SizedBox(
                  //width: MediaQuery.sizeOf(context).width/2,
                  child: Text(
                    // widget.businessName.toTitleCase(),
                    widget.title,
                   // result.overview.businessName.toTitleCase(),
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.headlineLarge!.copyWith(
                        fontWeight: FontWeight.w700,
                        color: widget.backgroundColor==null?CustomTypography.kWhiteColor: CustomTypography.kBlackBill,
                        fontSize: Sizing.kSizingText20),
                  )
                ),
              ),
              Row(children: [
           
              ]),
            ],
          ),
        ),
      
    );
  }



}






class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String? title;
  final Widget? titleWidget;
  final Widget? leading;
  final List<Widget>? actions;
  final VoidCallback? onLeadingTap;
  final bool centerTitle;
  final bool showLeading; // 👈 new flag
  final Color? backgroundColor;
  final Color? titleColor;
  final Color? leadingColor;
  final double height;

  const CustomAppBar({
    super.key,
    this.title,
    this.titleWidget,
    this.leading,
    this.actions,
    this.onLeadingTap,
    this.centerTitle = false,
    this.showLeading = true, // 👈 default true
    this.backgroundColor,
    this.titleColor,
    this.leadingColor,
    this.height = kToolbarHeight,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: backgroundColor ?? CustomTypography.kBlackBill,
      surfaceTintColor: backgroundColor ?? CustomTypography.kBlackBill,
      automaticallyImplyLeading: false,
      elevation: 0,
      centerTitle: centerTitle,
      leading: showLeading // 👈 check here
          ? (leading ??
              IconButton(
                onPressed: onLeadingTap ?? () => Navigator.pop(context),
                icon: SvgPicture.asset(
                  "assets/svgs/backarrow.svg",
                  color: leadingColor ?? CustomTypography.kWhiteColor,
                  width: 20,
                  height: 20,
                ),
              ))
          : null, // 👈 nothing shown
      title: titleWidget ??
          (title != null
              ? Text(
                  title!,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: titleColor ?? CustomTypography.kWhiteColor,
                        fontSize: Sizing.kSizingText20,
                      ),
                )
              : null),
      actions: actions,
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(height);
}
