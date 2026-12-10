import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:webview_flutter/webview_flutter.dart';

void main() {
  runApp(const AiToolsApp());
}

/// نموذج أداة ذكاء اصطناعي واحدة.
class AiTool {
  const AiTool({
    required this.nameAr,
    required this.nameEn,
    required this.url,
    required this.category,
    required this.description,
    this.note,
  });

  final String nameAr;
  final String nameEn;
  final String url;
  final String category;
  final String description;
  final String? note;
}

const List<String> categories = [
  'الكل',
  'محادثة وكتابة',
  'بحث بمصادر',
  'تنفيذ مهام',
  'توليد صور',
  'فيديو',
  'صوت وموسيقى',
  'كتابة وتصحيح',
  'تصميم وعروض',
  'برمجة',
  'إنتاجية',
  'ترجمة',
];

const Map<String, Color> categoryColors = {
  'محادثة وكتابة': Color(0xFF7C4DFF),
  'بحث بمصادر': Color(0xFF00B8D4),
  'تنفيذ مهام': Color(0xFFFF6D00),
  'توليد صور': Color(0xFFD500F9),
  'فيديو': Color(0xFFFF1744),
  'صوت وموسيقى': Color(0xFF00C853),
  'كتابة وتصحيح': Color(0xFF2979FF),
  'تصميم وعروض': Color(0xFFFFAB00),
  'برمجة': Color(0xFF00E5FF),
  'إنتاجية': Color(0xFF64DD17),
  'ترجمة': Color(0xFFAA00FF),
};

const List<AiTool> tools = [
  AiTool(
    nameAr: 'موس',
    nameEn: 'Muse',
    url: 'https://muse.ai',
    category: 'محادثة وكتابة',
    description: 'مساعدك الذكي',
  ),
  AiTool(
    nameAr: 'تشات جي بي تي',
    nameEn: 'ChatGPT',
    url: 'https://chatgpt.com',
    category: 'محادثة وكتابة',
    description: 'محادثة وكتابة وشرح',
  ),
  AiTool(
    nameAr: 'كلود',
    nameEn: 'Claude',
    url: 'https://claude.ai',
    category: 'محادثة وكتابة',
    description: 'محادثة وكتابة طويلة',
  ),
  AiTool(
    nameAr: 'جيميناي',
    nameEn: 'Gemini',
    url: 'https://gemini.google.com',
    category: 'محادثة وكتابة',
    description: 'مساعد جوجل الذكي',
  ),
  AiTool(
    nameAr: 'ديب سيك',
    nameEn: 'DeepSeek',
    url: 'https://chat.deepseek.com',
    category: 'محادثة وكتابة',
    description: 'محادثة مجانية قوية',
  ),
  AiTool(
    nameAr: 'كوبايلوت',
    nameEn: 'Copilot',
    url: 'https://copilot.microsoft.com',
    category: 'محادثة وكتابة',
    description: 'مساعد مايكروسوفت',
  ),
  AiTool(
    nameAr: 'ميتا إيه آي',
    nameEn: 'Meta AI',
    url: 'https://meta.ai',
    category: 'محادثة وكتابة',
    description: 'مساعد ميتا',
  ),
  AiTool(
    nameAr: 'جروك',
    nameEn: 'Grok',
    url: 'https://grok.com',
    category: 'محادثة وكتابة',
    description: 'مساعد إكس',
  ),
  AiTool(
    nameAr: 'ميسترال',
    nameEn: 'Mistral',
    url: 'https://chat.mistral.ai',
    category: 'محادثة وكتابة',
    description: 'محادثة سريعة',
  ),
  AiTool(
    nameAr: 'كوين',
    nameEn: 'Qwen',
    url: 'https://chat.qwen.ai',
    category: 'محادثة وكتابة',
    description: 'مساعد علي بابا',
  ),
  AiTool(
    nameAr: 'بو',
    nameEn: 'Poe',
    url: 'https://poe.com',
    category: 'محادثة وكتابة',
    description: 'كل النماذج في مكان واحد',
  ),
  AiTool(
    nameAr: 'بيربلكسيتي',
    nameEn: 'Perplexity',
    url: 'https://perplexity.ai',
    category: 'بحث بمصادر',
    description: 'بحث بذكاء اصطناعي مع مصادر',
  ),
  AiTool(
    nameAr: 'إنستنكت',
    nameEn: 'Instinct',
    url: 'https://app.instinct.com',
    category: 'تنفيذ مهام',
    description: 'ينفذ مهامك بنفسه',
    note: 'بالدعوة فقط',
  ),
  AiTool(
    nameAr: 'ميدجورني',
    nameEn: 'Midjourney',
    url: 'https://www.midjourney.com',
    category: 'توليد صور',
    description: 'توليد صور فنية',
  ),
  AiTool(
    nameAr: 'ليوناردو',
    nameEn: 'Leonardo',
    url: 'https://leonardo.ai',
    category: 'توليد صور',
    description: 'توليد صور وتصاميم',
  ),
  AiTool(
    nameAr: 'أيديوجرام',
    nameEn: 'Ideogram',
    url: 'https://ideogram.ai',
    category: 'توليد صور',
    description: 'صور فيها نصوص عربية وإنجليزية',
  ),
  AiTool(
    nameAr: 'فايرفلاي',
    nameEn: 'Firefly',
    url: 'https://firefly.adobe.com',
    category: 'توليد صور',
    description: 'توليد صور من أدوبي',
  ),
  AiTool(
    nameAr: 'بينج لصنع الصور',
    nameEn: 'Bing Image Creator',
    url: 'https://www.bing.com/images/create',
    category: 'توليد صور',
    description: 'توليد صور مجاني',
  ),
  AiTool(
    nameAr: 'رنواي',
    nameEn: 'Runway',
    url: 'https://runwayml.com',
    category: 'فيديو',
    description: 'توليد وتعديل فيديو',
  ),
  AiTool(
    nameAr: 'سورا',
    nameEn: 'Sora',
    url: 'https://sora.com',
    category: 'فيديو',
    description: 'توليد فيديو',
    note: 'مقفولة حالياً',
  ),
  AiTool(
    nameAr: 'بيكا',
    nameEn: 'Pika',
    url: 'https://pika.art',
    category: 'فيديو',
    description: 'توليد فيديو قصير',
  ),
  AiTool(
    nameAr: 'لوما',
    nameEn: 'Luma',
    url: 'https://lumalabs.ai/dream-machine',
    category: 'فيديو',
    description: 'توليد فيديو واقعي',
  ),
  AiTool(
    nameAr: 'كلينج',
    nameEn: 'Kling',
    url: 'https://klingai.com',
    category: 'فيديو',
    description: 'توليد فيديو',
  ),
  AiTool(
    nameAr: 'كاب كت',
    nameEn: 'CapCut',
    url: 'https://www.capcut.com',
    category: 'فيديو',
    description: 'مونتاج فيديو بالذكاء الاصطناعي',
  ),
  AiTool(
    nameAr: 'إليفن لابز',
    nameEn: 'ElevenLabs',
    url: 'https://elevenlabs.io',
    category: 'صوت وموسيقى',
    description: 'تحويل نص إلى صوت',
  ),
  AiTool(
    nameAr: 'سونو',
    nameEn: 'Suno',
    url: 'https://suno.com',
    category: 'صوت وموسيقى',
    description: 'توليد أغاني وموسيقى',
  ),
  AiTool(
    nameAr: 'أوديو',
    nameEn: 'Udio',
    url: 'https://www.udio.com',
    category: 'صوت وموسيقى',
    description: 'توليد موسيقى',
  ),
  AiTool(
    nameAr: 'نوشن إيه آي',
    nameEn: 'Notion AI',
    url: 'https://www.notion.so',
    category: 'كتابة وتصحيح',
    description: 'كتابة وتنظيم',
  ),
  AiTool(
    nameAr: 'جرامرلي',
    nameEn: 'Grammarly',
    url: 'https://www.grammarly.com',
    category: 'كتابة وتصحيح',
    description: 'تصحيح إنجليزي',
  ),
  AiTool(
    nameAr: 'كويل بوت',
    nameEn: 'QuillBot',
    url: 'https://quillbot.com',
    category: 'كتابة وتصحيح',
    description: 'إعادة صياغة وتلخيص',
  ),
  AiTool(
    nameAr: 'كانفا',
    nameEn: 'Canva',
    url: 'https://www.canva.com',
    category: 'تصميم وعروض',
    description: 'تصميم بالذكاء الاصطناعي',
  ),
  AiTool(
    nameAr: 'جاما',
    nameEn: 'Gamma',
    url: 'https://gamma.app',
    category: 'تصميم وعروض',
    description: 'عروض تقديمية جاهزة',
  ),
  AiTool(
    nameAr: 'جيت هاب كوبايلوت',
    nameEn: 'GitHub Copilot',
    url: 'https://github.com/features/copilot',
    category: 'برمجة',
    description: 'مساعد برمجة',
  ),
  AiTool(
    nameAr: 'كيرسور',
    nameEn: 'Cursor',
    url: 'https://cursor.com',
    category: 'برمجة',
    description: 'محرر برمجة ذكي',
  ),
  AiTool(
    nameAr: 'في زيرو',
    nameEn: 'v0',
    url: 'https://v0.dev',
    category: 'برمجة',
    description: 'بناء واجهات بالكلام',
  ),
  AiTool(
    nameAr: 'أوتر',
    nameEn: 'Otter.ai',
    url: 'https://otter.ai',
    category: 'إنتاجية',
    description: 'تفريغ اجتماعات وتسجيلات',
  ),
  AiTool(
    nameAr: 'ديب إل',
    nameEn: 'DeepL',
    url: 'https://www.deepl.com',
    category: 'ترجمة',
    description: 'ترجمة دقيقة',
  ),
  AiTool(
    nameAr: 'يو دوت كوم',
    nameEn: 'You.com',
    url: 'https://you.com',
    category: 'بحث بمصادر',
    description: 'بحث ومحادثة',
  ),
  AiTool(
    nameAr: 'جاسبر',
    nameEn: 'Jasper',
    url: 'https://www.jasper.ai',
    category: 'كتابة وتصحيح',
    description: 'كتابة تسويقية',
  ),
  AiTool(
    nameAr: 'بيوتيفول إيه آي',
    nameEn: 'Beautiful.ai',
    url: 'https://www.beautiful.ai',
    category: 'تصميم وعروض',
    description: 'عروض تقديمية ذكية',
  ),
];

class AiToolsApp extends StatelessWidget {
  const AiToolsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'أدوات الذكاء الاصطناعي',
      debugShowCheckedModeBanner: false,
      locale: const Locale('ar'),
      supportedLocales: const [Locale('ar')],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      theme: ThemeData(
        brightness: Brightness.dark,
        useMaterial3: true,
        scaffoldBackgroundColor: Colors.transparent,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF7C4DFF),
          brightness: Brightness.dark,
        ),
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _query = '';
  String _selectedCategory = 'الكل';
  bool _showFavoritesOnly = false;
  Set<String> _favorites = {};

  @override
  void initState() {
    super.initState();
    _loadFavorites();
  }

  Future<void> _loadFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _favorites = prefs.getStringList('favorite_tools')?.toSet() ?? {};
    });
  }

  Future<void> _toggleFavorite(AiTool tool) async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      if (_favorites.contains(tool.url)) {
        _favorites.remove(tool.url);
      } else {
        _favorites.add(tool.url);
      }
    });
    await prefs.setStringList('favorite_tools', _favorites.toList());
  }

  List<AiTool> get _filteredTools {
    final q = _query.trim().toLowerCase();
    return tools.where((tool) {
      if (_showFavoritesOnly && !_favorites.contains(tool.url)) {
        return false;
      }
      if (_selectedCategory != 'الكل' && tool.category != _selectedCategory) {
        return false;
      }
      if (q.isEmpty) {
        return true;
      }
      return tool.nameAr.toLowerCase().contains(q) ||
          tool.nameEn.toLowerCase().contains(q) ||
          tool.description.contains(_query.trim()) ||
          tool.category.contains(_query.trim());
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final filtered = _filteredTools;
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
          colors: [
            Color(0xFF1A0033),
            Color(0xFF2D1B69),
            Color(0xFF0F3443),
          ],
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          centerTitle: true,
          title: const Text(
            'أدوات الذكاء الاصطناعي',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
        ),
        body: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: TextField(
                onChanged: (value) => setState(() => _query = value),
                decoration: InputDecoration(
                  hintText: 'ابحث عن أداة...',
                  prefixIcon: const Icon(Icons.search),
                  filled: true,
                  fillColor: Colors.white.withValues(alpha: 0.12),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),
            SizedBox(
              height: 48,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                children: [
                  _CategoryChip(
                    label: 'المفضلة',
                    icon: Icons.star,
                    selected: _showFavoritesOnly,
                    onSelected: () {
                      setState(() {
                        _showFavoritesOnly = !_showFavoritesOnly;
                        if (_showFavoritesOnly) {
                          _selectedCategory = 'الكل';
                        }
                      });
                    },
                  ),
                  for (final category in categories)
                    _CategoryChip(
                      label: category,
                      selected:
                          !_showFavoritesOnly && _selectedCategory == category,
                      onSelected: () {
                        setState(() {
                          _selectedCategory = category;
                          _showFavoritesOnly = false;
                        });
                      },
                    ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: filtered.isEmpty
                  ? const Center(
                      child: Text(
                        'لا توجد أدوات مطابقة',
                        style: TextStyle(fontSize: 18, color: Colors.white70),
                      ),
                    )
                  : GridView.builder(
                      padding: const EdgeInsets.all(12),
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        mainAxisSpacing: 12,
                        crossAxisSpacing: 12,
                        childAspectRatio: 0.82,
                      ),
                      itemCount: filtered.length,
                      itemBuilder: (context, index) {
                        final tool = filtered[index];
                        return _ToolCard(
                          tool: tool,
                          isFavorite: _favorites.contains(tool.url),
                          onFavoriteToggle: () => _toggleFavorite(tool),
                          onTap: () {
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (_) => ToolWebViewScreen(tool: tool),
                              ),
                            );
                          },
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CategoryChip extends StatelessWidget {
  const _CategoryChip({
    required this.label,
    required this.selected,
    required this.onSelected,
    this.icon,
  });

  final String label;
  final bool selected;
  final VoidCallback onSelected;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: ChoiceChip(
        label: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[
              Icon(icon, size: 16),
              const SizedBox(width: 4),
            ],
            Text(label),
          ],
        ),
        selected: selected,
        onSelected: (_) => onSelected(),
        selectedColor: const Color(0xFF00E5FF),
        labelStyle: TextStyle(
          color: selected ? Colors.black : Colors.white,
          fontWeight: FontWeight.bold,
        ),
        backgroundColor: Colors.white.withValues(alpha: 0.12),
        side: BorderSide.none,
      ),
    );
  }
}

class _ToolCard extends StatelessWidget {
  const _ToolCard({
    required this.tool,
    required this.isFavorite,
    required this.onFavoriteToggle,
    required this.onTap,
  });

  final AiTool tool;
  final bool isFavorite;
  final VoidCallback onFavoriteToggle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = categoryColors[tool.category] ?? const Color(0xFF7C4DFF);
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.10),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.white.withValues(alpha: 0.18)),
        ),
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 52,
                  height: 52,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topRight,
                      end: Alignment.bottomLeft,
                      colors: [color, color.withValues(alpha: 0.55)],
                    ),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    tool.nameEn[0],
                    style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
                const Spacer(),
                IconButton(
                  onPressed: onFavoriteToggle,
                  icon: Icon(
                    isFavorite ? Icons.star : Icons.star_border,
                    color: isFavorite ? Colors.amber : Colors.white70,
                  ),
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              tool.nameAr,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            Text(
              tool.nameEn,
              style: const TextStyle(fontSize: 13, color: Colors.white60),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 6),
            Text(
              tool.description,
              style: const TextStyle(fontSize: 13, color: Colors.white70),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            if (tool.note != null) ...[
              const Spacer(),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: Colors.amber.withValues(alpha: 0.25),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  tool.note!,
                  style: const TextStyle(
                    fontSize: 11,
                    color: Colors.amber,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class ToolWebViewScreen extends StatefulWidget {
  const ToolWebViewScreen({super.key, required this.tool});

  final AiTool tool;

  @override
  State<ToolWebViewScreen> createState() => _ToolWebViewScreenState();
}

class _ToolWebViewScreenState extends State<ToolWebViewScreen> {
  late final WebViewController _controller;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onPageFinished: (_) {
            if (mounted) {
              setState(() => _isLoading = false);
            }
          },
        ),
      )
      ..loadRequest(Uri.parse(widget.tool.url));
  }

  Future<void> _openInBrowser() async {
    final uri = Uri.parse(widget.tool.url);
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.tool.nameAr),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            tooltip: 'إعادة تحميل',
            onPressed: () => _controller.reload(),
          ),
          IconButton(
            icon: const Icon(Icons.open_in_browser),
            tooltip: 'فتح في المتصفح',
            onPressed: _openInBrowser,
          ),
        ],
      ),
      body: Stack(
        children: [
          WebViewWidget(controller: _controller),
          if (_isLoading) const Center(child: CircularProgressIndicator()),
        ],
      ),
    );
  }
}
