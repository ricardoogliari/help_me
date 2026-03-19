import 'package:flutter/material.dart';

// ─── Constants ─────────────────────────────────────────────────────────────
const kPrimary = Color(0xFF2BEECD);
const kBgLight = Color(0xFFF6F8F8);
const kBgDark = Color(0xFF10221F);

// ─── App Root ──────────────────────────────────────────────────────────────
class StoryHome extends StatelessWidget {
  const StoryHome({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Feed de Histórias',
      debugShowCheckedModeBanner: false,
      theme: _buildTheme(Brightness.light),
      darkTheme: _buildTheme(Brightness.dark),
      themeMode: ThemeMode.system,
      home: const FeedScreen(),
    );
  }

  ThemeData _buildTheme(Brightness brightness) {
    final isDark = brightness == Brightness.dark;
    return ThemeData(
      brightness: brightness,
      scaffoldBackgroundColor: isDark ? kBgDark : kBgLight,
      colorScheme: ColorScheme.fromSeed(
        seedColor: kPrimary,
        brightness: brightness,
      ),
      fontFamily: 'Roboto',
      useMaterial3: true,
    );
  }
}

// ─── Data Models ───────────────────────────────────────────────────────────
class StoryData {
  final String category;
  final String imageUrl;
  final String title;
  final String description;
  final String goal;
  final int progressPercent;
  final String likes;

  const StoryData({
    required this.category,
    required this.imageUrl,
    required this.title,
    required this.description,
    required this.goal,
    required this.progressPercent,
    required this.likes,
  });
}

const _stories = [
  StoryData(
    category: 'Educação',
    imageUrl:
    'https://lh3.googleusercontent.com/aida-public/AB6AXuBHoEqMhqBZOJfl5_D6GI-L2oUMaBHHorH7KDyQ03j3HuzJqXxHsogkbAKquXg-1ZLvHeA2SlcgVLo-828h9WRkQPdzaYQTdepPEDk-uoAiriPvN8a_VSpgw1DEaU7R7nZyrG024mhB2s4_AYm3Tiw9UEiyh5yjymQfT9a3hS4ojiqrLzzJnoeqS6pvICa8Ks4AarnayD8wXOpSezZMbaEILnc0OPgZ96JSnA1weD4icl_6PtKCKjHw93u0WBFjwjzfrgu77E2zcTHG',
    title: 'Ajude a Reconstruir a Escola Comunitária',
    description:
    'A escola local foi atingida por fortes chuvas e precisa de reformas urgentes para garantir a segurança dos alunos.',
    goal: 'Meta: R\$ 50.000',
    progressPercent: 65,
    likes: '1.2k',
  ),
  StoryData(
    category: 'Saúde',
    imageUrl:
    'https://lh3.googleusercontent.com/aida-public/AB6AXuBqmZ2HaDYI8BowJtS8aeW1SeF7A3Afn6r7RDgdkq7jTlmcQydL-Wx-VUZ2mbu2bu_5Uph-dKT1G5ecqbiE0xKOIdkFsf1f7JxJEvpUobnG6D_g2ZR0TaBnjx4M1ByKDQ6hmsX5Ny5M75hfDv85AmIfFvIIamdbebiALJH7BG8GgAhdSKxFErljkcXhT6Cl7FS4iikqPpCPzmJ2u2pcoEbrASoyOfKPdHrWmb6Y4T2DW8Q7P4Qqm6OzgcmR76UthoGnsNfqurgXXZi_',
    title: 'Equipamentos Médicos para o Posto Central',
    description:
    'Precisamos de novos nebulizadores e kits de primeiros socorros para atender os idosos da nossa comunidade.',
    goal: 'Meta: R\$ 12.000',
    progressPercent: 82,
    likes: '842',
  ),
  StoryData(
    category: 'Meio Ambiente',
    imageUrl:
    'https://lh3.googleusercontent.com/aida-public/AB6AXuCppPpjVa1ilb7JRK-ncpyx9DUFSF4vmk0Cq18llox1i2aHu2I9kSErcB5tVg9PX1Q0xiW-WFAgTHmx9_WkSxFhQjIPQJm8IYoIGa9m9jLEF_0zC_IqDczARvMr01vYqtUfucXlZ_iUpivBneXcR4NLWs24qAHt_WTliCJ2wIrIEHiVmN0oHE8klVMlCHl1i8HTujCi1fBqpefjwQ1hY71Wupscw4G2n3GFgptWbHi1fOJRoHPvH1cqprKkouWZFggEAUTkpCR52l_l',
    title: 'Projeto Nascentes Vivas',
    description:
    'Reflorestamento das margens do rio local para proteger as fontes de água potável da região.',
    goal: 'Meta: R\$ 25.000',
    progressPercent: 30,
    likes: '2.4k',
  ),
];

const _categories = ['Todas', 'Saúde', 'Educação', 'Meio Ambiente', 'Animais'];

// ─── Feed Screen ───────────────────────────────────────────────────────────
class FeedScreen extends StatefulWidget {
  const FeedScreen({super.key});

  @override
  State<FeedScreen> createState() => _FeedScreenState();
}

class _FeedScreenState extends State<FeedScreen> {
  int _selectedCategory = 0;
  int _currentNavIndex = 0;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? kBgDark : kBgLight,
      body: Stack(
        children: [
          Column(
            children: [
              _FeedAppBar(isDark: isDark),
              _CategoryBar(
                isDark: isDark,
                selectedIndex: _selectedCategory,
                onSelected: (i) => setState(() => _selectedCategory = i),
              ),
              Expanded(
                child: ListView.separated(
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.fromLTRB(16, 4, 16, 100),
                  itemCount: _stories.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 20),
                  itemBuilder: (context, index) => GestureDetector(
                    onTap: () {
                      Navigator.pushNamed(context, '/detail_history');
                    },
                    child: _StoryCard(
                      story: _stories[index],
                      isDark: isDark,
                    ),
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
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(bottom: 80.0),
        child: FloatingActionButton(
          onPressed: () {
            Navigator.pushNamed(context, '/create_history');
          },
          backgroundColor: kPrimary,
          child: const Icon(Icons.add, color: kBgDark),
        ),
      ),
    );
  }
}

// ─── App Bar ───────────────────────────────────────────────────────────────
class _FeedAppBar extends StatelessWidget {
  final bool isDark;
  const _FeedAppBar({required this.isDark});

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
        color: (isDark ? kBgDark : kBgLight).withOpacity(0.85),
        border: Border(bottom: BorderSide(color: kPrimary.withOpacity(0.1))),
      ),
      child: Row(
        children: [
          _IconBtn(icon: Icons.menu, color: textColor, onTap: () {}),
          Expanded(
            child: Text(
              'Feed de Histórias',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: textColor,
              ),
            ),
          ),
          _IconBtn(icon: Icons.search, color: textColor, onTap: () {}),
        ],
      ),
    );
  }
}

class _IconBtn extends StatelessWidget {
  final IconData icon;
  final Color color;
  final VoidCallback onTap;
  const _IconBtn(
      {required this.icon, required this.color, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(999),
        onTap: onTap,
        child: SizedBox(
          width: 40,
          height: 40,
          child: Icon(icon, color: color, size: 24),
        ),
      ),
    );
  }
}

// ─── Category Chip Bar ─────────────────────────────────────────────────────
class _CategoryBar extends StatelessWidget {
  final bool isDark;
  final int selectedIndex;
  final ValueChanged<int> onSelected;
  const _CategoryBar({
    required this.isDark,
    required this.selectedIndex,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 60,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        itemCount: _categories.length,
        separatorBuilder: (_, __) => const SizedBox(width: 10),
        itemBuilder: (context, i) {
          final isSelected = i == selectedIndex;
          return GestureDetector(
            onTap: () => onSelected(i),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding:
              const EdgeInsets.symmetric(horizontal: 20, vertical: 0),
              decoration: BoxDecoration(
                color: isSelected
                    ? kPrimary
                    : kPrimary.withOpacity(isDark ? 0.2 : 0.1),
                borderRadius: BorderRadius.circular(999),
                border: isSelected
                    ? null
                    : Border.all(color: kPrimary.withOpacity(0.2)),
              ),
              alignment: Alignment.center,
              child: Text(
                _categories[i],
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: isSelected
                      ? FontWeight.w700
                      : FontWeight.w500,
                  color: isSelected
                      ? kBgDark
                      : (isDark ? Colors.white : Colors.black87),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

// ─── Story Card ────────────────────────────────────────────────────────────
class _StoryCard extends StatefulWidget {
  final StoryData story;
  final bool isDark;
  const _StoryCard({required this.story, required this.isDark});

  @override
  State<_StoryCard> createState() => _StoryCardState();
}

class _StoryCardState extends State<_StoryCard> {
  bool _liked = false;

  @override
  Widget build(BuildContext context) {
    final isDark = widget.isDark;
    final story = widget.story;
    final cardBg = isDark ? const Color(0xFF0F1F1C) : Colors.white;
    final borderColor = isDark
        ? const Color(0xFF1E3530)
        : const Color(0xFFF1F5F9);
    final descColor =
    isDark ? const Color(0xFF94A3B8) : const Color(0xFF475569);

    return Container(
      decoration: BoxDecoration(
        color: cardBg,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: borderColor),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(isDark ? 0.2 : 0.06),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image
          AspectRatio(
            aspectRatio: 16 / 9,
            child: Stack(
              fit: StackFit.expand,
              children: [
                Image.network(
                  story.imageUrl,
                  fit: BoxFit.cover,
                  loadingBuilder: (_, child, progress) {
                    if (progress == null) return child;
                    return Container(
                      color: isDark
                          ? const Color(0xFF1E3530)
                          : const Color(0xFFE2E8F0),
                      child: const Center(
                        child: CircularProgressIndicator(
                            color: kPrimary, strokeWidth: 2),
                      ),
                    );
                  },
                  errorBuilder: (_, __, ___) => Container(
                    color: isDark
                        ? const Color(0xFF1E3530)
                        : const Color(0xFFE2E8F0),
                  ),
                ),
                // Category badge
                Positioned(
                  top: 12,
                  left: 12,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 5),
                    decoration: BoxDecoration(
                      color: kPrimary,
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(
                      story.category.toUpperCase(),
                      style: const TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                        color: kBgDark,
                        letterSpacing: 0.8,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Content
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Title
                Text(
                  story.title,
                  style: TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.w700,
                    height: 1.3,
                    color: isDark ? Colors.white : Colors.black87,
                  ),
                ),
                const SizedBox(height: 8),

                // Description
                Text(
                  story.description,
                  style: TextStyle(
                    fontSize: 13.5,
                    height: 1.6,
                    color: descColor,
                  ),
                ),
                const SizedBox(height: 12),

                // Progress
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      story.goal,
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF64748B),
                      ),
                    ),
                    Text(
                      '${story.progressPercent}% alcançado',
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: kPrimary,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                ClipRRect(
                  borderRadius: BorderRadius.circular(999),
                  child: LinearProgressIndicator(
                    value: story.progressPercent / 100,
                    minHeight: 7,
                    backgroundColor: isDark
                        ? const Color(0xFF1E3530)
                        : const Color(0xFFF1F5F9),
                    valueColor:
                    const AlwaysStoppedAnimation<Color>(kPrimary),
                  ),
                ),
                const SizedBox(height: 14),

                // Actions row
                Row(
                  children: [
                    // Like button
                    GestureDetector(
                      onTap: () => setState(() => _liked = !_liked),
                      child: Row(
                        children: [
                          Icon(
                            _liked ? Icons.favorite : Icons.favorite_border,
                            size: 22,
                            color: _liked
                                ? Colors.red
                                : const Color(0xFF64748B),
                          ),
                          const SizedBox(width: 5),
                          Text(
                            story.likes,
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF64748B),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 20),

                    // Report button
                    GestureDetector(
                      onTap: () {},
                      child: const Row(
                        children: [
                          Icon(
                            Icons.warning_amber_rounded,
                            size: 22,
                            color: Color(0xFF64748B),
                          ),
                          SizedBox(width: 5),
                          Text(
                            'Denunciar',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF64748B),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const Spacer(),

                    // Support button
                    SizedBox(
                      height: 36,
                      child: ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: kPrimary,
                          foregroundColor: kBgDark,
                          elevation: 1,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 18),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        child: const Text(
                          'Apoiar Agora',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Bottom Navigation ─────────────────────────────────────────────────────
class _NavItemData {
  final IconData icon;
  final IconData activeIcon;
  final String label;
  const _NavItemData(
      {required this.icon,
        required this.activeIcon,
        required this.label});
}

const _navItems = [
  _NavItemData(
      icon: Icons.home_outlined,
      activeIcon: Icons.home_rounded,
      label: 'INÍCIO'),
  _NavItemData(
      icon: Icons.explore_outlined,
      activeIcon: Icons.explore,
      label: 'EXPLORAR'),
  _NavItemData(
      icon: Icons.volunteer_activism_outlined,
      activeIcon: Icons.volunteer_activism,
      label: 'DOAÇÕES'),
  _NavItemData(
      icon: Icons.account_circle_outlined,
      activeIcon: Icons.account_circle,
      label: 'PERFIL'),
];

class _BottomNav extends StatelessWidget {
  final bool isDark;
  final int currentIndex;
  final ValueChanged<int> onTap;
  const _BottomNav({
    required this.isDark,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
        left: 16,
        right: 16,
        top: 10,
        bottom: MediaQuery.of(context).padding.bottom + 10,
      ),
      decoration: BoxDecoration(
        color: (isDark ? kBgDark : kBgLight).withOpacity(0.97),
        border: Border(top: BorderSide(color: kPrimary.withOpacity(0.1))),
      ),
      child: Row(
        children: List.generate(
          _navItems.length,
              (i) => Expanded(
            child: GestureDetector(
              onTap: () => onTap(i),
              behavior: HitTestBehavior.opaque,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    i == currentIndex
                        ? _navItems[i].activeIcon
                        : _navItems[i].icon,
                    size: 26,
                    color: i == currentIndex
                        ? (isDark ? Colors.white : Colors.black87)
                        : const Color(0xFF94A3B8),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    _navItems[i].label,
                    style: TextStyle(
                      fontSize: 9,
                      fontWeight: i == currentIndex
                          ? FontWeight.w700
                          : FontWeight.w500,
                      letterSpacing: 0.5,
                      color: i == currentIndex
                          ? (isDark ? Colors.white : Colors.black87)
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