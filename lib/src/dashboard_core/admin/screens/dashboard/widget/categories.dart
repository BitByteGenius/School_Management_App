import 'package:esc/src/dashboard_core/admin/models/dashboard/categories_model.dart';
import 'package:esc/src/utils/constants/colors.dart';
import 'package:flutter/material.dart';

class DasboardCategories extends StatelessWidget {
  const DasboardCategories({
    super.key,
    required this.txtheme,
  });

  final TextTheme txtheme;

  @override
  Widget build(BuildContext context) {
    final list = DashboardCategoriesModel.list;
    return SizedBox(
        height: 45,
        child: ListView.builder(
          itemCount: list.length,
          shrinkWrap: true,
          scrollDirection: Axis.horizontal,
          itemBuilder: (context, index) => GestureDetector(
            onTap: list[index].onPress,
            child: SizedBox(
              width: 170,
              height: 50,
              child: Row(
                children: [
                  Container(
                    width: 45,
                    height: 45,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: TColors.dark),
                    child: Center(
                      child: Text(
                        list[index].title,
                        style:
                            txtheme.headlineMedium?.apply(color: TColors.white),
                      ),
                    ),
                  ),
                  const SizedBox(
                    width: 5,
                  ),
                  Flexible(
                      child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(list[index].heading,
                          style: txtheme.bodyLarge
                              ?.copyWith(fontWeight: FontWeight.bold),
                          overflow: TextOverflow.ellipsis),
                      Text(list[index].subHeading,
                          style: txtheme.bodyMedium,
                          overflow: TextOverflow.ellipsis),
                    ],
                  )),
                ],
              ),
            ),
          ),
        ));
  }
}
