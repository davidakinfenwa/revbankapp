import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:revbankapp/core/theme/custom_typography.dart';
import 'package:revbankapp/core/utils/constants.dart';
import 'package:revbankapp/core/utils/extensions/checker_util.dart';
import 'package:revbankapp/core/utils/format_price.dart';
import 'package:revbankapp/core/utils/width_constraints.dart';
import 'package:revbankapp/presentation/widget/app_bar.dart';
import 'package:revbankapp/presentation/widget/app_bar_section.dart';
import 'package:revbankapp/presentation/widget/constantpage.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  late Map<String, List<DashBoardHistory>> groupedHistory;

  @override
  void initState() {
    super.initState();
    _groupTransactionsByDate();
  }

  void _groupTransactionsByDate() {
    groupedHistory = {};
    final dateFormatter = DateFormat('EEEE, MMMM d, yyyy'); // e.g., Friday, October 10, 2025

    for (var transaction in mockDashBoardHistoryList) {
      final formattedDate = dateFormatter.format(transaction.createdAt);
      if (!groupedHistory.containsKey(formattedDate)) {
        groupedHistory[formattedDate] = [];
      }
      groupedHistory[formattedDate]!.add(transaction);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: CustomTypography.kGreyColorSoft,
      appBar: CustomAppBar(
        backgroundColor: CustomTypography.kPrimaryColor,
        leadingColor: CustomTypography.kBlackColor,
        showLeading: false,
        title: "Transaction History",
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: Sizing.kHSpacing20),
              _buildHistorySection(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHistorySection() {
    return WidthConstraint(context).withHorizontalSymmetricalPadding(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: groupedHistory.entries.map((entry) {
          final date = entry.key;
          final transactions = entry.value;

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 🗓 Date Header
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 10.0),
                child: Text(
                  date,
                  style: Theme.of(context).textTheme.titleMedium!.copyWith(
                        fontWeight: FontWeight.w600,
                        color: CustomTypography.kBlackColor,
                        fontSize: Sizing.kSizingText16,
                      ),
                ),
              ),
              
              // 🧾 Transactions under this date
              ListView.builder(
                physics: const NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                padding: EdgeInsets.zero,
                itemCount: transactions.length,
                itemBuilder: (context, index) =>
                    _buildHistoryItem(transactions[index]),
              ),
              SizedBox(height: 15),
            ],
          );
        }).toList(),
      ),
    );
  }

  Widget _buildHistoryItem(DashBoardHistory history) {
    return Container(
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 0),
        leading: CircleAvatar(
          backgroundColor: CustomTypography.kGreyColorSoft,
          child: (history.status == "success" && history.type == "credit")
              ? Icon(Icons.check, color: CustomTypography.kSuccessColor)
              : (history.status == "success" && history.type == "debit")
                  ? Icon(Icons.close, color: CustomTypography.kErrorColor)
                  : Icon(Icons.warning, color: CustomTypography.kWarningColor),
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
          history.createdAt
              .toIso8601String()
              .toReadableDateAndTime(includeSeconds: true),
          style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                fontWeight: FontWeight.w400,
                fontSize: Sizing.kSizingText12,
              ),
        ),
        trailing: Text(
          "${(history.status == "success" && history.type == "credit") ? "+" : (history.status == "success" && history.type == "debit") ? "-" : ""}${formatAmountWithDecimals(history.amount)}",
          style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                fontWeight: FontWeight.w700,
                fontSize: Sizing.kSizingText14,
                color: (history.status == "success" && history.type == "credit")
                    ? CustomTypography.kBlackBill
                    : (history.status == "success" && history.type == "debit")
                        ? CustomTypography.kErrorColor
                        : CustomTypography.kWarningColor,
              ),
        ),
      ),
    );
  }
}