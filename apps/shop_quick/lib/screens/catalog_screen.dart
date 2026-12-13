import 'package:material_ui/material_ui.dart';

class CatalogItem {
  const CatalogItem({
    required this.id,
    required this.name,
    required this.price,
    required this.inStock,
  });

  final String id;
  final String name;
  final double price;
  final bool inStock;
}

class CatalogScreen extends StatefulWidget {
  const CatalogScreen({super.key});

  @override
  State<CatalogScreen> createState() => _CatalogScreenState();
}

class _CatalogScreenState extends State<CatalogScreen> {
  static const List<CatalogItem> _items = <CatalogItem>[
    CatalogItem(id: 'p1', name: 'Canvas Backpack', price: 48.00, inStock: true),
    CatalogItem(id: 'p2', name: 'Insulated Bottle', price: 24.50, inStock: true),
    CatalogItem(id: 'p3', name: 'Trail Headlamp', price: 32.00, inStock: false),
  ];

  final Map<String, int> _quantities = <String, int>{'p1': 1, 'p2': 0, 'p3': 0};
  final Set<String> _favorites = <String>{};

  void _updateQuantity(String id, int delta) {
    setState(() {
      final next = (_quantities[id] ?? 0) + delta;
      _quantities[id] = next < 0 ? 0 : next;
    });
  }

  void _toggleFavorite(String id) {
    setState(() {
      if (_favorites.contains(id)) {
        _favorites.remove(id);
      } else {
        _favorites.add(id);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final totalCount = _quantities.values.fold<int>(0, (int a, int b) => a + b);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Catalog'),
        actions: <Widget>[
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.shopping_cart),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        children: <Widget>[
          Container(
            width: double.infinity,
            color: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: SizedBox(
              height: 16,
              child: Text(
                'Items in cart: $totalCount — Free shipping over \$50',
                overflow: TextOverflow.clip,
                style: const TextStyle(
                  fontSize: 12,
                  color: Color(0xFFCCCCCC),
                ),
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: _items.length,
              itemBuilder: (BuildContext context, int index) {
                final item = _items[index];
                final qty = _quantities[item.id] ?? 0;
                final isFav = _favorites.contains(item.id);

                return Container(
                  margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border.all(color: const Color(0xFFE0E0E0)),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    children: <Widget>[
                      Container(
                        width: 10,
                        height: 10,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: item.inStock ? Colors.green : Colors.red,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Text(
                              item.name,
                              style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              '\$${item.price.toStringAsFixed(2)}',
                              style: const TextStyle(
                                fontSize: 13,
                                color: Color(0xFFC8C8C8),
                              ),
                            ),
                          ],
                        ),
                      ),
                      GestureDetector(
                        onTap: () => _updateQuantity(item.id, -1),
                        child: Container(
                          width: 20,
                          height: 20,
                          alignment: Alignment.center,
                          color: const Color(0xFFEEEEEE),
                          child: const Icon(Icons.remove, size: 12),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                        child: Text('$qty'),
                      ),
                      GestureDetector(
                        onTap: () => _updateQuantity(item.id, 1),
                        child: Container(
                          width: 20,
                          height: 20,
                          alignment: Alignment.center,
                          color: const Color(0xFFEEEEEE),
                          child: const Icon(Icons.add, size: 12),
                        ),
                      ),
                      IconButton(
                        icon: Icon(
                          isFav ? Icons.favorite : Icons.favorite_border,
                        ),
                        onPressed: () => _toggleFavorite(item.id),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
