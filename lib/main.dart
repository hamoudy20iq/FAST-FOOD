import 'package:flutter/material.dart';

void main() => runApp(const FastFoodApp());

const brand = Color(0xFFE94B35);
const ink = Color(0xFF202124);
const muted = Color(0xFF777B83);
const canvas = Color(0xFFF7F7F8);

class FastFoodApp extends StatefulWidget {
  const FastFoodApp({super.key});

  @override
  State<FastFoodApp> createState() => _FastFoodAppState();
}

class _FastFoodAppState extends State<FastFoodApp> {
  int _tab = 0;
  final Map<String, int> _cart = {};

  final List<FoodItem> _foods = const [
    FoodItem(name: 'برغر كلاسيك', restaurant: 'برغر هاوس', price: 6500, emoji: '🍔', category: 'برغر'),
    FoodItem(name: 'بيتزا مارجريتا', restaurant: 'بيتزا روما', price: 9000, emoji: '🍕', category: 'بيتزا'),
    FoodItem(name: 'وجبة دجاج مقرمش', restaurant: 'تشيكن فاكتوري', price: 8000, emoji: '🍗', category: 'دجاج'),
    FoodItem(name: 'شاورما دجاج', restaurant: 'شاورما الشام', price: 5000, emoji: '🌯', category: 'شاورما'),
    FoodItem(name: 'بطاطا مقلية', restaurant: 'فرايز', price: 2500, emoji: '🍟', category: 'إضافات'),
    FoodItem(name: 'عصير برتقال', restaurant: 'فريش', price: 3000, emoji: '🥤', category: 'مشروبات'),
  ];

  int get _cartCount => _cart.values.fold(0, (sum, value) => sum + value);
  int get _total => _foods.fold(0, (sum, item) => sum + item.price * (_cart[item.name] ?? 0));

  void _add(FoodItem item) {
    setState(() => _cart[item.name] = (_cart[item.name] ?? 0) + 1);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('تمت إضافة ${item.name} إلى السلة'), duration: const Duration(seconds: 1)),
    );
  }

  void _changeQty(FoodItem item, int delta) {
    setState(() {
      final next = (_cart[item.name] ?? 0) + delta;
      if (next <= 0) {
        _cart.remove(item.name);
      } else {
        _cart[item.name] = next;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      _HomePage(foods: _foods, onAdd: _add, onOpenCart: () => setState(() => _tab = 1)),
      _CartPage(foods: _foods, cart: _cart, total: _total, onChange: _changeQty),
      const _ProfilePage(),
    ];
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'FAST FOOD',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: canvas,
        colorScheme: ColorScheme.fromSeed(seedColor: brand, primary: brand, surface: Colors.white),
        fontFamily: 'Roboto',
        appBarTheme: const AppBarTheme(backgroundColor: canvas, foregroundColor: ink, centerTitle: false),
      ),
      builder: (context, child) => Directionality(textDirection: TextDirection.rtl, child: child!),
      home: Scaffold(
        body: SafeArea(child: IndexedStack(index: _tab, children: pages)),
        bottomNavigationBar: NavigationBar(
          selectedIndex: _tab,
          onDestinationSelected: (value) => setState(() => _tab = value),
          backgroundColor: Colors.white,
          indicatorColor: brand.withValues(alpha: .12),
          destinations: [
            const NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'الرئيسية'),
            NavigationDestination(
              icon: Badge(isLabelVisible: _cartCount > 0, label: Text('$_cartCount'), child: const Icon(Icons.shopping_bag_outlined)),
              selectedIcon: const Icon(Icons.shopping_bag),
              label: 'السلة',
            ),
            const NavigationDestination(icon: Icon(Icons.person_outline), selectedIcon: Icon(Icons.person), label: 'حسابي'),
          ],
        ),
      ),
    );
  }
}

class FoodItem {
  final String name;
  final String restaurant;
  final int price;
  final String emoji;
  final String category;
  const FoodItem({required this.name, required this.restaurant, required this.price, required this.emoji, required this.category});
}

class _HomePage extends StatelessWidget {
  final List<FoodItem> foods;
  final ValueChanged<FoodItem> onAdd;
  final VoidCallback onOpenCart;
  const _HomePage({required this.foods, required this.onAdd, required this.onOpenCart});

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 18, 20, 8),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(children: [
                Container(width: 44, height: 44, decoration: BoxDecoration(color: brand.withValues(alpha: .1), borderRadius: BorderRadius.circular(14)), child: const Icon(Icons.delivery_dining, color: brand, size: 28)),
                const SizedBox(width: 10),
                const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text('FAST FOOD', style: TextStyle(fontSize: 19, fontWeight: FontWeight.w900, letterSpacing: .5)),
                  Text('أهلاً بك! شنو تشتهي اليوم؟', style: TextStyle(color: muted, fontSize: 12)),
                ])),
                IconButton(onPressed: onOpenCart, icon: const Icon(Icons.shopping_bag_outlined)),
              ]),
              const SizedBox(height: 22),
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(colors: [Color(0xFFEF654D), Color(0xFFD9362D)], begin: Alignment.topRight, end: Alignment.bottomLeft),
                  borderRadius: BorderRadius.circular(22),
                ),
                child: Row(children: [
                  const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text('جوعان؟', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
                    SizedBox(height: 5),
                    Text('وجبتك المفضلة توصلك لباب البيت', style: TextStyle(color: Colors.white, fontSize: 13)),
                  ])),
                  const Text('🍔', style: TextStyle(fontSize: 54)),
                ]),
              ),
              const SizedBox(height: 22),
              const Text('التصنيفات', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              SizedBox(height: 92, child: ListView(
                scrollDirection: Axis.horizontal,
                children: const [
                  _CategoryChip(label: 'الكل', emoji: '🍽️'),
                  _CategoryChip(label: 'برغر', emoji: '🍔'),
                  _CategoryChip(label: 'بيتزا', emoji: '🍕'),
                  _CategoryChip(label: 'دجاج', emoji: '🍗'),
                  _CategoryChip(label: 'شاورما', emoji: '🌯'),
                  _CategoryChip(label: 'مشروبات', emoji: '🥤'),
                ],
              )),
              const SizedBox(height: 12),
              const Text('الأكثر طلباً', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 4),
            ]),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
          sliver: SliverGrid(
            delegate: SliverChildBuilderDelegate(
              (context, index) => _FoodCard(item: foods[index], onAdd: () => onAdd(foods[index])),
              childCount: foods.length,
            ),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, mainAxisSpacing: 12, crossAxisSpacing: 12, childAspectRatio: .79),
          ),
        ),
      ],
    );
  }
}

class _CategoryChip extends StatelessWidget {
  final String label;
  final String emoji;
  const _CategoryChip({required this.label, required this.emoji});
  @override
  Widget build(BuildContext context) => Container(
    width: 76, margin: const EdgeInsets.only(left: 10),
    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: const Color(0xFFEEEEF0))),
    child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
      Text(emoji, style: const TextStyle(fontSize: 27)),
      const SizedBox(height: 5),
      Text(label, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600)),
    ]),
  );
}

class _FoodCard extends StatelessWidget {
  final FoodItem item;
  final VoidCallback onAdd;
  const _FoodCard({required this.item, required this.onAdd});
  @override
  Widget build(BuildContext context) => Container(
    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18), border: Border.all(color: const Color(0xFFF0F0F1))),
    child: Padding(padding: const EdgeInsets.all(11), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Expanded(child: Container(
        width: double.infinity, decoration: BoxDecoration(color: const Color(0xFFFFF2EF), borderRadius: BorderRadius.circular(14)),
        child: Center(child: Text(item.emoji, style: const TextStyle(fontSize: 58))),
      )),
      const SizedBox(height: 9),
      Text(item.name, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
      const SizedBox(height: 3),
      Text(item.restaurant, style: const TextStyle(color: muted, fontSize: 11)),
      const SizedBox(height: 8),
      Row(children: [
        Expanded(child: Text('${item.price} د.ع', style: const TextStyle(color: brand, fontWeight: FontWeight.w900, fontSize: 13))),
        InkWell(onTap: onAdd, borderRadius: BorderRadius.circular(11), child: Container(padding: const EdgeInsets.all(8), decoration: BoxDecoration(color: brand, borderRadius: BorderRadius.circular(11)), child: const Icon(Icons.add, color: Colors.white, size: 18))),
      ]),
    ])),
  );
}

class _CartPage extends StatelessWidget {
  final List<FoodItem> foods;
  final Map<String, int> cart;
  final int total;
  final void Function(FoodItem, int) onChange;
  const _CartPage({required this.foods, required this.cart, required this.total, required this.onChange});

  @override
  Widget build(BuildContext context) {
    final selected = foods.where((item) => (cart[item.name] ?? 0) > 0).toList();
    return Padding(padding: const EdgeInsets.all(20), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const SizedBox(height: 12),
      const Text('سلة مشترياتك', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900)),
      const SizedBox(height: 5),
      const Text('راجع طلبك قبل إكمال العملية', style: TextStyle(color: muted)),
      const SizedBox(height: 20),
      if (selected.isEmpty) const Expanded(child: Center(child: Column(mainAxisSize: MainAxisSize.min, children: [
        Text('🛍️', style: TextStyle(fontSize: 62)),
        SizedBox(height: 12),
        Text('السلة فارغة حالياً', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17)),
        Text('أضف وجبتك المفضلة من الرئيسية', style: TextStyle(color: muted)),
      ]))) else ...[
        Expanded(child: ListView.separated(
          itemCount: selected.length,
          separatorBuilder: (_, __) => const SizedBox(height: 10),
          itemBuilder: (context, index) {
            final item = selected[index];
            final qty = cart[item.name] ?? 0;
            return Container(padding: const EdgeInsets.all(12), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)), child: Row(children: [
              Text(item.emoji, style: const TextStyle(fontSize: 34)),
              const SizedBox(width: 12),
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(item.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                Text('${item.price} د.ع', style: const TextStyle(color: muted, fontSize: 12)),
              ])),
              IconButton(onPressed: () => onChange(item, -1), icon: const Icon(Icons.remove_circle_outline)),
              Text('$qty', style: const TextStyle(fontWeight: FontWeight.bold)),
              IconButton(onPressed: () => onChange(item, 1), icon: const Icon(Icons.add_circle, color: brand)),
            ]));
          },
        )),
        Container(padding: const EdgeInsets.all(16), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18)), child: Column(children: [
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [const Text('المجموع'), Text('$total د.ع', style: const TextStyle(fontWeight: FontWeight.bold))]),
          const SizedBox(height: 8),
          const Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text('التوصيل'), Text('يحدد لاحقاً')]),
          const Divider(height: 22),
          SizedBox(width: double.infinity, child: FilledButton(
            style: FilledButton.styleFrom(backgroundColor: brand, padding: const EdgeInsets.symmetric(vertical: 15)),
            onPressed: () => showDialog<void>(context: context, builder: (context) => AlertDialog(
              title: const Text('قريباً'),
              content: const Text('السلة تعمل محلياً في النسخة الأولية. سيتم ربط إتمام الطلب وقاعدة البيانات في المرحلة التالية.'),
              actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('حسناً'))],
            )),
            child: const Text('إكمال الطلب'),
          )),
        ])),
      ],
    ]));
  }
}

class _ProfilePage extends StatelessWidget {
  const _ProfilePage();
  @override
  Widget build(BuildContext context) => ListView(padding: const EdgeInsets.all(20), children: [
    const SizedBox(height: 16),
    const Text('حسابي', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900)),
    const SizedBox(height: 22),
    Container(padding: const EdgeInsets.all(20), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18)), child: const Column(children: [
      CircleAvatar(radius: 34, backgroundColor: Color(0xFFFFE9E4), child: Icon(Icons.person, color: brand, size: 36)),
      SizedBox(height: 10),
      Text('ضيفنا العزيز', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17)),
      Text('سجّل الدخول حتى تتابع طلباتك', style: TextStyle(color: muted, fontSize: 12)),
    ])),
    const SizedBox(height: 16),
    const _ProfileTile(icon: Icons.receipt_long_outlined, title: 'طلباتي'),
    const _ProfileTile(icon: Icons.location_on_outlined, title: 'عناويني'),
    const _ProfileTile(icon: Icons.support_agent, title: 'الدعم والمساعدة'),
    const _ProfileTile(icon: Icons.info_outline, title: 'عن FAST FOOD'),
  ]);
}

class _ProfileTile extends StatelessWidget {
  final IconData icon;
  final String title;
  const _ProfileTile({required this.icon, required this.title});
  @override
  Widget build(BuildContext context) => Container(
    margin: const EdgeInsets.only(bottom: 9),
    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14)),
    child: ListTile(leading: Icon(icon, color: brand), title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)), trailing: const Icon(Icons.chevron_left)),
  );
}
