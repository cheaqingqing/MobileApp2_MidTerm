import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:mid_term/state_module/product_model.dart';
import 'package:mid_term/state_module/product_service.dart';
import 'package:mid_term/state_module/grid_style_logic.dart';
import 'package:mid_term/state_module/theme_logic.dart';
import 'package:mid_term/state_module/detail_screen.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _searchCtrl = TextEditingController();
  Future<List<ProductModel>>? _futureResults;
  bool _gridStyle = true;

  void _onSearch(String query) {
    setState(() {
      _futureResults = ProductService().searchProducts(query.trim());
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDark = context.watch<ThemeLogic>().dark;
    _gridStyle = context.watch<GridstyleLogic>().gridStyle;

    const primaryColor = Color(0xFF2D91CA);

    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF1E1E1E) : const Color(0xFFFBFBFB),
      appBar: AppBar(
        backgroundColor: isDark ? const Color(0xFF1E1E1E) : Colors.white,
        title: Container(
          decoration: BoxDecoration(
            color: isDark ? Colors.grey[800] : Colors.grey[200],
            borderRadius: BorderRadius.circular(8),
          ),
          child: TextField(
            controller: _searchCtrl,
            style: TextStyle(color: isDark ? Colors.white : Colors.black),
            decoration: InputDecoration(
              prefixIcon: Icon(Icons.search, color: isDark ? Colors.white70 : Colors.black54),
              hintText: "Search products...",
              hintStyle: TextStyle(color: isDark ? Colors.white54 : Colors.black45),
              border: InputBorder.none,
            ),
            onSubmitted: _onSearch,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () => context.read<GridstyleLogic>().toggleStyle(),
            icon: Icon(
              _gridStyle ? Icons.list : Icons.grid_on,
              color: isDark ? Colors.white : primaryColor,
            ),
          ),
        ],
      ),
      body: _futureResults == null
          ? const Center(child: Text("Search for products"))
          : FutureBuilder<List<ProductModel>>(
              future: _futureResults,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator(color: Color(0xFF2D91CA)));
                }
                if (snapshot.hasError || !snapshot.hasData || snapshot.data!.isEmpty) {
                  return const Center(child: Text("No products found"));
                }

                final products = snapshot.data!;
                return _gridStyle
                    ? GridView.builder(
                        padding: const EdgeInsets.all(16),
                        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 15,
                          mainAxisSpacing: 15,
                          childAspectRatio: 0.72,
                        ),
                        itemCount: products.length,
                        itemBuilder: (context, index) {
                          final product = products[index];
                          return _buildProductCard(product, isDark);
                        },
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.all(16),
                        itemCount: products.length,
                        itemBuilder: (context, index) {
                          final product = products[index];
                          return _buildProductTile(product, isDark);
                        },
                      );
              },
            ),
    );
  }

  Widget _buildProductCard(ProductModel product, bool isDark) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => ProductDetailScreen(product: product)),
        );
      },
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        elevation: isDark ? 2 : 4,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
                child: Image.network(product.thumbnail, fit: BoxFit.cover, width: double.infinity),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(product.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: isDark ? Colors.white : Colors.black,
                  )),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Text("\$${product.price}",
                  style: const TextStyle(color: Colors.green, fontWeight: FontWeight.w600)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProductTile(ProductModel product, bool isDark) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Image.network(product.thumbnail, width: 50, fit: BoxFit.cover),
        ),
        title: Text(product.title,
            style: TextStyle(color: isDark ? Colors.white : Colors.black)),
        subtitle: Text("\$${product.price}",
            style: const TextStyle(color: Colors.green)),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => ProductDetailScreen(product: product)),
          );
        },
      ),
    );
  }
}
