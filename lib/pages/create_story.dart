import 'package:flutter/material.dart';

// ─── Constants ─────────────────────────────────────────────────────────────
const kPrimary = Color(0xFF2BEECD);
const kBgLight = Color(0xFFF6F8F8);
const kBgDark = Color(0xFF10221F);

// ─── App Root ──────────────────────────────────────────────────────────────
class CreateStoryHome extends StatelessWidget {
  const CreateStoryHome({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Criar Nova História',
      debugShowCheckedModeBanner: false,
      theme: _buildTheme(Brightness.light),
      darkTheme: _buildTheme(Brightness.dark),
      themeMode: ThemeMode.system,
      home: const CreateStoryScreen(),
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

// ─── Category Data ─────────────────────────────────────────────────────────
class _CategoryItem {
  final IconData icon;
  final String label;
  const _CategoryItem({required this.icon, required this.label});
}

const _categories = [
  _CategoryItem(icon: Icons.volunteer_activism, label: 'Saúde'),
  _CategoryItem(icon: Icons.home_outlined, label: 'Moradia'),
  _CategoryItem(icon: Icons.restaurant_outlined, label: 'Alimentos'),
  _CategoryItem(icon: Icons.school_outlined, label: 'Educação'),
  _CategoryItem(icon: Icons.pets_outlined, label: 'Pets'),
  _CategoryItem(icon: Icons.add_circle_outline, label: 'Outros'),
];

// ─── Screen ────────────────────────────────────────────────────────────────
class CreateStoryScreen extends StatefulWidget {
  const CreateStoryScreen({super.key});

  @override
  State<CreateStoryScreen> createState() => _CreateStoryScreenState();
}

class _CreateStoryScreenState extends State<CreateStoryScreen> {
  int _selectedCategory = 0;
  final _titleController = TextEditingController();
  final _descController = TextEditingController();

  @override
  void dispose() {
    _titleController.dispose();
    _descController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bg = isDark ? kBgDark : kBgLight;

    return Scaffold(
      backgroundColor: bg,
      body: Column(
        children: [
          _TopBar(isDark: isDark),
          Expanded(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.only(bottom: 120),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _ProgressHeader(isDark: isDark),
                  _FormBody(
                    isDark: isDark,
                    titleController: _titleController,
                    descController: _descController,
                    selectedCategory: _selectedCategory,
                    onCategorySelected: (i) =>
                        setState(() => _selectedCategory = i),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomSheet: _BottomActions(isDark: isDark),
    );
  }
}

// ─── Top Bar ───────────────────────────────────────────────────────────────
class _TopBar extends StatelessWidget {
  final bool isDark;
  const _TopBar({required this.isDark});

  @override
  Widget build(BuildContext context) {
    final textColor = isDark ? Colors.white : Colors.black87;
    return Container(
      padding: EdgeInsets.only(
        top: MediaQuery.of(context).padding.top,
        left: 4,
        right: 4,
        bottom: 4,
      ),
      decoration: BoxDecoration(
        color: isDark ? kBgDark : kBgLight,
        border: Border(bottom: BorderSide(color: kPrimary.withOpacity(0.1))),
      ),
      child: Row(
        children: [
          Material(
            color: Colors.transparent,
            child: InkWell(
              borderRadius: BorderRadius.circular(999),
              onTap: () => Navigator.maybePop(context),
              child: SizedBox(
                width: 44,
                height: 44,
                child: Icon(Icons.arrow_back, color: textColor, size: 22),
              ),
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(right: 44),
              child: Text(
                'Criar Nova História',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: textColor,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Progress Header ───────────────────────────────────────────────────────
class _ProgressHeader extends StatelessWidget {
  final bool isDark;
  const _ProgressHeader({required this.isDark});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      color: isDark ? const Color(0xFF0F1F1C) : Colors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Progresso da Criação',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  color: isDark
                      ? const Color(0xFFCBD5E1)
                      : const Color(0xFF475569),
                ),
              ),
              const Text(
                '1 de 4',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: kPrimary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          ClipRRect(
            borderRadius: BorderRadius.circular(999),
            child: LinearProgressIndicator(
              value: 0.25,
              minHeight: 8,
              backgroundColor: kPrimary.withOpacity(0.2),
              valueColor: const AlwaysStoppedAnimation<Color>(kPrimary),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Form Body ─────────────────────────────────────────────────────────────
class _FormBody extends StatelessWidget {
  final bool isDark;
  final TextEditingController titleController;
  final TextEditingController descController;
  final int selectedCategory;
  final ValueChanged<int> onCategorySelected;

  const _FormBody({
    required this.isDark,
    required this.titleController,
    required this.descController,
    required this.selectedCategory,
    required this.onCategorySelected,
  });

  @override
  Widget build(BuildContext context) {
    final labelColor =
    isDark ? const Color(0xFFCBD5E1) : const Color(0xFF334155);
    final inputBg = isDark ? const Color(0xFF0F1F1C) : Colors.white;
    final inputTextColor = isDark ? Colors.white : Colors.black87;
    final hintColor = isDark
        ? const Color(0xFF64748B)
        : const Color(0xFF94A3B8);
    final borderColor = kPrimary.withOpacity(isDark ? 0.3 : 0.2);

    final inputDecoration = InputDecoration(
      filled: true,
      fillColor: inputBg,
      hintStyle: TextStyle(color: hintColor, fontSize: 14),
      contentPadding: const EdgeInsets.all(16),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(color: borderColor),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: kPrimary, width: 1.5),
      ),
    );

    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Section heading
          Text(
            'Sobre a sua história',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w700,
              color: isDark ? Colors.white : Colors.black87,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'Explique o que aconteceu e como as pessoas podem ajudar.',
            style: TextStyle(
              fontSize: 13,
              color: isDark
                  ? const Color(0xFF94A3B8)
                  : const Color(0xFF64748B),
            ),
          ),

          const SizedBox(height: 32),

          // ── Title field ──────────────────────────────────────────────────
          _FieldLabel(label: 'Título da História', color: labelColor),
          const SizedBox(height: 8),
          TextField(
            controller: titleController,
            style: TextStyle(color: inputTextColor, fontSize: 14),
            decoration: inputDecoration.copyWith(
              hintText: 'Ex: Ajuda para reconstrução da horta',
            ),
          ),

          const SizedBox(height: 24),

          // ── Category grid ─────────────────────────────────────────────────
          _FieldLabel(label: 'Categoria de Ajuda', color: labelColor),
          const SizedBox(height: 12),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1.05,
            ),
            itemCount: _categories.length,
            itemBuilder: (context, i) {
              final isSelected = i == selectedCategory;
              return GestureDetector(
                onTap: () => onCategorySelected(i),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 180),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? kPrimary.withOpacity(0.1)
                        : inputBg,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: isSelected
                          ? kPrimary
                          : borderColor,
                      width: isSelected ? 2 : 1,
                    ),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        _categories[i].icon,
                        color: isSelected
                            ? kPrimary
                            : const Color(0xFF94A3B8),
                        size: 26,
                      ),
                      const SizedBox(height: 6),
                      Text(
                        _categories[i].label,
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w500,
                          color: isSelected
                              ? kPrimary
                              : (isDark ? Colors.white : Colors.black87),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),

          const SizedBox(height: 24),

          // ── Description field ─────────────────────────────────────────────
          _FieldLabel(label: 'Descrição Detalhada', color: labelColor),
          const SizedBox(height: 8),
          TextField(
            controller: descController,
            style: TextStyle(color: inputTextColor, fontSize: 14),
            maxLines: 5,
            decoration: inputDecoration.copyWith(
              hintText:
              'Conte os detalhes da sua situação e como os fundos serão utilizados...',
              alignLabelWithHint: true,
            ),
          ),

          const SizedBox(height: 24),

          // ── Image upload ──────────────────────────────────────────────────
          _FieldLabel(label: 'Capa da História', color: labelColor),
          const SizedBox(height: 8),
          GestureDetector(
            onTap: () {},
            child: Container(
              width: double.infinity,
              height: 180,
              decoration: BoxDecoration(
                color: kPrimary.withOpacity(0.05),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: kPrimary.withOpacity(0.3),
                  width: 2,
                  style: BorderStyle.solid,
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.add_a_photo_outlined,
                    color: kPrimary,
                    size: 36,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Adicionar uma imagem',
                    style: TextStyle(
                      fontSize: 13,
                      color: isDark
                          ? const Color(0xFF94A3B8)
                          : const Color(0xFF64748B),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Field Label ───────────────────────────────────────────────────────────
class _FieldLabel extends StatelessWidget {
  final String label;
  final Color color;
  const _FieldLabel({required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      style: TextStyle(
        fontSize: 13,
        fontWeight: FontWeight.w600,
        color: color,
      ),
    );
  }
}

// ─── Bottom Actions ────────────────────────────────────────────────────────
class _BottomActions extends StatelessWidget {
  final bool isDark;
  const _BottomActions({required this.isDark});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
        left: 24,
        right: 24,
        top: 16,
        bottom: MediaQuery.of(context).padding.bottom + 16,
      ),
      decoration: BoxDecoration(
        color: isDark ? kBgDark : kBgLight,
        border: Border(top: BorderSide(color: kPrimary.withOpacity(0.1))),
      ),
      child: Row(
        children: [
          // Save draft
          Expanded(
            child: SizedBox(
              height: 52,
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: isDark
                      ? const Color(0xFF1E293B)
                      : const Color(0xFFE2E8F0),
                  foregroundColor: isDark
                      ? const Color(0xFFCBD5E1)
                      : const Color(0xFF334155),
                  elevation: 0,
                  shape: const StadiumBorder(),
                ),
                child: const Text(
                  'Salvar Rascunho',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: 16),
          // Next step
          Expanded(
            child: SizedBox(
              height: 52,
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: kPrimary,
                  foregroundColor: kBgDark,
                  elevation: 3,
                  shadowColor: kPrimary.withOpacity(0.4),
                  shape: const StadiumBorder(),
                ),
                child: const Text(
                  'Próximo Passo',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}