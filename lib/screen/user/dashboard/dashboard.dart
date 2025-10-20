import 'package:card_swiper/card_swiper.dart';
import 'package:ekoseller/core/components/custom_input.dart';
import 'package:ekoseller/core/constant/image_path.dart';
import 'package:ekoseller/core/constant/route.constant.dart';
import 'package:ekoseller/core/constant/svg_path.dart';
import 'package:ekoseller/core/themes/styles/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:touchable_opacity/touchable_opacity.dart';

import '../../../core/components/common/product_card.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 17),
                child: Row(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,

                      children: [
                        SvgPicture.asset(menuSvg),
                        SizedBox(width: 16.w),
                        Text("Home"),
                      ],
                    ),
                    Spacer(),
                    Row(
                      children: [
                        SvgPicture.asset(searchSvg, fit: BoxFit.scaleDown),
                        SizedBox(width: 16),
                        SvgPicture.asset(
                          notificationSvg,
                          fit: BoxFit.scaleDown,
                        ),
                        SizedBox(width: 16),
                        SvgPicture.asset(bagSvg, fit: BoxFit.scaleDown),
                      ],
                    ),
                    SizedBox(height: 24),
                  ],
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 16),

                child: Column(
                  children: [
                    CustomInput(
                      labelText: "",
                      borderRadius: BorderRadius.circular(8),
                      prefixIcon: SvgPicture.asset(
                        searchSvg,
                        fit: BoxFit.scaleDown,
                      ),
                    ),
                    SizedBox(height: 8),
                    Row(
                      children: [
                        Text("Categories", style: subheadingBold),
                        Spacer(),
                        Text(
                          "View All ->",
                          style: subheadingRegular.copyWith(fontSize: 12.sp),
                        ),
                      ],
                    ),
                    SizedBox(height: 6),
                    Container(
                      padding: EdgeInsets.symmetric(
                        vertical: 14,
                        horizontal: 5,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            children: [
                              CircleAvatar(
                                child: SvgPicture.asset(
                                  clothSvg,
                                  fit: BoxFit.scaleDown,
                                ),
                                radius: 24,
                                backgroundColor: Color(0xFFECFDF5),
                              ),
                              Text("Fashion", style: subheadingRegular),
                            ],
                          ),
                          Column(
                            children: [
                              CircleAvatar(
                                child: SvgPicture.asset(
                                  laptopSvg,
                                  fit: BoxFit.scaleDown,
                                ),
                                radius: 24,
                                backgroundColor: Color(0xFFFFF7ED),
                              ),
                              Text("Electronics", style: subheadingRegular),
                            ],
                          ),
                          Column(
                            children: [
                              CircleAvatar(
                                child: SvgPicture.asset(
                                  fridgeSvg,
                                  fit: BoxFit.scaleDown,
                                ),
                                radius: 24,
                                backgroundColor: Color(0xFFECFDF5),
                              ),
                              Text("Appliances", style: subheadingRegular),
                            ],
                          ),
                          Column(
                            children: [
                              CircleAvatar(
                                child: SvgPicture.asset(
                                  beautySvg,
                                  fit: BoxFit.scaleDown,
                                ),
                                radius: 24,
                                backgroundColor: Color(0xFFECFEFF),
                              ),
                              Text("Beauty", style: subheadingRegular),
                            ],
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 6),
                  ],
                ),
              ),

              SizedBox(
                height: 175,
                child: Swiper(
                  itemCount: 2,
                  itemHeight: 154,
                  autoplay: true,
                  containerHeight: 195,
                  containerWidth: double.infinity,
                  itemBuilder: (context, index) => Image.asset(bannerImage),
                  pagination: SwiperPagination(
                    alignment: Alignment.bottomCenter, // ✅ center bottom
                    builder: DotSwiperPaginationBuilder(
                      size: 8.0,
                      activeSize: 10.0,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 17),

              Container(
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          "Deal of the day",
                          style: subheadingBold.copyWith(fontSize: 14),
                        ),
                        Spacer(),
                        Text("View All ->", style: subheadingRegular),
                      ],
                    ),
                    SizedBox(height: 8),
                    Container(
                      alignment: Alignment.centerLeft,
                      width: 158,
                      padding: EdgeInsets.symmetric(vertical: 2, horizontal: 8),
                      decoration: BoxDecoration(
                        color: Colors.red,
                        borderRadius: BorderRadius.circular(2),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Text(
                                "11",
                                style: headingBold.copyWith(
                                  fontSize: 14,
                                  height: 20 / 14,
                                  color: Colors.white,
                                ),
                              ),
                              SizedBox(width: 8),
                              Text(
                                "HRS",
                                style: headingBold.copyWith(
                                  fontSize: 8,
                                  height: 12 / 8,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              Text(
                                "15",
                                style: headingBold.copyWith(
                                  fontSize: 14,
                                  color: Colors.white,
                                  height: 20 / 14,
                                ),
                              ),
                              SizedBox(width: 8),
                              Text(
                                "MIN",
                                style: headingBold.copyWith(
                                  fontSize: 8,
                                  height: 12 / 8,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              Text(
                                "09",
                                style: headingBold.copyWith(
                                  fontSize: 14,
                                  height: 20 / 14,
                                  color: Colors.white,
                                ),
                              ),
                              SizedBox(width: 8),
                              Text(
                                "SEC",
                                style: headingBold.copyWith(
                                  fontSize: 8,
                                  height: 12 / 8,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 16),
                    Container(
                      color: Colors.white,
                      padding: EdgeInsets.all(16),
                      height: 250 * 2,
                      child: GridView.builder(
                        itemCount: 4,
                        shrinkWrap: true,
                        physics: NeverScrollableScrollPhysics(),
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 16, // horizontal spacing
                          mainAxisSpacing: 16, // vertical spacing
                          mainAxisExtent: 200,
                        ),
                        itemBuilder: (context, index) {
                          return TouchableOpacity(
                            onTap: () {
                              context.pushNamed(UserRoute.productDetails, extra: {
                                "productId": "1"
                              });
                            },
                            child: Column(
                              children: [
                                SizedBox(
                                  height: 140,
                                  width: 140,
                                  child: ClipRRect(
                                    borderRadius: BorderRadiusGeometry.circular(
                                      4,
                                    ),
                                    child: Image.asset(
                                      shoeImage,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                                SizedBox(height: 8),
                                Text(
                                  "Running Shoes",
                                  style: subheadingRegular.copyWith(
                                    color: Colors.black,
                                    fontSize: 10.sp,
                                  ),
                                ),
                                SizedBox(height: 8),
                                Container(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 4,
                                    vertical: 2,
                                  ),
                                  decoration: containerStyleRed,
                                  child: Text(
                                    "Up to 40% OFF",
                                    style: headingRegular.copyWith(
                                      fontSize: 10.sp,
                                      height: 1.2,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                    SizedBox(height: 16),
                    Container(
                      decoration: BoxDecoration(color: Colors.white),
                      padding: EdgeInsets.symmetric(
                        vertical: 24,
                        horizontal: 15,
                      ),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Text(
                                "Hot Selling Footwear",
                                style: subheadingRegular.copyWith(
                                  fontSize: 14,
                                  height: 21 / 14,
                                ),
                              ),
                              Spacer(),
                              Text(
                                "View All ->",
                                style: subheadingRegular.copyWith(fontSize: 12),
                              ),
                            ],
                          ),
                          SizedBox(height: 16),
                          SizedBox(
                            height: 210,
                            child: ListView.builder(
                              shrinkWrap: true,
                              scrollDirection: Axis.horizontal,

                              itemBuilder: (context, index) {
                                return ProductCard(
                                  onTap: () {
                                    context.pushNamed(UserRoute.productDetails, extra: {
                                      "productId": "1"
                                    });
                                  },
                                  image: shoe2Image,
                                  title: "Allen Solly Regular fit cotton shirt",
                                  price: 3005,
                                  oldPrice: 4825,
                                  discount: 15,
                                  rating: 4.4,
                                  reviews: 412,
                                  isTopSeller: true,
                                  onFavoriteTap: () {
                                    print("Favorite tapped!");
                                  },
                                );
                              },
                              itemCount: 6,
                            ),
                          ),
                          SizedBox(height: 24,),
                          Row(
                            children: [
                              Text(
                                "Recommended for you",
                                style: subheadingBold.copyWith(
                                  fontSize: 14,

                                  height: 21 / 14,
                                ),
                              ),
                              Spacer(),
                              Text(
                                "View All ->",
                                style: subheadingRegular.copyWith(fontSize: 12),
                              ),
                            ],
                          ),
                          SizedBox(height: 16),
                          SizedBox(
                            height: 210,
                            child: ListView.builder(
                              shrinkWrap: true,
                              scrollDirection: Axis.horizontal,

                              itemBuilder: (context, index) {
                                return ProductCard(
                                  image: men1Image,
                                  title: "Allen Solly Regular fit cotton shirt",
                                  price: 3005,
                                  oldPrice: 4825,
                                  discount: 15,
                                  rating: 4.4,
                                  reviews: 412,
                                  isTopSeller: true,
                                  onFavoriteTap: () {
                                    print("Favorite tapped!");
                                  },
                                  onTap: () {
                                    context.pushNamed(UserRoute.productDetails, extra: {
                                      "productId": "1"
                                    });
                                  },
                                );
                              },
                              itemCount: 6,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
