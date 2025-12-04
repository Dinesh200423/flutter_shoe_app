import 'package:flutter/material.dart';
import '../models/shoe.dart';

class ShoeTile extends StatelessWidget {
  final Shoe shoe;
  const ShoeTile({super.key, required this.shoe});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(left: 20),
      width: 220,
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // IMAGE FIXED HEIGHT
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: SizedBox(
              height: 160,   // prevents overflow
              width: double.infinity,
              child: Image.asset(
                shoe.imagepath,
                fit: BoxFit.cover,
              ),
            ),
          ),

          const SizedBox(height: 8),

          // DESCRIPTION (avoid overflow)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Text(
              shoe.description,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: Colors.black87,
              ),
            ),
          ),

          const SizedBox(height: 8),

          // NAME + PRICE + BUTTON ROW
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // NAME + PRICE
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      shoe.name,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(
                      "RS-${shoe.price}",
                      style: const TextStyle(
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),

                // ADD BUTTON
                GestureDetector(
  onTap: () {
    // ADD TO CART
   
    // SUCCESS MESSAGE
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Successfully added to cart!"),
        duration: Duration(seconds: 2),
      ),
    );
  },
  child: Container(
    padding: const EdgeInsets.all(12),
    decoration: const BoxDecoration(
      color: Colors.black,
      borderRadius: BorderRadius.only(
        topLeft: Radius.circular(12),
        bottomRight: Radius.circular(12),
      ),
    ),
    child: const Icon(Icons.add, color: Colors.white),
  ),
)
              ],
            ),
          ),

          const SizedBox(height: 12),
        ],
      ),
    );
  }
}
