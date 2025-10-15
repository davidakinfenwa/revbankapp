import 'package:flutter/material.dart';
import 'package:revbankapp/core/theme/custom_typography.dart';
import 'package:revbankapp/core/utils/constants.dart';
import 'package:revbankapp/core/utils/extensions/checker_util.dart';
import 'package:revbankapp/core/utils/format_price.dart';
import 'package:revbankapp/core/utils/width_constraints.dart';
import 'package:revbankapp/presentation/widget/app_bar_section.dart';
import 'package:revbankapp/presentation/widget/constantpage.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
    Widget build(BuildContext context) {
    return Scaffold(
       backgroundColor: CustomTypography.kWhiteColor,
      body: CustomScrollView(
        slivers: [
          _buildTopSectionAsSliverAppBar(),

           SliverToBoxAdapter(
              child: Container(
                width: double.infinity,
                child: Column(
                  children: [

              SizedBox(height: Sizing.kHSpacing30),
                    _buildBodyMenu(),
                    _buildHistorySection(),
                  ])))
        ],
      ),
    );
  }


  SliverAppBar _buildTopSectionAsSliverAppBar() {

  return SliverAppBar(
    clipBehavior: Clip.antiAlias,
  surfaceTintColor: CustomTypography.kPrimaryColor,
  shadowColor: CustomTypography.kBlackBill,
  foregroundColor: CustomTypography.kBlackBill,
  expandedHeight: MediaQuery.of(context).size.height * 0.27,
  backgroundColor: Colors.transparent, // Make transparent so gradient shows
  automaticallyImplyLeading: false,
  pinned: true,
  flexibleSpace: FlexibleSpaceBar(
    background: Stack(
      children: [
        // Gradient background
        Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
               Color(0xffF15F27), Color(0xffFFA684)
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),

        // Foreground content
        SafeArea(
          child: WidthConstraint(context).withHorizontalSymmetricalPaddingBoth(
            child: AppBarSection(),
          ),
        ),
      ],
    ),
  ),
);

  }



    Widget _buildBodyMenu() {
    return Container(
      child: Wrap(
        crossAxisAlignment: WrapCrossAlignment.start,
        spacing: Sizing.kWSpacing30,
        runSpacing: Sizing.kHSpacing30,
        children: [
          _buildMenu(Icons.send, "Send",onTap: () {},),
          _buildMenu(Icons.arrow_downward, "Receive",onTap: () {},),
          _buildMenu(Icons.arrow_circle_down_sharp, "Save",onTap: () {},),
          _buildMenu(Icons.add, "Earn",onTap: () {},),

        ],
      ),
    );
  }



   Widget _buildMenu(IconData icon, String title, {VoidCallback? onTap}) {
    return InkWell(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            padding: EdgeInsets.all(Sizing.kHSpacing10+5),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: CustomTypography.kGreyColorSoft
            ),
            child: SizedBox(
              width: Sizing.kWSpacing30,
              height: Sizing.kHSpacing30,
              child: Icon(icon),
            ),
          ),
          SizedBox(height: Sizing.kHSpacing10),
          SizedBox(
            width: MediaQuery.sizeOf(context).width * 0.15,
            child: Text(
              title,
              style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                color: CustomTypography.kBlackBill,
                fontSize: Sizing.kSizingText12,
                fontWeight: FontWeight.w400,
              ),
              textAlign: TextAlign.center,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }


  Widget _buildHistorySection() {
   
    return WidthConstraint(context).withHorizontalSymmetricalPadding(
      child: Container(
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "History",
                  style: Theme.of(context).textTheme.titleMedium!.copyWith(
                    color: CustomTypography.kBlackBill,
                    fontSize: Sizing.kSizingText16,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                TextButton(
                  onPressed: (){
                      // context.read<TabScreenNotifier>().cpageIndex=2;
                  },
                 child:  Text(
                   "See All",
                   style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                     color: CustomTypography.kBlackBill,
                     fontSize: Sizing.kSizingText12,
                     fontWeight: FontWeight.w400,
                   ),
                 )
                
                ),
              ],
            ),
           // SizedBox(height: Sizing.kHSpacing10),

            ListView.builder(
              physics: NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              padding: EdgeInsets.zero,
              itemCount: mockDashBoardHistoryList.length,
              itemBuilder: (context, index) =>  Column(
                children: [
                  _buildHistoryItem(mockDashBoardHistoryList[index]),
                 // Divider(color: CustomTypography.kGreyColorSoft,)
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHistoryItem(DashBoardHistory history) {
    return Container(
  
      child:   ListTile(

                  contentPadding: EdgeInsets.symmetric(horizontal: 10,),
                  leading: CircleAvatar(
                    backgroundColor: CustomTypography.kGreyColorSoft,
                    child:(history.status=="success" && history.type=="credit" ) ? Icon(Icons.check, color: CustomTypography.kSuccessColor) : (history.status=="success" && history.type=="debit" ) ? Icon(Icons.close, color: CustomTypography.kErrorColor) :  Icon(Icons.warning, color: CustomTypography.kWarningColor),
                  ),
                  title: Text(
                    history.narration.toTitleCase(),
                    style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                      fontWeight: FontWeight.w700,
                      fontSize: Sizing.kSizingText14,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                  subtitle: Text(
                   // ignore: unnecessary_string_interpolations
                   "${ history.createdAt.toIso8601String().toReadableDateAndTime(includeSeconds: true)}",
                    style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                      fontWeight: FontWeight.w400,
                      fontSize: Sizing.kSizingText12,
                    ),
                  ),
                  trailing: Text(
                    "${ (history.status=="success" && history.type=="credit" ) ? "+" :  (history.status=="success" && history.type=="debit" )? "-":""}${formatAmountWithDecimals(history.amount)}",
                    style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                      fontWeight: FontWeight.w700,
                      fontSize: Sizing.kSizingText14,
                       
                       color: (history.status=="success" && history.type=="credit" ) ? CustomTypography.kBlackBill :  (history.status=="success" && history.type=="debit" )? CustomTypography.kErrorColor:CustomTypography.kWarningColor

                    ),
                  ),
                  onTap: () {
                    //  context.router.push(ConfirmationRoute(refNumber: history.reference));
                  },
                ),
    );
  }
}

