import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';
import 'package:recipe_detail/colors.dart';
import 'package:recipe_detail/data/models/recipes_model.dart';
import 'package:recipe_detail/features/feature/pages/recipes/recipe_item_page.dart';
import '../../managers/recipes_view_model.dart';
import '../recipe_detail_page.dart';

class RecipesPageHome extends StatefulWidget {
  const RecipesPageHome({super.key});

  @override
  State<RecipesPageHome> createState() => _RecipesPageHomeState();
}

class _RecipesPageHomeState extends State<RecipesPageHome> {
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => RecipesViewModel(),
      builder: (context, child) {
        return Consumer<RecipesViewModel>(
          builder: (context, viewModel, child) {
            return Scaffold(
              extendBody: true,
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
                  'Community Recipes',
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
                ],
                bottom: PreferredSize(
                  preferredSize: Size.fromHeight(50.h),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildCategoryButton(context, 'All Recipes', true),
                      _buildCategoryButton(context, 'Popular', false),
                      _buildCategoryButton(context, 'New', false),
                    ],
                  ),
                ),
              ),
              body: SafeArea(
                child: GridView.builder(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 1,
                  ),
                  itemCount: viewModel.recipes.length,
                  itemBuilder: (context, index) {
                    final recipe = viewModel.recipes[index];

                    return GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => RecipeItemPage(recipeId: recipe.id),
                          ),
                        );
                      },
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                CircleAvatar(
                                  radius: 20,
                                  backgroundImage: NetworkImage(recipe.profilePhoto),
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  '@${recipe.username}',
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),

                            /// Image + Heart Icon
                            Stack(
                              children: [
                                ClipRRect(
                                  borderRadius: const BorderRadius.only(
                                    topLeft: Radius.circular(16),
                                    topRight: Radius.circular(16),
                                  ),
                                  child: Image.network(
                                    recipe.photo,
                                    width: double.infinity,
                                    height: 173,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                                Positioned(
                                  top: 10,
                                  right: 10,
                                  child: Container(
                                    width: 28,
                                    height: 28,
                                    decoration: BoxDecoration(
                                      color: AppColors.pinkIconBack,
                                      borderRadius: BorderRadius.circular(13),
                                    ),
                                    child: Center(
                                      child: SvgPicture.asset(
                                        'assets/icons/heart.svg',
                                        width: 16,
                                        height: 16,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),

                            /// Info Container
                            Container(
                              width: double.infinity,
                              decoration: BoxDecoration(
                                color: AppColors.pinkIconBack,
                                borderRadius: const BorderRadius.only(
                                  bottomLeft: Radius.circular(16),
                                  bottomRight: Radius.circular(16),
                                ),
                              ),
                              padding: const EdgeInsets.all(12),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  /// Title and Rating
                                  Row(
                                    children: [
                                      Expanded(
                                        child: Text(
                                          recipe.title,
                                          style: const TextStyle(
                                            color: Colors.white,
                                            fontSize: 16,
                                            fontWeight: FontWeight.w600,
                                          ),
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      SvgPicture.asset(
                                        'assets/icons/star.svg',
                                        color: Colors.white,
                                        width: 16,
                                        height: 16,
                                      ),
                                      const SizedBox(width: 4),
                                      Text(
                                        recipe.rating.toString(),
                                        style: const TextStyle(color: Colors.white),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 8),

                                  /// Description and Time / Comments
                                  Row(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Expanded(
                                        child: Text(
                                          recipe.description,
                                          style: const TextStyle(
                                            color: Colors.white70,
                                            fontSize: 13,
                                          ),
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      Column(
                                        children: [
                                          Row(
                                            children: [
                                              SvgPicture.asset(
                                                'assets/icons/timer.svg',
                                                color: Colors.white,
                                                width: 14,
                                              ),
                                              const SizedBox(width: 4),
                                              Text(
                                                '${recipe.timeRequired} min',
                                                style: const TextStyle(color: Colors.white),
                                              ),
                                            ],
                                          ),
                                          const SizedBox(height: 4),
                                          Row(
                                            children: [
                                              SvgPicture.asset(
                                                'assets/icons/comment.svg',
                                                color: Colors.white,
                                                width: 14,
                                              ),
                                              const SizedBox(width: 4),
                                              Text(
                                                recipe.reviewsCount.toString(),
                                                style: const TextStyle(color: Colors.white),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(height: 12.h),
                            Divider(color: Colors.pink)
                          ],
                        ),
                      ),
                    );
                  },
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
        );
      },
    );
  }

  Widget _buildCategoryButton(BuildContext context,
      String title,
      bool isSelected,) {
    return Container(
      alignment: Alignment.center,
      width: 97.w,
      height: 24.h,
      decoration: BoxDecoration(
        color: isSelected ? AppColors.pinkIconBack : Colors.transparent,
        border: Border.all(
          color: isSelected ? AppColors.pinkIconBack : AppColors.pinkIcon,
          width: 2,
        ),
        borderRadius: BorderRadius.circular(13.r),
      ),
      child: Text(
        title,
        style: TextStyle(
          color: isSelected ? Colors.white : AppColors.pinkIconBack,
          fontWeight: FontWeight.w400,
          fontSize: 16.sp,
        ),
      ),
    );
  }
}
