import 'package:esc/src/dashboard_core/admin/models/dashboard/courses_model.dart';
import 'package:esc/src/utils/constants/colors.dart';
import 'package:esc/src/utils/constants/image_string.dart';
import 'package:esc/src/utils/constants/sizes.dart';
import 'package:flutter/material.dart';

class CouresModel extends StatelessWidget {
  const CouresModel({
    super.key,
    required this.txtheme,
  });

  final TextTheme txtheme;

  @override
  Widget build(BuildContext context) {
    final list = DashboardCoursesModel.list;
    return SizedBox(
      height: 200,
      child: ListView.builder(
        itemCount: list.length,
        shrinkWrap: true,
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) => GestureDetector(
          onTap: list[index].onPress,
          child: SizedBox(
              width: 400,
              height: 200,
              child: Padding(
                padding: const EdgeInsets.only(right: 10, top: 5),
                child: Container(
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: TColors.tCardBgColor),
                  padding: const EdgeInsets.all(10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Flexible(
                              child: Text(
                                list[index].title,
                                style: txtheme.headlineSmall
                                    ?.copyWith(fontWeight: FontWeight.bold),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            const Flexible(
                                child: Image(
                                    image: AssetImage(TImages.tTopCourseImage1),
                                    height: 110)),
                          ]),
                      Row(
                        children: [
                          ElevatedButton(
                            style: ElevatedButton.styleFrom(
                                shape: const CircleBorder()),
                            onPressed: () {},
                            child: const Icon(
                              Icons.play_arrow,
                            ),
                          ),
                          const SizedBox(
                            width: TSizes.tDashboardPadding,
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                list[index].heading,
                                style: txtheme.bodyLarge
                                    ?.copyWith(fontWeight: FontWeight.bold),
                                overflow: TextOverflow.ellipsis,
                              ),
                              Text(
                                list[index].subHeading,
                                style: txtheme.bodyMedium,
                                overflow: TextOverflow.ellipsis,
                              )
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
        ),
      ),
    );
  }
}
