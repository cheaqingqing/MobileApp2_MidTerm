import 'package:flutter/material.dart';
import 'package:mid_term/state_module/detail_screen.dart';
import 'package:mid_term/state_module/grid_style_logic.dart';
import 'package:mid_term/state_module/theme_logic.dart';
import 'package:mid_term/state_module/product_model.dart';
import 'package:mid_term/state_module/product_service.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with SingleTickerProviderStateMixin {
  final ProductService _service = ProductService();
  late TabController _tabController;

  late Future<List<ProductModel>> _smartphonesFuture;
  late Future<List<ProductModel>> _laptopsFuture;
  late Future<List<ProductModel>> _accessoriesFuture;

  bool _gridStyle = true;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _smartphonesFuture = _service.getByCategory("smartphones");
    _laptopsFuture = _service.getByCategory("laptops");
    _accessoriesFuture = _service.getByCategory("mobile-accessories");
  }

  @override
  Widget build(BuildContext context) {
    final isDark = context.watch<ThemeLogic>().dark;

    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF1E1E1E) : const Color(0xFFFBFBFB),
      appBar: _buildAppBar(),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildProductGrid(_smartphonesFuture, isDark),
          _buildProductGrid(_laptopsFuture, isDark),
          _buildProductGrid(_accessoriesFuture, isDark),
        ],
      ),
    );
  }

  AppBar _buildAppBar() {
    final isDark = context.watch<ThemeLogic>().dark;
    _gridStyle = context.watch<GridstyleLogic>().gridStyle;

    const primaryColor = Color(0xFF2D91CA);

    return AppBar(
      backgroundColor: isDark ? const Color(0xFF1E1E1E) : const Color(0xFFFBFBFB),
      elevation: 0,
      title: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: isDark ? const Color(0xFF1E1E1E) : Colors.white,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Image.asset(
              "assets/images/17UsL.png",
              width: 28,
              height: 28,
              fit: BoxFit.contain,
            ),
          ),
          const SizedBox(width: 8),
          Text(
            "TechStore",
            style: TextStyle(
              color: isDark ? Colors.white : primaryColor,
              fontWeight: FontWeight.bold,
              fontSize: 24,
            ),
          ),
        ],
      ),
      actions: [
        IconButton(
          onPressed: () => context.read<ThemeLogic>().toggleDark(),
          icon: Icon(
            isDark ? Icons.light_mode : Icons.dark_mode,
            color: isDark ? Colors.white : primaryColor,
          ),
        ),
        IconButton(
          onPressed: () => context.read<GridstyleLogic>().toggleStyle(),
          icon: Icon(
            _gridStyle ? Icons.list : Icons.grid_on,
            color: isDark ? Colors.white : primaryColor,
          ),
        ),
      ],
      bottom: TabBar(
          controller: _tabController,
          labelColor: const Color(0xFF2D91CA),
          unselectedLabelColor: isDark ? Colors.grey[400] : Colors.grey,
          tabs: const [
            Tab(icon: Icon(Icons.smartphone), text: "Smartphones"),
            Tab(icon: Icon(Icons.laptop), text: "Laptops"),
            Tab(icon: Icon(Icons.headphones), text: "Accessories"),
          ],
        ),
    );
  }

  Widget _buildProductGrid(Future<List<ProductModel>> future, bool isDark) {
  return FutureBuilder<List<ProductModel>>(
    future: future,
    builder: (context, snapshot) {
      if (snapshot.connectionState == ConnectionState.waiting) {
        return const Center(
          child: CircularProgressIndicator(color: Color(0xFF2D91CA)),
        );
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
          MaterialPageRoute(
            builder: (_) => ProductDetailScreen(product: product),
            ),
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
          MaterialPageRoute(
            builder: (_) => ProductDetailScreen(product: product),
          ),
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
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }
}
