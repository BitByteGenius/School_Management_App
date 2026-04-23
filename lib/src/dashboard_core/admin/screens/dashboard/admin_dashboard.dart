import 'package:esc/src/common_widgets/appbar/appbar.dart';
import 'package:esc/src/dashboard_core/admin/screens/dashboard/widget/categories.dart';
import 'package:esc/src/dashboard_core/admin/screens/dashboard/widget/courses.dart';
import 'package:esc/src/dashboard_core/admin/screens/dashboard/widget/search_bar.dart';
import 'package:esc/src/utils/constants/colors.dart';
import 'package:esc/src/utils/constants/image_string.dart';
import 'package:esc/src/utils/constants/sizes.dart';
import 'package:esc/src/utils/constants/text_string.dart';
import 'package:flutter/material.dart';

class Dashboard extends StatelessWidget {
  const Dashboard({super.key});

  @override
  Widget build(BuildContext context) {
    //--variable
    final txtheme = Theme.of(context). textTheme;
    return Scaffold(
      appBar: TAppBar(
        leading: true,
        title: Text(TText.tAppName),
        action: [
          Container(
            margin: const EdgeInsets.only(right: 18, top: 7),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: TColors.tCardBgColor,
            ),
            child: IconButton(
                onPressed: () {},
                icon:
                 const Image(image: AssetImage(TImages.tUserProfileImage))),
          )
        ],
      ),
      body: SingleChildScrollView(
        child: Container(
          padding: const EdgeInsets.all(TSizes.tDashboardPadding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(TText.tDashboardTitle, style: txtheme.bodyLarge),
              Text(TText.tDashboardHeading, style: txtheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold, ),
              ),

              //--- Search bar--------------------------------------------
             const SizedBox(height: TSizes.tDashboardPadding,),
             DashboardSearchBar (txtheme: txtheme),
             const SizedBox(height: TSizes.tDashboardPadding,),

             //--- Categories----

             DasboardCategories(txtheme: txtheme),
             const SizedBox(height: TSizes.tDashboardPadding),
            //---Banner------------------------------------------

            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(borderRadius: BorderRadius.circular(10), color: TColors.tCardBgColor),
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: const [
                           Flexible(child: Image(image: AssetImage(TImages.tBookmark))),
                           Flexible(child: Image(image: AssetImage(TImages.tBannerImage1))),
                          ],
                        ),
                        const SizedBox(height: TSizes.iconMd,),
                        Text(TText.tDashboardBannerTitle1, style: txtheme.bodyLarge?.copyWith(fontWeight: FontWeight.bold),maxLines: 2, overflow: TextOverflow.ellipsis,),
                        Text(TText.tDashboardBannerSubTittle, style: txtheme.bodyLarge,maxLines: 1, overflow: TextOverflow.ellipsis,)
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: TSizes.tDashboardPadding,),
                Expanded(child: Column(
                  children: [
                    Container(
                      decoration: BoxDecoration(borderRadius: BorderRadius.circular(10), color: TColors.tCardBgColor),
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 20),
                      child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: const [
                           Flexible(child: Image(image: AssetImage(TImages.tBookmark))),
                           Flexible(child: Image(image: AssetImage(TImages.tBannerImage2))),
                          ],
                        ),
                        const SizedBox(height: TSizes.iconMd,),
                        Text(TText.tDashboardBannerTitle2, style: txtheme.bodyLarge?.copyWith(fontWeight: FontWeight.bold), overflow: TextOverflow.ellipsis,),
                        Text(TText.tDashboardBannerSubTittle, style: txtheme.bodyLarge, overflow: TextOverflow.ellipsis,)
                      ],
                    ),
                    ),
                    SizedBox(
                      width: double.infinity,
                      
                      child: OutlinedButton(onPressed: (){}, child:  Text(TText.tDashboardButton))),
                  ],
                ))
              ],
            ),
           
            const SizedBox(height: TSizes.tDashboardPadding,),

            //--- Top Courses---------------------------------------

            Text(TText.tDashboardTopCourses, 

            style: txtheme.headlineSmall?.apply(fontSizeFactor: 1.2).copyWith(fontWeight: FontWeight.bold)),

             CouresModel(txtheme: txtheme),
             
            ],
          ),
        ),
      ),
    );
  }
}


