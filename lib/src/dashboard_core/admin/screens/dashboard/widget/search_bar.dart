import 'package:esc/src/utils/constants/colors.dart';
import 'package:esc/src/utils/constants/text_string.dart';
import 'package:flutter/material.dart';

class DashboardSearchBar  extends StatelessWidget {
   const DashboardSearchBar({
    super.key,
    required this.txtheme,
  });

  final TextTheme txtheme;

  @override
  Widget build(BuildContext context) {
    return Container(
     decoration: const BoxDecoration(border: Border(left: BorderSide(width: 4))),
     padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
     child: Row(
       mainAxisAlignment: MainAxisAlignment.spaceBetween,
       children: [
         Text(TText.tDashboardSerch,
          style: txtheme.headlineMedium?. apply(
            color: TColors.darkGrey.withOpacity(0.9)),),
         const Icon(Icons.mic, size: 25,)
       ],
     ),
    );
  }
}
