import 'package:ekoseller/core/constant/image_path.dart';
import 'package:flutter/material.dart';
import 'package:touchable_opacity/touchable_opacity.dart';

class CartCard extends StatelessWidget {
  final String image;
  final String name;
  final String category;
  final double price;
  final double oldPrice;
  final int discount;
  final int quantity;

  const CartCard({
    super.key,
    required this.image,
    required this.name,
    required this.category,
    required this.price,
    required this.discount,
    required this.quantity,
    required this.oldPrice,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Row(
        children: [
          SizedBox(
            height: 65,
            width: 68,
            child: ClipRRect(
              borderRadius: const BorderRadius.all(Radius.circular(4)),
              clipBehavior: Clip.hardEdge,
              child: Image.asset(image, fit: BoxFit.cover),
            ),
          ),
          SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(name, style: TextStyle(overflow: TextOverflow.ellipsis)),
              Text(category),
              Row(
                children: [
                  Text(
                    "₦${price.toStringAsFixed(0)}",
                    style: const TextStyle(
                      fontSize: 14,
                      fontFamily: 'Arial',
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    "₦${oldPrice.toStringAsFixed(0)}",
                    style: const TextStyle(
                      fontSize: 12,
                      fontFamily: 'Arial',
                      color: Colors.grey,
                      decoration: TextDecoration.lineThrough,
                    ),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    "$discount% OFF",
                    style: const TextStyle(
                      fontSize: 12,
                      color: Colors.red,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ],
          ),
          SizedBox(width: 12,),
          Expanded(
            child: Row(
              children: [
                TouchableOpacity(
                  child: Image.asset(
                    addImage,
                    width: 21,
                    height: 21,
                    fit: BoxFit.scaleDown,
                  ),
                ),
                SizedBox(width: 8,),
                Text("$quantity"),
                SizedBox(width: 8,),
                TouchableOpacity(
                  child: Image.asset(
                    subtractImage,
                    width: 21,
                    height: 21,
                    fit: BoxFit.scaleDown,
                  ),
                ),
                SizedBox(width: 8,),

                TouchableOpacity(
                  child: Image.asset(
                    deleteImage,
                    width: 21,
                    height: 21,
                    fit: BoxFit.scaleDown,
                  ),
                ),

              ],
            ),
          ),
        ],
      ),
    );
  }
}
