import 'package:flutter/material.dart';

// ─── App Root ──────────────────────────────────────────────────────────────
class MyAppDetails extends StatelessWidget {
  const MyAppDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Doações',
      debugShowCheckedModeBanner: false,
      theme: _buildTheme(Brightness.light),
      darkTheme: _buildTheme(Brightness.dark),
      themeMode: ThemeMode.system,
      home: const StoryDetailsScreen(),
    );
  }

  ThemeData _buildTheme(Brightness brightness) {
    final isDark = brightness == Brightness.dark;
    return ThemeData(
      brightness: brightness,
      scaffoldBackgroundColor:
      isDark ? const Color(0xFF10221F) : const Color(0xFFF6F8F8),
      colorScheme: ColorScheme.fromSeed(
        seedColor: const Color(0xFF2BEECD),
        brightness: brightness,
      ),
      fontFamily: 'Roboto',
      useMaterial3: true,
    );
  }
}

// ─── Constants ─────────────────────────────────────────────────────────────
const kPrimary = Color(0xFF2BEECD);
const kBgLight = Color(0xFFF6F8F8);
const kBgDark = Color(0xFF10221F);
const kCardDark = Color(0xFF1A3530);

// ─── Screen ────────────────────────────────────────────────────────────────
class StoryDetailsScreen extends StatefulWidget {
  const StoryDetailsScreen({super.key});

  @override
  State<StoryDetailsScreen> createState() => _StoryDetailsScreenState();
}

class _StoryDetailsScreenState extends State<StoryDetailsScreen> {
  bool _isFavorite = false;
  int _currentNavIndex = 0;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bg = isDark ? kBgDark : kBgLight;

    return Scaffold(
      backgroundColor: bg,
      body: Stack(
        children: [
          Column(
            children: [
              _AppBar(isDark: isDark),
              Expanded(
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.only(bottom: 100),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _HeroImage(),
                      _ProgressSection(
                        isDark: isDark,
                        isFavorite: _isFavorite,
                        onFavoriteTap: () =>
                            setState(() => _isFavorite = !_isFavorite),
                      ),
                      _AboutSection(isDark: isDark),
                      _UrgentNeedsSection(isDark: isDark),
                      _CommunitySection(isDark: isDark),
                    ],
                  ),
                ),
              ),
            ],
          ),
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: _BottomNav(
              isDark: isDark,
              currentIndex: _currentNavIndex,
              onTap: (i) => setState(() => _currentNavIndex = i),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── App Bar ───────────────────────────────────────────────────────────────
class _AppBar extends StatelessWidget {
  final bool isDark;
  const _AppBar({required this.isDark});

  @override
  Widget build(BuildContext context) {
    final textColor = isDark ? Colors.white : Colors.black87;
    return Container(
      padding: EdgeInsets.only(
        top: MediaQuery.of(context).padding.top + 4,
        left: 8,
        right: 8,
        bottom: 8,
      ),
      decoration: BoxDecoration(
        color: (isDark ? kBgDark : kBgLight).withOpacity(0.9),
        border: Border(
          bottom: BorderSide(color: kPrimary.withOpacity(0.1)),
        ),
      ),
      child: Row(
        children: [
          _NavIconButton(
            icon: Icons.arrow_back,
            color: textColor,
            onTap: () => Navigator.maybePop(context),
          ),
          Expanded(
            child: Text(
              'Detalhes da História',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: textColor,
              ),
            ),
          ),
          _NavIconButton(
            icon: Icons.share_outlined,
            color: textColor,
            onTap: () {},
          ),
        ],
      ),
    );
  }
}

class _NavIconButton extends StatelessWidget {
  final IconData icon;
  final Color color;
  final VoidCallback onTap;
  const _NavIconButton(
      {required this.icon, required this.color, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(999),
        onTap: onTap,
        child: Container(
          width: 40,
          height: 40,
          alignment: Alignment.center,
          child: Icon(icon, color: color, size: 22),
        ),
      ),
    );
  }
}

// ─── Hero Image ────────────────────────────────────────────────────────────
class _HeroImage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: SizedBox(
          width: double.infinity,
          height: 280,
          child: Stack(
            fit: StackFit.expand,
            children: [
              Image.network(
                'https://lh3.googleusercontent.com/aida-public/AB6AXuAmrDiPg_Uq6Ag2tQLXjjOr40KSDtX7hiky8yZ4ew9oye0RBNGShTl_OysryFpwH3uIUaTSM62wISbaNpU2xPEd86_84iuTmgfafjx1bjT2ovMiPp4zqDhvxKLOGX5LSB7UoU1zeyGWEB3377sT3-F4DnZoHFb-rkDlDuolxSzXoUKs0ppzCS0rrDYPnR_nLYkk8yTAosTpDI5cp7VP5Ro2F2z_Hry6Rb5FlR0ki9f-gAUwWDpDvRquLA8-YuGY6NXdQx1E2YPrmDpL',
                fit: BoxFit.cover,
                loadingBuilder: (context, child, progress) {
                  if (progress == null) return child;
                  return Container(
                    color: const Color(0xFF4A7A6E),
                    child: const Center(
                      child: CircularProgressIndicator(color: kPrimary),
                    ),
                  );
                },
                errorBuilder: (_, __, ___) =>
                    Container(color: const Color(0xFF4A7A6E)),
              ),
              Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Colors.transparent, Color(0x99000000)],
                  ),
                ),
              ),
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: kPrimary,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: const Text(
                          'URGENTE',
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                            color: kBgDark,
                            letterSpacing: 1.0,
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Ajude na Reconstrução da Escola Comunitária',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w800,
                          color: Colors.white,
                          height: 1.3,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ─── Progress Section ──────────────────────────────────────────────────────
class _ProgressSection extends StatelessWidget {
  final bool isDark;
  final bool isFavorite;
  final VoidCallback onFavoriteTap;
  const _ProgressSection({
    required this.isDark,
    required this.isFavorite,
    required this.onFavoriteTap,
  });

  @override
  Widget build(BuildContext context) {
    final cardColor = isDark ? kCardDark : Colors.white;
    final subtitleColor =
    isDark ? Colors.white60 : const Color(0xFF64748B);

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 4),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: cardColor,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: kPrimary.withOpacity(0.1)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'ARRECADADO',
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                          color: subtitleColor,
                          letterSpacing: 1.2,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'R\$ 13.000',
                        style: TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.w800,
                          color: isDark ? Colors.white : Colors.black87,
                        ),
                      ),
                    ],
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      'Meta: R\$ 20.000',
                      style:
                      TextStyle(fontSize: 12, color: subtitleColor),
                    ),
                    const SizedBox(height: 2),
                    const Text(
                      '65%',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: kPrimary,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 12),
            ClipRRect(
              borderRadius: BorderRadius.circular(999),
              child: LinearProgressIndicator(
                value: 0.65,
                minHeight: 10,
                backgroundColor: kPrimary.withOpacity(0.2),
                valueColor: const AlwaysStoppedAnimation<Color>(kPrimary),
              ),
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: SizedBox(
                    height: 50,
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: kPrimary,
                        foregroundColor: kBgDark,
                        elevation: 2,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: const Text(
                        'Doar Agora',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                SizedBox(
                  width: 50,
                  height: 50,
                  child: OutlinedButton(
                    onPressed: onFavoriteTap,
                    style: OutlinedButton.styleFrom(
                      padding: EdgeInsets.zero,
                      side: const BorderSide(color: kPrimary, width: 2),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: Icon(
                      isFavorite ? Icons.favorite : Icons.favorite_border,
                      color: kPrimary,
                      size: 22,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// ─── About Section ─────────────────────────────────────────────────────────
class _AboutSection extends StatelessWidget {
  final bool isDark;
  const _AboutSection({required this.isDark});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Sobre esta causa',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: isDark ? Colors.white : Colors.black87,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'A Escola Esperança foi severamente atingida pelas últimas chuvas. '
                'Precisamos reconstruir o telhado e as salas do maternal para que as '
                'crianças possam retornar às aulas em segurança o mais rápido possível.',
            style: TextStyle(
              fontSize: 14,
              height: 1.65,
              color:
              isDark ? const Color(0xFFCBD5E1) : const Color(0xFF475569),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Urgent Needs Section ──────────────────────────────────────────────────
class _NeedItem {
  final IconData icon;
  final String label;
  final String subtitle;
  const _NeedItem(
      {required this.icon, required this.label, required this.subtitle});
}

class _UrgentNeedsSection extends StatelessWidget {
  final bool isDark;
  const _UrgentNeedsSection({required this.isDark});

  static const _items = [
    _NeedItem(icon: Icons.roofing, label: 'Telhas', subtitle: '450 unidades'),
    _NeedItem(
        icon: Icons.format_paint, label: 'Pintura', subtitle: '20 galões'),
    _NeedItem(icon: Icons.chair, label: 'Móveis', subtitle: '30 carteiras'),
    _NeedItem(
        icon: Icons.volunteer_activism,
        label: 'Mão de obra',
        subtitle: 'Pedreiros/Pintores'),
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Necessidades Urgentes',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: isDark ? Colors.white : Colors.black87,
            ),
          ),
          const SizedBox(height: 12),
          GridView.count(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 2.8,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            children: _items
                .map((item) => _NeedCard(item: item, isDark: isDark))
                .toList(),
          ),
        ],
      ),
    );
  }
}

class _NeedCard extends StatelessWidget {
  final _NeedItem item;
  final bool isDark;
  const _NeedCard({required this.item, required this.isDark});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: isDark ? kCardDark : Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: kPrimary.withOpacity(0.1)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: kPrimary.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(item.icon, color: kPrimary, size: 20),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  item.label,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: isDark ? Colors.white : Colors.black87,
                  ),
                ),
                Text(
                  item.subtitle,
                  style: const TextStyle(
                      fontSize: 10, color: Color(0xFF94A3B8)),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Community Section ─────────────────────────────────────────────────────
class _CommunitySection extends StatelessWidget {
  final bool isDark;
  const _CommunitySection({required this.isDark});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Comunidade',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: isDark ? Colors.white : Colors.black87,
                ),
              ),
              const Text(
                'Ver todos (24)',
                style: TextStyle(
                    fontSize: 12,
                    color: kPrimary,
                    fontWeight: FontWeight.w500),
              ),
            ],
          ),
          const SizedBox(height: 16),
          _CommentItem(
            isDark: isDark,
            avatarUrl:
            'https://lh3.googleusercontent.com/aida-public/AB6AXuC30PPY13mVY53xS4I4OBnfl216rQsJW73QuSCwWHVO6kEixN8BUfReISDzzsHKZfT6pqrmOW5wRUIZueudcOP7D3PqWXTGW6kUvZ0SNEc809KxrrII9TPc00Bpj0n08_9oqIwkI0syBwlYrasPyo7lW4SOt87PIK6LvNbnMF6jCCRzFwdXgMTtSeKOuvfQ2nWn6xjovXFlmt3680FHK2_Nm640TNuIREZy4kGr0sehoOLcVx33-_JSa0y0yGuGrSNeMm66tuVWJJGP',
            name: 'Ricardo S.',
            time: 'há 2h',
            message: 'Minha empresa doou as telhas! Vamos juntos nessa!',
          ),
          const SizedBox(height: 12),
          _CommentItem(
            isDark: isDark,
            avatarUrl:
            'https://lh3.googleusercontent.com/aida-public/AB6AXuC_hwiPRK9uzUnMGnPzV8XsD_dPmb5E438woPZDR6sSxeWwdv405zd-7rm-PD9cpHiBlYYII1wLBl7DehZorZXOzjZpR0xCjh4v8Mmm9TuRaf-9eNoIL8gg2dDejoAvlG35aAgQ6VrQqazgIA0GXBCBZtoCtudZSAuTAagOA4hYdp2M7FkYmWrR-w73Dsqr10WKai4Qp57OHbFAZZgdpzhIXQBxGd0idgiJOEDfDCgLE4BzRbkHrU3tmm6KkTLa87F1oEvNQm-9SRZi',
            name: 'Mariana L.',
            time: 'há 5h',
            message:
            'Fiz minha contribuição. Que alegria ver a comunidade se unindo.',
          ),
        ],
      ),
    );
  }
}

class _CommentItem extends StatelessWidget {
  final bool isDark;
  final String avatarUrl;
  final String name;
  final String time;
  final String message;

  const _CommentItem({
    required this.isDark,
    required this.avatarUrl,
    required this.name,
    required this.time,
    required this.message,
  });

  @override
  Widget build(BuildContext context) {
    final bubbleColor =
    isDark ? const Color(0xFF1E3A35) : const Color(0xFFF1F5F9);
    final textColor =
    isDark ? const Color(0xFFCBD5E1) : const Color(0xFF334155);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border:
            Border.all(color: kPrimary.withOpacity(0.2), width: 1.5),
          ),
          child: ClipOval(
            child: Image.network(
              avatarUrl,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => CircleAvatar(
                backgroundColor: kPrimary.withOpacity(0.3),
                child:
                const Icon(Icons.person, color: kPrimary, size: 18),
              ),
            ),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: bubbleColor,
              borderRadius: const BorderRadius.only(
                topRight: Radius.circular(16),
                bottomRight: Radius.circular(16),
                bottomLeft: Radius.circular(16),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      name,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: isDark ? Colors.white : Colors.black87,
                      ),
                    ),
                    Text(
                      time,
                      style: const TextStyle(
                          fontSize: 10, color: Color(0xFF94A3B8)),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  message,
                  style:
                  TextStyle(fontSize: 12, color: textColor, height: 1.4),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

// ─── Bottom Navigation Bar ─────────────────────────────────────────────────
class _BottomNavItem {
  final IconData icon;
  final String label;
  const _BottomNavItem({required this.icon, required this.label});
}

class _BottomNav extends StatelessWidget {
  final bool isDark;
  final int currentIndex;
  final ValueChanged<int> onTap;

  const _BottomNav({
    required this.isDark,
    required this.currentIndex,
    required this.onTap,
  });

  static const _items = [
    _BottomNavItem(icon: Icons.home_rounded, label: 'Início'),
    _BottomNavItem(icon: Icons.search_rounded, label: 'Explorar'),
    _BottomNavItem(icon: Icons.volunteer_activism, label: 'Doações'),
    _BottomNavItem(icon: Icons.person_outline_rounded, label: 'Perfil'),
  ];

  @override
  Widget build(BuildContext context) {
    final bg = isDark ? kBgDark : kBgLight;
    return Container(
      padding: EdgeInsets.only(
        left: 16,
        right: 16,
        top: 10,
        bottom: MediaQuery.of(context).padding.bottom + 10,
      ),
      decoration: BoxDecoration(
        color: bg.withOpacity(0.97),
        border: Border(top: BorderSide(color: kPrimary.withOpacity(0.1))),
      ),
      child: Row(
        children: List.generate(
          _items.length,
              (i) => Expanded(
            child: GestureDetector(
              onTap: () => onTap(i),
              behavior: HitTestBehavior.opaque,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    _items[i].icon,
                    color: i == currentIndex
                        ? kPrimary
                        : const Color(0xFF94A3B8),
                    size: 24,
                  ),
                  const SizedBox(height: 3),
                  Text(
                    _items[i].label,
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w500,
                      color: i == currentIndex
                          ? kPrimary
                          : const Color(0xFF94A3B8),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}