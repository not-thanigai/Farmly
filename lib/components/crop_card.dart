import 'package:cached_network_image/cached_network_image.dart';
import 'package:farmly/models/crop.dart';
import 'package:flutter/material.dart';

class CropCard extends StatelessWidget {
  final Crop crop;

  CropCard({required this.crop});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Crop Image
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: CachedNetworkImage(
              imageUrl: crop.imageUrl,
              height: 120,
              width: 150,
              // width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 8.0, left: 8, right: 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Crop Name
                Text(
                  crop.name,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 4),
                // Price per Unit
                Text(
                  '₹${crop.pricePerUnit}/kg',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.green,
                  ),
                ),
                SizedBox(height: 4),
                // Stock Information
                crop.stock > 0
                    ? Padding(
                        padding: const EdgeInsets.only(bottom: 2.0),
                        child: Text(
                          '${crop.stock} in stock',
                          style: TextStyle(fontSize: 14, color: Colors.black54),
                        ),
                      )
                    : Container(
                        padding:
                            EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                        decoration: BoxDecoration(
                          color: Colors.red,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          'Out of Stock',
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                SizedBox(height: 4),
                // Farmer Name
                Text(
                  'Farmer: ${crop.farmerName}',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.black54,
                  ),
                ),
                SizedBox(height: 4),
                // Ratings
                Row(
                  children: List.generate(
                    5,
                    (index) => Icon(
                      Icons.star,
                      color: index < crop.rating ? Colors.orange : Colors.grey,
                      size: 16,
                    ),
                  ),
                ),
                SizedBox(height: 8),
                // Add to Cart Button
                // ElevatedButton(
                //   onPressed: crop.stock > 0 ? () {} : null,
                //   child: Text('Add to Cart'),
                // ),
                crop.stock > 0
                    ? Container(
                        width: 150,
                        height: 40,
                        // padding: EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.green),
                          color: Colors.green[400],
                          borderRadius: BorderRadius.all(Radius.circular(12)),
                        ),
                        child: Center(
                          child: Text(
                            'Add',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      )
                    : Container(
                        width: 150,
                        height: 40,
                        // padding: EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.grey),
                          color: Colors.grey[400],
                          borderRadius: BorderRadius.all(
                            Radius.circular(12),
                          ),
                        ),
                        child: Center(
                          child: Text(
                            'Add',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      )
              ],
            ),
          ),
        ],
      ),
    );
  }
}
