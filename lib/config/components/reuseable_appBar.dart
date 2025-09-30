import 'package:flutter/material.dart';
import 'package:movies_bloc_flutter/config/components/app_colors.dart';

class ReuseableAppbar extends StatelessWidget implements PreferredSizeWidget{
  String title;
  bool showBackArrow;
  bool showRightIcon;
  final VoidCallback? onBack;
  final VoidCallback? onRightIcon;
  ReuseableAppbar({super.key,required this.title,this.showBackArrow=false,this.showRightIcon=false,this.onBack,this.onRightIcon});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      centerTitle: true,
      backgroundColor: AppColors.greenColor,
      title: Text(title,style: TextStyle(color: AppColors.whiteColor),),
      leading: showBackArrow?IconButton(onPressed:onBack?? ()=>Navigator.pop(context), icon: Icon(Icons.arrow_back)):null,
      actions: [
        if(showRightIcon)
          IconButton(onPressed: onRightIcon, icon: Icon(Icons.add,color: AppColors.whiteColor,))
      ],

    );


  }
  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
