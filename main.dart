import 'package:flutter/material.dart';

void main() => runApp(const NoorAlIslamApp());

const gold = Color(0xFFE2BD68);
const dark = Color(0xFF10100E);
const panel = Color(0xFF211D15);

class NoorAlIslamApp extends StatelessWidget {
  const NoorAlIslamApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Noor Al Islam',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: dark,
        colorScheme: ColorScheme.fromSeed(
          seedColor: gold,
          brightness: Brightness.dark,
          surface: panel,
        ),
        useMaterial3: true,
        fontFamily: 'Roboto',
      ),
      home: const MainShell(),
    );
  }
}

class MainShell extends StatefulWidget {
  const MainShell({super.key});
  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int selected = 0;
  final pages = const [
    HomePage(),
    QuranPage(),
    TasbihPage(),
    QiblaPage(),
    SettingsPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(child: pages[selected]),
      bottomNavigationBar: NavigationBar(
        backgroundColor: const Color(0xFF17150F),
        indicatorColor: gold.withOpacity(.16),
        selectedIndex: selected,
        onDestinationSelected: (i) => setState(() => selected = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home, color: gold), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.menu_book_outlined), selectedIcon: Icon(Icons.menu_book, color: gold), label: 'Quran'),
          NavigationDestination(icon: Icon(Icons.fingerprint), selectedIcon: Icon(Icons.fingerprint, color: gold), label: 'Tasbih'),
          NavigationDestination(icon: Icon(Icons.explore_outlined), selectedIcon: Icon(Icons.explore, color: gold), label: 'Qibla'),
          NavigationDestination(icon: Icon(Icons.settings_outlined), selectedIcon: Icon(Icons.settings, color: gold), label: 'Settings'),
        ],
      ),
    );
  }
}

class PageHeading extends StatelessWidget {
  final String title;
  final String subtitle;
  const PageHeading(this.title, this.subtitle, {super.key});
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(20, 18, 20, 14),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(title, style: const TextStyle(color: gold, fontSize: 26, fontWeight: FontWeight.bold)),
      const SizedBox(height: 4),
      Text(subtitle, style: TextStyle(color: Colors.white.withOpacity(.62))),
    ]),
  );
}

class GoldCard extends StatelessWidget {
  final Widget child;
  const GoldCard({required this.child, super.key});
  @override
  Widget build(BuildContext context) => Container(
    width: double.infinity,
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: panel,
      borderRadius: BorderRadius.circular(18),
      border: Border.all(color: gold.withOpacity(.42)),
    ),
    child: child,
  );
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final items = [
      ('আল-কুরআন', 'Al Quran', Icons.menu_book),
      ('নামাজের সময়', 'Prayer Times', Icons.access_time),
      ('দোয়া ও হাদিস', 'Dua & Hadith', Icons.volunteer_activism),
      ('ডিজিটাল তাসবিহ', 'Digital Tasbih', Icons.fingerprint),
      ('কিবলা কম্পাস', 'Qibla Compass', Icons.explore),
      ('ইসলামিক ক্যালেন্ডার', 'Hijri Calendar', Icons.calendar_month),
      ('রমজানের সময়সূচি', 'Ramadan Schedule', Icons.nights_stay),
      ('দৈনিক নোটিফিকেশন', 'Daily Reminder', Icons.notifications),
    ];
    return ListView(padding: const EdgeInsets.all(18), children: [
      Row(children: [
        Container(
          height: 54, width: 54,
          decoration: BoxDecoration(color: panel, borderRadius: BorderRadius.circular(16), border: Border.all(color: gold)),
          child: const Icon(Icons.menu_book, color: gold, size: 30),
        ),
        const SizedBox(width: 12),
        const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('نور الإسلام', style: TextStyle(color: gold, fontSize: 17)),
          Text('Noor Al Islam', style: TextStyle(color: gold, fontSize: 23, fontWeight: FontWeight.bold)),
          Text('Your Daily Islamic Companion', style: TextStyle(color: Colors.white60, fontSize: 11)),
        ])),
        const Icon(Icons.notifications_none, color: gold),
      ]),
      const SizedBox(height: 22),
      GoldCard(child: Column(children: const [
        Text('আজকের স্মরণ', style: TextStyle(color: gold, fontWeight: FontWeight.w600)),
        SizedBox(height: 12),
        Text('بِسْمِ اللَّهِ الرَّحْمَٰنِ الرَّحِيمِ', textAlign: TextAlign.center, style: TextStyle(fontSize: 22, color: gold)),
        SizedBox(height: 8),
        Text('পরম করুণাময়, অসীম দয়ালু আল্লাহর নামে।', textAlign: TextAlign.center),
      ])),
      const SizedBox(height: 20),
      const Text('আপনার ইসলামিক সঙ্গী', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
      const SizedBox(height: 12),
      GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: items.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, mainAxisSpacing: 10, crossAxisSpacing: 10, childAspectRatio: 1.55),
        itemBuilder: (context, i) => GoldCard(child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(items[i].$3, color: gold, size: 27),
            const SizedBox(height: 8),
            Text(items[i].$1, textAlign: TextAlign.center, style: const TextStyle(fontWeight: FontWeight.w600)),
            Text(items[i].$2, textAlign: TextAlign.center, style: const TextStyle(color: Colors.white54, fontSize: 11)),
          ],
        )),
      ),
      const SizedBox(height: 14),
      const Text('নোট: নামাজের সময়, কিবলা দিক ও হিজরি তারিখের লাইভ হিসাব পরবর্তী ধাপে যুক্ত করতে হবে।', style: TextStyle(color: Colors.white54, fontSize: 12)),
    ]);
  }
}

class QuranPage extends StatelessWidget {
  const QuranPage({super.key});
  @override
  Widget build(BuildContext context) => ListView(padding: EdgeInsets.zero, children: [
    const PageHeading('আল-কুরআন', 'Al Quran • القرآن الكريم'),
    const GoldCard(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text('কুরআন পাঠ', style: TextStyle(color: gold, fontSize: 19, fontWeight: FontWeight.bold)),
      SizedBox(height: 8),
      Text('এখানে সূরা তালিকা, আরবি আয়াত, বাংলা অনুবাদ, উচ্চারণ ও অডিও যুক্ত হবে।'),
      SizedBox(height: 10),
      Text('ডেমো: সূরা আল-ফাতিহা', style: TextStyle(color: gold)),
      SizedBox(height: 10),
      Text('بِسْمِ اللَّهِ الرَّحْمَٰنِ الرَّحِيمِ', textAlign: TextAlign.right, style: TextStyle(fontSize: 24)),
      Text('পরম করুণাময়, অসীম দয়ালু আল্লাহর নামে।'),
    ])),
    const Padding(padding: EdgeInsets.all(18), child: Text('গুরুত্বপূর্ণ: প্রকাশের আগে নির্ভরযোগ্য কুরআন ডেটাসেট ও অনুবাদ যাচাই করে সংযুক্ত করতে হবে.', style: TextStyle(color: Colors.white54))),
  ]);
}

class TasbihPage extends StatefulWidget {
  const TasbihPage({super.key});
  @override
  State<TasbihPage> createState() => _TasbihPageState();
}
class _TasbihPageState extends State<TasbihPage> {
  int count = 0;
  @override
  Widget build(BuildContext context) => Column(children: [
    const PageHeading('ডিজিটাল তাসবিহ', 'Digital Tasbih • التسبيح'),
    const Spacer(),
    const Text('سُبْحَانَ اللَّهِ', style: TextStyle(color: gold, fontSize: 30)),
    const SizedBox(height: 10),
    const Text('সুবহানাল্লাহ', style: TextStyle(fontSize: 20)),
    const SizedBox(height: 24),
    GestureDetector(
      onTap: () => setState(() => count++),
      child: Container(
        height: 220, width: 220,
        decoration: BoxDecoration(shape: BoxShape.circle, color: panel, border: Border.all(color: gold, width: 4), boxShadow: [BoxShadow(color: gold.withOpacity(.12), blurRadius: 25)]),
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          Text('$count', style: const TextStyle(color: gold, fontSize: 58, fontWeight: FontWeight.bold)),
          const Text('বার', style: TextStyle(color: Colors.white70)),
          const SizedBox(height: 8),
          const Text('ট্যাপ করুন', style: TextStyle(color: gold)),
        ]),
      ),
    ),
    const SizedBox(height: 20),
    OutlinedButton.icon(
      style: OutlinedButton.styleFrom(foregroundColor: gold, side: const BorderSide(color: gold)),
      onPressed: () => setState(() => count = 0),
      icon: const Icon(Icons.refresh), label: const Text('রিসেট করুন'),
    ),
    const Spacer(),
  ]);
}

class QiblaPage extends StatelessWidget {
  const QiblaPage({super.key});
  @override
  Widget build(BuildContext context) => ListView(padding: const EdgeInsets.all(18), children: [
    const PageHeading('কিবলা কম্পাস', 'Qibla Compass • اتجاه القبلة'),
    const GoldCard(child: Column(children: [
      Icon(Icons.explore, color: gold, size: 100),
      SizedBox(height: 12),
      Text('কিবলার দিক নির্দেশনা', style: TextStyle(color: gold, fontSize: 19)),
      SizedBox(height: 8),
      Text('এটি এখন ডেমো স্ক্রিন। সঠিক কিবলা দিক দেখাতে ডিভাইসের অবস্থান ও কম্পাস সেন্সর যুক্ত করতে হবে।', textAlign: TextAlign.center),
    ])),
    const SizedBox(height: 14),
    const Text('ফোনটি সমতল রাখুন এবং কম্পাস ক্যালিব্রেট করুন—লাইভ ফিচার যুক্ত হওয়ার পর নির্দেশনা দেখানো হবে.', style: TextStyle(color: Colors.white54)),
  ]);
}

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});
  @override
  State<SettingsPage> createState() => _SettingsPageState();
}
class _SettingsPageState extends State<SettingsPage> {
  String language = 'বাংলা';
  bool reminders = true;
  @override
  Widget build(BuildContext context) => ListView(padding: const EdgeInsets.all(18), children: [
    const PageHeading('সেটিংস', 'Settings • الإعدادات'),
    GoldCard(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const Text('ভাষা / Language', style: TextStyle(color: gold, fontSize: 18)),
      const SizedBox(height: 10),
      DropdownButtonFormField<String>(
        value: language,
        dropdownColor: panel,
        items: ['বাংলা', 'العربية', 'English'].map((v) => DropdownMenuItem(value: v, child: Text(v))).toList(),
        onChanged: (v) => setState(() => language = v ?? 'বাংলা'),
      ),
      const SizedBox(height: 16),
      SwitchListTile(
        contentPadding: EdgeInsets.zero,
        activeColor: gold,
        title: const Text('দৈনিক রিমাইন্ডার'),
        subtitle: const Text('Daily Islamic reminders'),
        value: reminders,
        onChanged: (v) => setState(() => reminders = v),
      ),
    ])),
    const SizedBox(height: 16),
    const Text('Noor Al Islam • Version 0.1.0', textAlign: TextAlign.center, style: TextStyle(color: Colors.white54)),
  ]);
}
