import 'package:esc/src/utils/constants/colors.dart';
import 'package:esc/src/utils/constants/sizes.dart';
import 'package:esc/src/utils/device/device_utility.dart';
import 'package:esc/src/utils/helpers/helper_function.dart';
import 'package:flutter/material.dart';

class TAppBar extends StatelessWidget implements PreferredSizeWidget {
  const TAppBar({
    super.key,
    this.title,
    this.action,
    this.leadingIcon,
    this.leadingOnPressed,
    this.showBackArrow = false,
    this.leading = true,
  });

  final Widget? title;
  final bool showBackArrow;
  final IconData? leadingIcon;
  final List<Widget>? action;
  final VoidCallback? leadingOnPressed;
  final bool leading;

  @override
  Widget build(BuildContext context) {
    final dark = THelperFunction.isDarkMode(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: TSizes.md),
      child: AppBar(
        automaticallyImplyLeading: false,
        leading: leading
            ? IconButton(
                onPressed: () {}, //=> Get.back(),
                icon: Icon(Icons.menu,
                    color: dark ? TColors.white : TColors.dark))
            : leadingIcon != null
                ? IconButton(
                    onPressed: leadingOnPressed, icon: Icon(leadingIcon))
                : null,
        title: title,
        actions: action,
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.transparent,
        
        //titleSpacing: TSizes.md,
      ),
    );
  }

  @override
  //Tod implement preferdsize
  Size get preferredSize => Size.fromHeight(TDeviceUtils.getAppBarHeight());
}
