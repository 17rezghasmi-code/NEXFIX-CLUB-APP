
import 'package:flutter/material.dart';

void main() => runApp(const NexfixClubApp());

class NexfixClubApp extends StatefulWidget {
  const NexfixClubApp({super.key});

  @override
  State<NexfixClubApp> createState() => _NexfixClubAppState();
}

class _NexfixClubAppState extends State<NexfixClubApp> {
  Locale _locale = const Locale('fa');
  bool _dark = true;
  bool get _fa => _locale.languageCode == 'fa';

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      locale: _locale,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF20A66A),
          brightness: _dark ? Brightness.dark : Brightness.light,
        ),
        scaffoldBackgroundColor:
            _dark ? const Color(0xFF101418) : null,
        appBarTheme: const AppBarTheme(centerTitle: true),
      ),
      home: Directionality(
        textDirection: _fa ? TextDirection.rtl : TextDirection.ltr,
        child: HomePage(
          fa: _fa,
          dark: _dark,
          onLanguage: (fa) =>
              setState(() => _locale = Locale(fa ? 'fa' : 'en')),
          onTheme: () => setState(() => _dark = !_dark),
        ),
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({
    super.key,
    required this.fa,
    required this.dark,
    required this.onLanguage,
    required this.onTheme,
  });

  final bool fa;
  final bool dark;
  final ValueChanged<bool> onLanguage;
  final VoidCallback onTheme;

  String t(String faText, String enText) =>
      fa ? faText : enText;

  @override
  Widget build(BuildContext context) {
    final items = [
      (
        Icons.storefront_outlined,
        t('فروشگاه', 'Shop'),
        t('گوشی و لوازم جانبی', 'Phones & accessories')
      ),
      (
        Icons.build_outlined,
        t('ثبت درخواست تعمیر', 'Request a repair'),
        t('ثبت و پیگیری تعمیرات', 'Create and track repairs')
      ),
      (
        Icons.local_shipping_outlined,
        t('درخواست پیک', 'Pickup request'),
        t('دریافت و تحویل دستگاه', 'Device pickup and delivery')
      ),
      (
        Icons.card_giftcard_outlined,
        t('باشگاه مشتریان', 'Loyalty club'),
        t('امتیازها و کدهای تخفیف', 'Points and discount codes')
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'NEXFIX CLUB',
          style: TextStyle(
            fontWeight: FontWeight.w800,
            letterSpacing: 1.1,
          ),
        ),
        actions: [
          IconButton(
            tooltip: t('تغییر زبان', 'Change language'),
            onPressed: () => onLanguage(!fa),
            icon: const Icon(Icons.language),
          ),
          IconButton(
            tooltip: t('تم روشن/تاریک', 'Light/dark theme'),
            onPressed: onTheme,
            icon: Icon(
              dark
                  ? Icons.light_mode_outlined
                  : Icons.dark_mode_outlined,
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              gradient: const LinearGradient(
                colors: [
                  Color(0xFF116B4B),
                  Color(0xFF182B2A),
                ],
                begin: Alignment.topRight,
                end: Alignment.bottomLeft,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  t(
                    'خدمات موبایل،\nبا خیال راحت.',
                    'Mobile care,\nmade simple.',
                  ),
                  style: const TextStyle(
                    fontSize: 27,
                    height: 1.35,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  t(
                    'فروش، تعمیر و پشتیبانی در یک جا',
                    'Shopping, repairs and support in one place',
                  ),
                  style: const TextStyle(color: Colors.white70),
                ),
                const SizedBox(height: 18),
                FilledButton.tonal(
                  onPressed: () => _message(
                    context,
                    t(
                      'بخش ثبت تعمیر در نسخه نمایشی است.',
                      'Repair request is a demo in this starter.',
                    ),
                  ),
                  child: Text(t('شروع ثبت تعمیر', 'Start a repair')),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          Text(
            t('دسترسی سریع', 'Quick access'),
            style: Theme.of(context)
                .textTheme
                .titleLarge
                ?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          ...items.map(
            (item) => Card(
              margin: const EdgeInsets.only(bottom: 10),
              child: ListTile(
                leading: CircleAvatar(child: Icon(item.$1)),
                title: Text(
                  item.$2,
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                subtitle: Text(item.$3),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => _message(
                  context,
                  t(
                    'این بخش در نسخه اولیه نمایشی است و هنوز به سرور وصل نشده.',
                    'This section is a prototype and is not connected to a backend yet.',
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          OutlinedButton.icon(
            onPressed: () => _message(
              context,
              t(
                'ورود مدیریت در نسخه بعدی با احراز هویت امن اضافه می‌شود.',
                'Secure admin sign-in will be added in a later version.',
              ),
            ),
            icon: const Icon(Icons.admin_panel_settings_outlined),
            label: Text(t('ورود مدیر', 'Admin sign in')),
          ),
          const SizedBox(height: 18),
          Text(
            t(
              'نسخه نمایشی اولیه — پرداخت، پیامک، اعلان و همگام‌سازی هنوز فعال نیستند.',
              'Initial demo — payments, SMS, push notifications and cloud sync are not active yet.',
            ),
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ],
      ),
    );
  }

  void _message(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }
}
