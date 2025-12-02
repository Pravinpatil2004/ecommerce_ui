import 'package:ecommerce_ui/screens/home/widgets/item_banner.dart';
import 'package:ecommerce_ui/screens/home/widgets/item_category.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<String> banners = ['banner1.jpg', 'banner2.jpg', 'banner2.jpg'];
  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const Padding(
          padding: EdgeInsets.all(8),
          child: Image(
            image: AssetImage('assets/images/logo.png'),
            fit: BoxFit.contain,
          ),
        ),
        title: const Text('E-Commerce Platform'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 10),
            child: Badge(
              label: const Text('10'),
              child: const Icon(CupertinoIcons.bell, size: 28),
            ),
          ),
        ],
      ),
      body: ListView(
        children: [
          const Card(
            margin: EdgeInsets.all(15),
            color: Colors.white,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 8),
              child: TextField(
                decoration: InputDecoration(
                  prefixIcon: Icon(CupertinoIcons.search),
                  hintText: 'search',
                  contentPadding: EdgeInsets.all(15),
                  suffixIcon: Icon(Icons.filter_list),
                  border: InputBorder.none,
                ),
              ),
            ),
          ),

          // Banner PageView
          SizedBox(
            height: 150,
            width: double.infinity,
            child: PageView.builder(
              itemCount: banners.length,
              onPageChanged: (value) {
                setState(() {
                  currentIndex = value;
                });
              },
              itemBuilder: (context, index) {
                final banner = banners[index];
                return ItemBanner(image: banner);
              },
            ),
          ),

          // Indicator row
          SizedBox(
            height: 30,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                for (int index = 0; index < banners.length; index++) ...[
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    height: currentIndex == index ? 15 : 8,
                    width: currentIndex == index ? 15 : 8,
                    margin: const EdgeInsets.symmetric(horizontal: 6),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: currentIndex == index
                          ? Colors.grey.shade700
                          : Colors.grey.shade400,
                    ),
                  ),
                ],
              ],
            ),
          ),

          // Categories header
          const ListTile(
            title: Text(
              'Categories',
              style: TextStyle(
                color: Color.fromARGB(255, 78, 67, 34),
                fontSize: 20,
              ),
            ),
            trailing: Text(
              'Show All',
              style: TextStyle(
                color: Color.fromARGB(255, 78, 67, 34),
                fontSize: 20,
              ),
            ),
          ),

          // Categories list (horizontal)
          SizedBox(
            height: 100,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: const [
                ItemCategory(
                  title: 'baby',
                  image: 'baby.png',
                  color: Colors.orange,
                ),
                ItemCategory(
                  title: 'beauty',
                  image: 'beauty.png',
                  color: Colors.pinkAccent,
                ),
                ItemCategory(
                  title: 'electronics',
                  image: 'electronics.png',
                  color: Colors.brown,
                ),
                ItemCategory(
                  title: 'kitchen',
                  image: 'kitchen.png',
                  color: Colors.orange,
                ),
                ItemCategory(
                  title: 'medicine',
                  image: 'medicine.png',
                  color: Color.fromARGB(255, 233, 145, 14),
                ),
                ItemCategory(
                  title: 'baby',
                  image: 'baby.png',
                  color: Colors.orange,
                ),
                ItemCategory(
                  title: 'beauty',
                  image: 'beauty.png',
                  color: Colors.pinkAccent,
                ),
                ItemCategory(
                  title: 'electronics',
                  image: 'electronics.png',
                  color: Colors.brown,
                ),
                ItemCategory(
                  title: 'kitchen',
                  image: 'kitchen.png',
                  color: Colors.orange,
                ),
              ],
            ),
          ),

          // Products header
          const ListTile(
            title: Text('Products'),
            trailing: Text(
              'show all',
              style: TextStyle(color: Colors.indigo, fontSize: 18),
            ),
          ),

          // Product grid with rounded image corners
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            mainAxisSpacing: 8,
            crossAxisSpacing: 8,
            childAspectRatio: 0.81, // tweak if cards feel too tall/short
            children: [
              // Product 1
              Padding(
                padding: const EdgeInsets.all(4.0),
                child: Card(
                  clipBehavior: Clip.antiAlias,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Rounded image area
                      AspectRatio(
                        aspectRatio: 1.2,
                        child: Image.asset(
                          'assets/images/camera.jpg',
                          fit: BoxFit.cover,
                          width: double.infinity,
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 8),
                        child: Text(
                          'Professional DSLR for photography',
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(fontSize: 14),
                        ),
                      ),
                      const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                        child: Text('Rs. 30000',
                            style: TextStyle(fontWeight: FontWeight.w600)),
                      ),
                    ],
                  ),
                ),
              ),

              // Product 2
              Padding(
                padding: const EdgeInsets.all(4.0),
                child: Card(
                  clipBehavior: Clip.antiAlias,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AspectRatio(
                        aspectRatio: 1.2,
                        child: Image.asset(
                          'assets/images/medical.jpg',
                          fit: BoxFit.cover,
                          width: double.infinity,
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 8),
                        child: Text(
                          'Paracetamol Tablets',
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(fontSize: 14),
                        ),
                      ),
                      const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                        child:
                            Text('Rs. 30', style: TextStyle(fontWeight: FontWeight.w600)),
                      ),
                    ],
                  ),
                ),
              ),

              // Product 3
              Padding(
                padding: const EdgeInsets.all(4.0),
                child: Card(
                  clipBehavior: Clip.antiAlias,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AspectRatio(
                        aspectRatio: 1.2,
                        child: Image.asset(
                          'assets/images/beauty.jpg',
                          fit: BoxFit.cover,
                          width: double.infinity,
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 8),
                        child: Text(
                          'Golden lipstick with pink shade',
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(fontSize: 14),
                        ),
                      ),
                      const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                        child: Text('Rs. 300', style: TextStyle(fontWeight: FontWeight.w600)),
                      ),
                    ],
                  ),
                ),
              ),

              // Product 4
              Padding(
                padding: const EdgeInsets.all(4.0),
                child: Card(
                  clipBehavior: Clip.antiAlias,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AspectRatio(
                        aspectRatio: 1.2,
                        child: Image.asset(
                          'assets/images/iphone.jpg',
                          fit: BoxFit.cover,
                          width: double.infinity,
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 8),
                        child: Text(
                          'iPhone 15 Pro Max',
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(fontSize: 14),
                        ),
                      ),
                      const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                        child: Text('Rs. 99999',
                            style: TextStyle(fontWeight: FontWeight.w600)),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
