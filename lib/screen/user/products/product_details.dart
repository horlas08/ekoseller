import 'package:card_swiper/card_swiper.dart';
import 'package:dev_utils/extensions/context_extensions.dart';
import 'package:ekoseller/core/components/app_button.dart';
import 'package:ekoseller/core/constant/app_color.dart';
import 'package:ekoseller/core/constant/image_path.dart';
import 'package:ekoseller/core/constant/svg_path.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:touchable_opacity/touchable_opacity.dart';

import '../../../core/components/common/product_card.dart';
import '../../../core/constant/route.constant.dart';
import '../../../core/themes/styles/styles.dart';

final List<String> images = [
  men1Image,
  men2Image,
  men3Image,
  men4Image,
  men5Image,
];
final sizes = [
  {"size": "S", "active": false, "disabled": false},
  {"size": "M", "active": false, "disabled": false},
  {"size": "L", "active": true, "disabled": false},
  {"size": "XL", "active": false, "disabled": false},
  {"size": "XXL", "active": false, "disabled": true},
];

class ProductDetails extends HookWidget {
  final String productId;

  const ProductDetails({super.key, required this.productId});

  @override
  Widget build(BuildContext context) {
    final currentIndex = useState(0);

    useEffect(() {
      // Hide status bar
      SystemChrome.setEnabledSystemUIMode(SystemUiMode.manual, overlays: []);

      // Restore status bar when leaving
      return () {
        SystemChrome.setEnabledSystemUIMode(
          SystemUiMode.manual,
          overlays: SystemUiOverlay.values,
        );
      };
    }, const []);
    return Scaffold(
      bottomNavigationBar: Container(
        padding: EdgeInsetsGeometry.only(
         top: 12, left: 16, bottom: 40, right: 16
        ),
        child: Row(
          children: [
            Expanded(

              child: AppButton(text: "Add to cart", onTap: () {}, isOutlined: true, textColor: AppColor.primaryColor,),
            ),
            SizedBox(width: 16,),
            Expanded(
              child: AppButton(text: "Buy Now", onTap: () {}),
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                Container(
                  height: 400,

                  width: double.infinity,
                  child: Swiper(
                    itemCount: images.length,
                    itemHeight: 154,
                    autoplay: false,

                    containerHeight: 195,
                    onIndexChanged: (value) {
                      currentIndex.value = value;
                    },
                    containerWidth: double.infinity,
                    pagination: null,
                    itemBuilder: (context, index) => Image.asset(
                      images[index],
                      fit: BoxFit.fitWidth,
                      alignment: Alignment.topCenter,
                    ),
                  ),
                ),
                Positioned(
                  top: 20,
                  left: 0,
                  right: 0,
                  child: Padding(
                    padding: const EdgeInsets.all(18.0),
                    child: Row(
                      children: [
                        TouchableOpacity(
                          onTap: () {
                            if (context.canPop()) {
                              context.pop();
                            }
                          },
                          child: CircleAvatar(
                            backgroundColor: Colors.white,
                            radius: 18,
                            child: Icon(Icons.arrow_back, size: 24),
                          ),
                        ),
                        Spacer(),
                        TouchableOpacity(
                          onTap: () {},
                          child: CircleAvatar(
                            backgroundColor: Colors.white,
                            radius: 18,
                            child: SvgPicture.asset(heart2Svg),
                          ),
                        ),
                        SizedBox(width: 16),
                        TouchableOpacity(
                          onTap: () {},
                          child: CircleAvatar(
                            backgroundColor: Colors.white,
                            radius: 18,
                            child: SvgPicture.asset(share2Svg),
                          ),
                        ),
                        SizedBox(width: 16),
                        TouchableOpacity(
                          onTap: () {},
                          child: CircleAvatar(
                            backgroundColor: Colors.white,
                            radius: 18,
                            child: SvgPicture.asset(bagSvg),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                images.length,
                (index) => AnimatedContainer(
                  duration: Duration(milliseconds: 250),
                  margin: EdgeInsets.symmetric(horizontal: 4),
                  width: currentIndex.value == index ? 12 : 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: currentIndex.value == index
                        ? context.primaryColor
                        : Colors.grey,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
            ),
            SizedBox(height: 16),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text(
                    "Calvin Clein",
                    style: TextStyle(color: AppColor.grey60),
                    textAlign: TextAlign.left,
                  ),
                  SizedBox(height: 4),
                  Text(
                    "Calvin Clein Regular fit slim fit shirt",
                    style: TextStyle(color: AppColor.black),
                    textAlign: TextAlign.left,
                  ),
                  SizedBox(height: 4),
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(4.5),
                        decoration: BoxDecoration(
                          color: Colors.orange,
                          borderRadius: BorderRadius.circular(2),
                        ),
                        // height: 16,
                        // width: 16,
                        child: Row(
                          children: [
                            const Icon(
                              Icons.star,
                              size: 12,
                              color: Colors.white,
                            ),
                            SizedBox(width: 4),
                            Text(
                              "4.4",
                              style: subheadingBold.copyWith(
                                fontSize: 12,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(width: 8),
                      Text(
                        "87 Reviews",
                        style: subheadingBold.copyWith(fontSize: 12),
                      ),
                    ],
                  ),
                  const SizedBox(width: 11),

                  Row(
                    children: [
                      Row(
                        children: [
                          Text(
                            "₦35,000",
                            style: const TextStyle(
                              fontSize: 14,
                              fontFamily: 'Arial',

                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                            ),
                          ),
                          const SizedBox(width: 6),
                          Text(
                            "₦40,025",
                            style: const TextStyle(
                              fontSize: 12,
                              fontFamily: 'Arial',
                              color: Colors.grey,
                              decoration: TextDecoration.lineThrough,
                            ),
                          ),
                          const SizedBox(width: 6),
                          Text(
                            "15% OFF",
                            style: const TextStyle(
                              fontSize: 12,
                              color: Colors.red,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                      Spacer(),
                      Row(
                        children: [
                          Text(
                            "Condition",
                            style: subheadingRegular.copyWith(
                              color: AppColor.grey60,
                            ),
                          ),
                          SizedBox(width: 19),
                          Text(
                            "Used",
                            style: subheadingRegular.copyWith(
                              color: context.primaryColor,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(width: 8),
                          Icon(Icons.info_outline, color: context.primaryColor),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(width: 16),
                  Row(
                    children: [
                      Row(
                        children: [
                          Text(
                            "Color: ",
                            style: subheadingBold.copyWith(
                              color: AppColor.grey60,
                            ),
                          ),
                          Text(
                            "White",
                            style: subheadingBold.copyWith(
                              color: AppColor.black,
                            ),
                          ),
                        ],
                      ),
                      Spacer(),
                      Text("Only 5 Left", style: subheadingRegular),
                    ],
                  ),
                  SizedBox(height: 16),
                  SizedBox(
                    height: 64,
                    child: ListView.separated(
                      shrinkWrap: true,
                      scrollDirection: Axis.horizontal,
                      itemBuilder: (context, index) {
                        return SizedBox(
                          width: 62,
                          height: 64,
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(4),
                            child: Image.asset(
                              images[index],
                              fit: BoxFit.cover,
                              alignment: Alignment.topCenter,
                            ),
                          ),
                        );
                      },
                      separatorBuilder: (context, index) {
                        return SizedBox(width: 12);
                      },
                      itemCount: images.length,
                    ),
                  ),
                  SizedBox(height: 16),
                  SizedBox(height: 16),
                  Container(
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Text("Size", style: bodyTextBold),
                            Spacer(),
                            Text(
                              "Size Chart",
                              style: bodyTextRegular.copyWith(
                                decorationStyle: TextDecorationStyle.solid,
                                decoration: TextDecoration.underline,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 16),
                        Row(
                          children: List.generate(sizes.length, (index) {
                            return Container(
                              height: 32,
                              width: 32,
                              margin: EdgeInsets.only(right: 20),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(4),
                                border: BoxBorder.all(color: AppColor.grey60),
                              ),
                              child: Center(
                                child: Text(
                                  sizes[index]['size'] as String,
                                  textAlign: TextAlign.center,
                                  style: TextStyle(height: 1),
                                ),
                              ),
                            );
                          }),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            SellerDetails(),
            SizedBox(height: 20),
            SellerRating(),
            Container(
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    decoration: BoxDecoration(color: Colors.white),
                    padding: EdgeInsets.symmetric(vertical: 24, horizontal: 15),
                    child: Column(
                      children: [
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
                                  context.pushNamed(
                                    UserRoute.productDetails,
                                    extra: {"productId": "1"},
                                  );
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
            SizedBox(height: 50),
          ],
        ),
      ),
    );
  }
}

Widget SellerDetails() {
  return Container(
    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
    margin: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Text("Seller Details"),
        SizedBox(height: 16),
        Row(
          children: [
            Container(
              decoration: BoxDecoration(shape: BoxShape.circle),
              height: 32,
              width: 32,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.asset(profileImage, fit: BoxFit.cover),
              ),
            ),
            SizedBox(width: 16),
            Column(
              children: [
                Text("Alexander Ikemma", style: subheadingBold),
                Text(
                  "Online 12 mins ago",
                  style: subheadingRegular.copyWith(color: AppColor.grey60),
                ),
              ],
            ),
            Spacer(),
            TouchableOpacity(
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 5),
                decoration: BoxDecoration(
                  border: BoxBorder.all(color: Colors.black),
                  borderRadius: BorderRadius.circular(5),
                ),
                child: Text("Connect"),
              ),
            ),
          ],
        ),
        SizedBox(height: 18),
        Divider(color: AppColor.grey40),
        SizedBox(height: 18),
        Row(
          children: [
            Text("Number of Sales:", style: headingBold.copyWith(fontSize: 15)),
            Spacer(),
            Text("10,000 sales ", style: headingBold.copyWith(fontSize: 14)),
          ],
        ),
        Row(
          children: [
            Text("Product Quality:", style: headingBold.copyWith(fontSize: 15)),
            Spacer(),
            AppProgressBar(),
          ],
        ),
        Row(
          children: [
            Text("Delivery Rate:", style: headingBold.copyWith(fontSize: 15)),
            Spacer(),
            AppProgressBar(),
          ],
        ),
        SizedBox(height: 16),
        TouchableOpacity(
          child: Padding(
            padding: EdgeInsetsGeometry.symmetric(horizontal: 16),
            child: Row(
              children: [
                Text(
                  "View merchant store",
                  style: subheadingBold.copyWith(color: AppColor.primaryColor),
                ),
                Spacer(),
                Icon(Icons.arrow_forward_ios_sharp, color: Color(0xFF1D4ED8)),
              ],
            ),
          ),
        ),
      ],
    ),
  );
}

Widget AppProgressBar({double progress = 0.86}) {
  return Container(
    width: 100,
    height: 16,
    color: Colors.grey[300], // Unfilled grey section
    child: Stack(
      children: [
        // Filled portion with radial gradient
        FractionallySizedBox(
          widthFactor: progress,
          child: Container(
            decoration: BoxDecoration(
              gradient: RadialGradient(
                center: Alignment.center,
                radius: 1.0,
                colors: [const Color(0xFF5F7D38), AppColor.primaryColor],
              ),
            ),
          ),
        ),
      ],
    ),
  );
}

Widget SellerRating() {
  return Container(
    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Ratings & Reviews"),
        SizedBox(height: 36),

        Row(
          children: [
            Text.rich(
              TextSpan(
                text: "4.8",
                children: [
                  TextSpan(
                    text: "/5",
                    style: TextStyle(color: AppColor.grey60),
                  ),
                ],
              ),
              style: headingBold.copyWith(fontSize: 24),
            ),
            SizedBox(width: 8),
            Column(children: [Text("Overall Rating"), Text("574 Ratings")]),
            Spacer(),
            SizedBox(
              width: 59,
              height: 32,
              child: AppButton(
                text: "Rate",
                onTap: () {},
                isOutlined: true,
                textColor: AppColor.primaryColor,
                borderRadius: 4,
              ),
            ),
          ],
        ),
        SizedBox(height: 36),
        UserCommentRating(),
      ],
    ),
  );
}

Widget UserCommentRating() {
  return Container(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Row(
          children: List.generate(5, (index) {
            return Icon(Icons.star, color: Color(0xFFF59E0B));
          }),
        ),
        SizedBox(height: 8),
        Text("Amazing!"),
        SizedBox(height: 2),
        Text(
          "An amazing fit. I am somewhere around 6ft and ordered 40 size, It's a perfect fit and quality is worth the price...",
        ),

        SizedBox(height: 8),
        SizedBox(
          height: 64,
          child: ListView.separated(
            shrinkWrap: true,
            scrollDirection: Axis.horizontal,
            itemBuilder: (context, index) {
              return SizedBox(
                width: 62,
                height: 64,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: Image.asset(
                    images[index],
                    fit: BoxFit.cover,
                    alignment: Alignment.topCenter,
                  ),
                ),
              );
            },
            separatorBuilder: (context, index) {
              return SizedBox(width: 12);
            },
            itemCount: 3,
          ),
        ),
        SizedBox(height: 12),
        Text("David Johnson, 1st Jan 2024"),
        SizedBox(height: 36),
        TouchableOpacity(
          onTap: () {},
          child: Padding(
            padding: EdgeInsetsGeometry.symmetric(horizontal: 16),
            child: Row(
              children: [
                Text(
                  "View All 76 Reviews",
                  style: subheadingBold.copyWith(color: AppColor.primaryColor),
                ),
                Spacer(),
                Icon(Icons.arrow_forward_ios_sharp, color: Color(0xFF1D4ED8)),
              ],
            ),
          ),
        ),
      ],
    ),
  );
}
