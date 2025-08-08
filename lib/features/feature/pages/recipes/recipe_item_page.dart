import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import 'package:recipe_detail/colors.dart';
import '../../managers/recipes_view_model.dart';

class RecipeItemPage extends StatelessWidget {
  final int recipeId;

  const RecipeItemPage({Key? key, required this.recipeId}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => RecipesViewModel()..fetchRecipes(),
      builder: (context, child) => Consumer<RecipesViewModel>(
        builder: (context, viewModel, child) {
          if (viewModel.error != null) {
            return Scaffold(
              backgroundColor: AppColors.backgroundColor,
              body: Center(
                child: Text(
                  viewModel.error!,
                  style: TextStyle(color: Colors.white),
                ),
              ),
            );
          }
          final recipe = viewModel.recipes[recipeId - 1];

          return Scaffold(
            backgroundColor: AppColors.backgroundColor,
            appBar: AppBar(
              backgroundColor: AppColors.backgroundColor,
              elevation: 0,
              leading: IconButton(
                icon: SvgPicture.asset(
                  'assets/icons/back-arrow.svg',
                  width: 20.w,
                  height: 20.h,
                  color: AppColors.pinkIconBack,
                ),
                onPressed: () => Navigator.of(context).pop(),
              ),
              title: Text(
                recipe.title,
                style: TextStyle(
                  color: AppColors.pinkIconBack,
                  fontWeight: FontWeight.bold,
                  fontSize: 20.sp,
                ),
              ),
              centerTitle: true,
              actions: [
                Container(
                  margin: EdgeInsets.only(right: 10.w),
                  width: 28.w,
                  height: 28.h,
                  decoration: BoxDecoration(
                    color: AppColors.pinkIcon,
                    borderRadius: BorderRadius.circular(13.r),
                  ),
                  child: IconButton(
                    icon: SvgPicture.asset(
                      'assets/icons/search.svg',
                      width: 20.w,
                      height: 20.h,
                      color: Colors.white,
                    ),
                    onPressed: () {
                      // Implement search functionality
                    },
                  ),
                ),
                Container(
                  margin: EdgeInsets.only(right: 10.w),
                  width: 28.w,
                  height: 28.h,
                  decoration: BoxDecoration(
                    color: AppColors.pinkIcon,
                    borderRadius: BorderRadius.circular(13.r),
                  ),
                  child: IconButton(
                    icon: SvgPicture.asset(
                      'assets/icons/heart.svg',
                      width: 20.w,
                      height: 20.h,
                      color: Colors.white,
                    ),
                    onPressed: () {
                      // Implement search functionality
                    },
                  ),
                ),
              ],
            ),
            body: SingleChildScrollView(
              padding: EdgeInsets.all(16.w),
              child: Column(
                children: [
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(16.r),
                        child: Image.network(
                          recipe.photo,
                          width: double.infinity,
                          height: 200.h,
                          fit: BoxFit.cover,
                        ),
                      ),
                      Icon(
                        Icons.play_circle,
                        color: AppColors.pinkIconBack,
                        size: 74,
                      ),
                    ],
                  ),
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.symmetric(
                      horizontal: 16.w,
                      vertical: 12.h,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.pinkIconBack,
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(16.r),
                        bottomRight: Radius.circular(16.r),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          recipe.title,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 20.sp,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        SizedBox(height: 8.h),
                        Row(
                          children: [
                            Icon(Icons.star, color: Colors.white, size: 20.sp),
                            SizedBox(width: 4.w),
                            Text(
                              recipe.rating.toString(),
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16.sp,
                              ),
                            ),
                            SizedBox(width: 16.w),
                            Icon(Icons.timer, color: Colors.white, size: 20.sp),
                            SizedBox(width: 4.w),
                            Text(
                              '${recipe.timeRequired} min',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16.sp,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 24.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          CircleAvatar(
                            radius: 20,
                            backgroundImage: NetworkImage(recipe.profilePhoto),
                          ),
                          SizedBox(width: 8.w),
                          Text(
                            '@${recipe.username}',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          TextButton(
                            style: TextButton.styleFrom(
                              padding: EdgeInsets.symmetric(
                                horizontal: 16.w,
                                vertical: 8.h,
                              ),
                              backgroundColor: Color(0xFFFFC6C9),
                              foregroundColor: Color(0xFFEC888D),
                            ),
                            onPressed: () {
                              // Handle follow/unfollow
                            },
                            child: Text('Following'),
                          ),
                          Icon(Icons.more_horiz, color: Color(0xFFFD5D69)),
                        ],
                      ),
                    ],
                  ),
                  SizedBox(height: 12.h),
                  Divider(color: Color(0xFFEC888D)),
                  SizedBox(height: 12.h),
                  Column(
                    children: [
                      Row(
                        spacing: 40,
                        children: [
                          Text(
                            'Details',
                            style: TextStyle(
                              color: AppColors.pinkIconBack,
                              fontSize: 22.sp,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Container(
                            child: Row(
                              children: [
                                Icon(
                                  Icons.watch_later,
                                  color: Colors.white,
                                  size: 20.sp,
                                ),
                                SizedBox(width: 4.w),
                                Text(
                                  '${recipe.timeRequired} min',
                                  style: TextStyle(color: Colors.white),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 12.h),
                      Text(
                        recipe.description,
                        style: TextStyle(color: Colors.white, fontSize: 16.sp),
                      ),
                      SizedBox(height: 12.h),
                      Column(
                        children: [
                          Text(
                            'Ingredients',
                            style: TextStyle(
                              color: AppColors.pinkIconBack,
                              fontSize: 22,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      )
                    ],
                  ),
                ],
              ),
            ),
            bottomNavigationBar: Container(
              margin: EdgeInsets.only(left: 16.w, right: 16.w, bottom: 50.h),
              padding: EdgeInsets.symmetric(vertical: 8.h, horizontal: 16.w),
              decoration: BoxDecoration(
                color: AppColors.pinkIconBack.withOpacity(0.9), // slightly transparent
                borderRadius: BorderRadius.circular(13.r),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 10,
                    offset: Offset(0, 4),
                  ),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  IconButton(
                    icon: SvgPicture.asset(
                      'assets/icons/home.svg',
                      width: 24.w,
                      height: 24.h,
                      color: Colors.white,
                    ),
                    onPressed: () {},
                  ),
                  IconButton(
                    icon: SvgPicture.asset(
                      'assets/icons/community.svg',
                      width: 24.w,
                      height: 24.h,
                      color: Colors.white,
                    ),
                    onPressed: () {},
                  ),
                  IconButton(
                    icon: SvgPicture.asset(
                      'assets/icons/share.svg',
                      width: 24.w,
                      height: 24.h,
                      color: Colors.white,
                    ),
                    onPressed: () {},
                  ),
                  IconButton(
                    icon: Icon(Icons.person, color: Colors.white, size: 24.sp),
                    onPressed: () {},
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
