import 'package:flutter/material.dart';
import 'package:mid_term/state_module/product_model.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:cached_network_image/cached_network_image.dart';

class ProductDetailScreen extends StatelessWidget {
  final ProductModel product;
  const ProductDetailScreen({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(product.title)),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSlideshow(product.images),
            const SizedBox(height: 16),
            _buildInfoCard(
              icon: Icons.description,
              title: product.description,
            ),
            _buildInfoCard(
              icon: Icons.category,
              title: "Category: ${product.category}",
            ),
            _buildInfoCard(
              icon: Icons.star,
              title: "Rating: ${product.rating}",
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoCard({required IconData icon, required String title}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: ListTile(
          leading: Icon(icon, color: Colors.blueAccent),
          title: Text(title),
        ),
      ),
    );
  }

  Widget _buildSlideshow(List<String> images) {
    return CarouselSlider.builder(
      itemCount: images.length,
      options: CarouselOptions(
        aspectRatio: 4 / 3,
        viewportFraction: 0.8,
        enlargeCenterPage: true,
      ),
      itemBuilder: (context, index, viewIndex) {
        final imgUrl = images[index];
        return Padding(
          padding: const EdgeInsets.all(8.0),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: CachedNetworkImage(
              imageUrl: imgUrl,
              placeholder: (context, url) =>
                  Container(color: Colors.grey.shade300),
              errorWidget: (context, url, error) =>
                  Container(color: Colors.grey.shade800),
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
        );
      },
    );
  }
}
