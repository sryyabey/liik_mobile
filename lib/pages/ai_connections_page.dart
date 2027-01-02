import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';

import '../auth.dart';
import '../config.dart';
import '../widgets/studio_scaffold.dart';
import 'ai_activity_widgets.dart';

String _label(
        BuildContext context, String en, String pt, String id, String ar) =>
    aiText(context, en, pt, id, ar);

String _permission(BuildContext context, String key) {
  final names = switch (key) {
    'profile' => [
        'Profile changes',
        'Alterar perfil',
        'Ubah profil',
        'تغيير الملف الشخصي'
      ],
    'seo' => [
        'Search settings',
        'Configurações de busca',
        'Pengaturan pencarian',
        'إعدادات البحث'
      ],
    'link' => ['Link changes', 'Alterar links', 'Ubah tautan', 'تغيير الروابط'],
    'theme' => ['Theme changes', 'Alterar tema', 'Ubah tema', 'تغيير المظهر'],
    'appointments_read' => [
        'View appointments',
        'Ver agendamentos',
        'Lihat janji',
        'عرض المواعيد'
      ],
    'appointments_create' => [
        'Propose appointments',
        'Propor agendamentos',
        'Usulkan janji',
        'اقتراح مواعيد'
      ],
    'appointments_update' => [
        'Propose appointment changes',
        'Propor alterações de agendamento',
        'Usulkan perubahan janji',
        'اقتراح تغيير المواعيد'
      ],
    'appointments_cancel' => [
        'Propose appointment cancellations',
        'Propor cancelamentos',
        'Usulkan pembatalan janji',
        'اقتراح إلغاء المواعيد'
      ],
    'appointments_share' => [
        'Share appointment links',
        'Compartilhar links de agendamento',
        'Bagikan tautan janji',
        'مشاركة روابط المواعيد'
      ],
    'customers_read' => [
        'View customers',
        'Ver clientes',
        'Lihat pelanggan',
        'عرض العملاء'
      ],
    'customers_create' => [
        'Propose customers',
        'Propor clientes',
        'Usulkan pelanggan',
        'اقتراح عملاء'
      ],
    'working_hours_read' => [
        'View working hours',
        'Ver horário de trabalho',
        'Lihat jam kerja',
        'عرض ساعات العمل'
      ],
    'working_hours_update' => [
        'Propose working hours',
        'Propor horário de trabalho',
        'Usulkan jam kerja',
        'اقتراح ساعات العمل'
      ],
    'holidays_read' => [
        'View time off',
        'Ver folgas',
        'Lihat hari libur',
        'عرض الإجازات'
      ],
    'holidays_write' => [
        'Propose time off',
        'Propor folgas',
        'Usulkan hari libur',
        'اقتراح إجازات'
      ],
    _ => [aiHumanize(key), aiHumanize(key), aiHumanize(key), aiHumanize(key)],
  };
  return _label(context, names[0], names[1], names[2], names[3]);
}

String _status(BuildContext context, String value) => switch (value) {
      'active' => _label(context, 'Active', 'Ativa', 'Aktif', 'نشط'),
      'expired' =>
        _label(context, 'Expired', 'Expirada', 'Kedaluwarsa', 'منتهي الصلاحية'),
      'revoked' => _label(context, 'Disconnected', 'Desconectada', 'Terputus',
          'تم قطع الاتصال'),
      _ => aiHumanize(value),
    };

String _date(BuildContext context, Object? value) {
  final date = DateTime.tryParse('${value ?? ''}')?.toLocal();
  if (date == null) {
    return _label(context, 'Never', 'Nunca', 'Belum pernah', 'أبداً');
  }
  final loc = MaterialLocalizations.of(context);
  return '${loc.formatShortDate(date)} ${loc.formatTimeOfDay(TimeOfDay.fromDateTime(date))}';
}

class AiConnectionsPage extends StatefulWidget {
  const AiConnectionsPage({super.key});
  @override
  State<AiConnectionsPage> createState() => _AiConnectionsPageState();
}

class _AiConnectionsPageState extends State<AiConnectionsPage> {
  late Future<Map<String, dynamic>> _future = _fetch(1);
  final List<Map<String, dynamic>> _more = [];
  int _page = 1;
  int _lastPage = 1;
  int _generation = 0;
  bool _loadingMore = false;
  bool _showArchive = false;

  Future<Map<String, dynamic>> _fetch(int page) async {
    final response = await authGet(Uri.parse(
        '$apiBaseUrl/api/ai-connections?page=$page&status=${_showArchive ? 'archive' : 'active'}'));
    if (response.statusCode != 200) {
      throw Exception('Could not load connections');
    }
    return Map<String, dynamic>.from(
        (jsonDecode(response.body) as Map)['data'] as Map);
  }

  void _refresh() => setState(() {
        _more.clear();
        _page = 1;
        _lastPage = 1;
        _generation++;
        _loadingMore = false;
        _future = _fetch(1);
      });

  Future<void> _nextPage() async {
    if (_loadingMore || _page >= _lastPage) return;
    final generation = _generation;
    setState(() => _loadingMore = true);
    try {
      final data = await _fetch(_page + 1);
      if (!mounted || generation != _generation) return;
      setState(() {
        _more.addAll((data['connections'] as List)
            .map((item) => Map<String, dynamic>.from(item as Map)));
        _page = (data['current_page'] as num).toInt();
        _lastPage = (data['last_page'] as num).toInt();
      });
    } catch (_) {
      if (mounted && generation == _generation) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            content: Text(_label(
                context,
                'Could not load more connections.',
                'Não foi possível carregar mais conexões.',
                'Gagal memuat koneksi lainnya.',
                'تعذر تحميل المزيد من الاتصالات.'))));
      }
    } finally {
      if (mounted && generation == _generation) {
        setState(() => _loadingMore = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) => StudioScaffold(
        appBar: AppBar(
            title: Text(_label(context, 'AI connections', 'Conexões de IA',
                'Koneksi AI', 'اتصالات الذكاء الاصطناعي'))),
        body: FutureBuilder<Map<String, dynamic>>(
            future: _future,
            builder: (context, snapshot) {
              if (snapshot.connectionState != ConnectionState.done) {
                return const Center(child: CircularProgressIndicator());
              }
              if (snapshot.hasError || !snapshot.hasData) {
                return Center(
                    child: TextButton(
                        onPressed: _refresh,
                        child: Text(_label(
                            context,
                            'Could not load. Retry',
                            'Não foi possível carregar. Tentar novamente',
                            'Gagal memuat. Coba lagi',
                            'تعذر التحميل. حاول مجددًا'))));
              }
              final data = snapshot.data!;
              _lastPage = (data['last_page'] as num?)?.toInt() ?? 1;
              final connections = [
                ...(data['connections'] as List)
                    .map((item) => Map<String, dynamic>.from(item as Map)),
                ..._more
              ]
                  .where((item) => _showArchive
                      ? item['status'] != 'active'
                      : item['status'] == 'active')
                  .toList();
              return RefreshIndicator(
                  onRefresh: () async {
                    _refresh();
                    await _future;
                  },
                  child: ListView(
                      physics: const AlwaysScrollableScrollPhysics(),
                      padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
                      children: [
                        Text(
                            _label(context, 'Your connections', 'Suas conexões',
                                'Koneksi Anda', 'اتصالاتك'),
                            style: Theme.of(context)
                                .textTheme
                                .headlineSmall
                                ?.copyWith(fontWeight: FontWeight.w700)),
                        const SizedBox(height: 6),
                        Text(
                            _label(
                                context,
                                'See what each assistant can access and disconnect it at any time.',
                                'Veja o acesso de cada assistente e desconecte quando quiser.',
                                'Lihat akses setiap asisten dan putuskan kapan saja.',
                                'راجع صلاحيات كل مساعد واقطع الاتصال في أي وقت.'),
                            style: TextStyle(
                                color: Theme.of(context)
                                    .colorScheme
                                    .onSurfaceVariant)),
                        const SizedBox(height: 18),
                        if (data['mcp_plan'] is Map) ...[
                          AiPlanPanel(
                              plan: data['mcp_plan'] as Map,
                              onReturn: _refresh),
                          const SizedBox(height: 18),
                        ],
                        Wrap(spacing: 8, children: [
                          ChoiceChip(
                            label: Text(_label(
                                context, 'Active', 'Ativas', 'Aktif', 'نشطة')),
                            selected: !_showArchive,
                            onSelected: (_) {
                              if (_showArchive) {
                                _showArchive = false;
                                _refresh();
                              }
                            },
                          ),
                          ChoiceChip(
                            label: Text(_label(context, 'Archive', 'Arquivo',
                                'Arsip', 'الأرشيف')),
                            selected: _showArchive,
                            onSelected: (_) {
                              if (!_showArchive) {
                                _showArchive = true;
                                _refresh();
                              }
                            },
                          ),
                        ]),
                        const SizedBox(height: 14),
                        if (data['enabled'] != true)
                          AiPanel(
                              child: Text(_label(
                                  context,
                                  'AI connections are currently unavailable.',
                                  'As conexões de IA estão indisponíveis.',
                                  'Koneksi AI saat ini tidak tersedia.',
                                  'اتصالات الذكاء الاصطناعي غير متاحة حالياً.'))),
                        if (connections.isEmpty && data['enabled'] == true)
                          AiPanel(
                              child: Text(_label(
                                  context,
                                  _showArchive
                                      ? 'No archived connections.'
                                      : 'No active connections.',
                                  _showArchive
                                      ? 'Nenhuma conexão arquivada.'
                                      : 'Nenhuma conexão ativa.',
                                  _showArchive
                                      ? 'Tidak ada koneksi di arsip.'
                                      : 'Tidak ada koneksi aktif.',
                                  _showArchive
                                      ? 'لا توجد اتصالات مؤرشفة.'
                                      : 'لا توجد اتصالات نشطة.'))),
                        for (final item in connections)
                          Padding(
                              padding: const EdgeInsets.only(bottom: 10),
                              child: AiPanel(
                                  padding: EdgeInsets.zero,
                                  child: ListTile(
                                    contentPadding: const EdgeInsets.symmetric(
                                        horizontal: 16, vertical: 8),
                                    leading: CircleAvatar(
                                        child: Icon(
                                            item['authentication_type'] ==
                                                    'oauth'
                                                ? Icons.link_rounded
                                                : Icons.key_outlined)),
                                    title: Text('${item['name']}',
                                        style: const TextStyle(
                                            fontWeight: FontWeight.w700)),
                                    subtitle: Text(
                                        '${_status(context, '${item['status']}')} · ${item['authentication_type'] == 'oauth' ? _label(context, 'Account', 'Conta', 'Akun', 'حساب') : _label(context, 'Manual key', 'Chave manual', 'Kunci manual', 'مفتاح يدوي')}\n${_label(context, 'Last used', 'Último uso', 'Terakhir digunakan', 'آخر استخدام')}: ${_date(context, item['last_used_at'])}'),
                                    isThreeLine: true,
                                    trailing:
                                        const Icon(Icons.chevron_right_rounded),
                                    onTap: () async {
                                      await Navigator.of(context).push(
                                          MaterialPageRoute<void>(
                                              builder: (_) =>
                                                  _ConnectionDetailPage(
                                                      id: '${item['id']}')));
                                      if (mounted) _refresh();
                                    },
                                  ))),
                        if (_page < _lastPage)
                          TextButton(
                              onPressed: _loadingMore ? null : _nextPage,
                              child: Text(_label(
                                  context,
                                  'Load more',
                                  'Carregar mais',
                                  'Muat lainnya',
                                  'تحميل المزيد'))),
                        const SizedBox(height: 20),
                        _SetupGuide(data: data),
                      ]));
            }),
      );
}

class _SetupGuide extends StatelessWidget {
  const _SetupGuide({required this.data});
  final Map<String, dynamic> data;
  @override
  Widget build(BuildContext context) {
    final endpoint = data['endpoint'] as String?;
    final platforms =
        Map<String, dynamic>.from(data['platforms'] as Map? ?? {});
    return AiPanel(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(
          _label(
              context,
              'Connect an AI assistant',
              'Conectar um assistente de IA',
              'Hubungkan asisten AI',
              'ربط مساعد ذكاء اصطناعي'),
          style: Theme.of(context)
              .textTheme
              .titleLarge
              ?.copyWith(fontWeight: FontWeight.w700)),
      const SizedBox(height: 8),
      Text(_label(
          context,
          'Add Liik as a custom MCP connection in your AI tool. Sign in and review the requested permissions.',
          'Adicione o Liik como conexão MCP personalizada na sua ferramenta de IA. Entre e revise as permissões.',
          'Tambahkan Liik sebagai koneksi MCP khusus di alat AI Anda. Masuk dan tinjau izin.',
          'أضف Liik كاتصال MCP مخصص في أداة الذكاء الاصطناعي، ثم سجّل الدخول وراجع الأذونات.')),
      const SizedBox(height: 12),
      if (endpoint == null)
        Text(_label(
            context,
            'Account connection is currently unavailable.',
            'A conexão de conta está indisponível.',
            'Koneksi akun saat ini tidak tersedia.',
            'ربط الحساب غير متاح حالياً.'))
      else ...[
        Text(
            _label(context, 'MCP server URL', 'URL do servidor MCP',
                'URL server MCP', 'عنوان خادم MCP'),
            style: Theme.of(context).textTheme.labelLarge),
        const SizedBox(height: 6),
        SelectableText(endpoint, textDirection: TextDirection.ltr),
        TextButton.icon(
            onPressed: () async {
              await Clipboard.setData(ClipboardData(text: endpoint));
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                    content: Text(_label(context, 'Server URL copied.',
                        'URL copiada.', 'URL disalin.', 'تم نسخ العنوان.'))));
              }
            },
            icon: const Icon(Icons.copy_rounded),
            label: Text(_label(context, 'Copy URL', 'Copiar URL', 'Salin URL',
                'نسخ العنوان'))),
        Text(_label(
            context,
            'ChatGPT: add a custom MCP app. Claude: add a custom connector. For other tools, add a remote MCP server with OAuth.',
            'ChatGPT: adicione um app MCP personalizado. Claude: adicione um conector personalizado. Em outras ferramentas, use MCP remoto com OAuth.',
            'ChatGPT: tambahkan aplikasi MCP khusus. Claude: tambahkan konektor khusus. Untuk alat lain, gunakan MCP jarak jauh dengan OAuth.',
            'في ChatGPT أضف تطبيق MCP مخصصاً، وفي Claude أضف موصلاً مخصصاً. للأدوات الأخرى استخدم MCP عن بُعد مع OAuth.')),
        ExpansionTile(
          tilePadding: EdgeInsets.zero,
          title: const Text('Gemini'),
          children: [
            Text(_label(
                context,
                '1. On a computer, open gemini.google.com and choose Settings → Connected Apps.\n2. Under Custom apps, choose Add a custom app and paste the MCP server URL above.\n3. Sign in to Liik and review the requested permissions.\n4. In Gemini, type @ and select the connected app. Once connected, it can also be used in the Gemini mobile app.',
                '1. No computador, abra gemini.google.com e escolha Configurações → Apps conectados.\n2. Em apps personalizados, escolha adicionar um app e cole a URL MCP acima.\n3. Entre no Liik e revise as permissões.\n4. No Gemini, digite @ e selecione o app conectado. Depois, você também poderá usá-lo no celular.',
                '1. Di komputer, buka gemini.google.com lalu pilih Setelan → Aplikasi terhubung.\n2. Di aplikasi khusus, pilih tambah aplikasi lalu tempel URL MCP di atas.\n3. Masuk ke Liik dan tinjau izin.\n4. Di Gemini, ketik @ dan pilih aplikasi yang terhubung. Setelah terhubung, aplikasi juga dapat digunakan di ponsel.',
                '١. على الكمبيوتر، افتح gemini.google.com ثم الإعدادات ← التطبيقات المتصلة.\n٢. ضمن التطبيقات المخصصة، أضف تطبيقاً والصق عنوان MCP أعلاه.\n٣. سجّل الدخول إلى Liik وراجع الأذونات.\n٤. في Gemini اكتب @ واختر التطبيق المتصل. بعد الربط يمكنك استخدامه على الهاتف أيضاً.')),
            const SizedBox(height: 8),
            Text(_label(
                context,
                'Google currently limits custom apps to people aged 18+ in the US, using a personal Google account with Gemini history enabled; custom apps are available in English. Availability may change.',
                'Atualmente, o Google limita apps personalizados a maiores de 18 anos nos EUA, com conta pessoal e histórico do Gemini ativado; os apps estão disponíveis em inglês. A disponibilidade pode mudar.',
                'Saat ini Google membatasi aplikasi khusus untuk pengguna berusia 18+ di AS dengan akun pribadi dan riwayat Gemini aktif; aplikasi tersedia dalam bahasa Inggris. Ketersediaan dapat berubah.',
                'تقصر Google التطبيقات المخصصة حالياً على من تبلغ أعمارهم ١٨ عاماً فأكثر في الولايات المتحدة، بحساب شخصي وسجل Gemini مفعّل؛ وهي متاحة بالإنجليزية. قد يتغير التوفر.')),
            const SizedBox(height: 8),
            Text(_label(
                context,
                'Gemini compatibility with Liik has not yet been verified end to end.',
                'A compatibilidade do Gemini com o Liik ainda não foi verificada de ponta a ponta.',
                'Kompatibilitas Gemini dengan Liik belum diuji secara menyeluruh.',
                'لم يُتحقق بعد من توافق Gemini مع Liik بشكل كامل.')),
            TextButton.icon(
              onPressed: () async {
                final opened = await launchUrl(
                    Uri.parse(
                        'https://support.google.com/gemini/answer/17209137'),
                    mode: LaunchMode.externalApplication);
                if (!opened && context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                      content: Text(_label(
                          context,
                          'Could not open the guide.',
                          'Não foi possível abrir o guia.',
                          'Gagal membuka panduan.',
                          'تعذر فتح الدليل.'))));
                }
              },
              icon: const Icon(Icons.open_in_new_rounded),
              label: Text(_label(
                  context,
                  'Google setup guide',
                  'Guia de configuração do Google',
                  'Panduan pengaturan Google',
                  'دليل إعداد Google')),
            ),
          ],
        ),
        ExpansionTile(
          tilePadding: EdgeInsets.zero,
          title: const Text('Codex'),
          children: [
            Text(_label(
                context,
                'On your computer, run these commands and sign in when prompted.',
                'No computador, execute estes comandos e entre quando solicitado.',
                'Di komputer, jalankan perintah ini dan masuk saat diminta.',
                'على الكمبيوتر، شغّل هذه الأوامر وسجّل الدخول عند الطلب.')),
            const SizedBox(height: 8),
            SelectableText(
                'codex mcp add liik --url $endpoint\ncodex mcp login liik',
                textDirection: TextDirection.ltr),
          ],
        ),
        ExpansionTile(
          tilePadding: EdgeInsets.zero,
          title: const Text('Claude Code'),
          children: [
            Text(_label(
                context,
                'Run this command on your computer, then use /mcp to connect.',
                'Execute este comando no computador e use /mcp para conectar.',
                'Jalankan perintah ini di komputer, lalu gunakan /mcp untuk terhubung.',
                'شغّل هذا الأمر على الكمبيوتر، ثم استخدم /mcp للاتصال.')),
            const SizedBox(height: 8),
            SelectableText(
                'claude mcp add --transport http --scope user liik $endpoint',
                textDirection: TextDirection.ltr),
          ],
        ),
        const SizedBox(height: 8),
        Text(
            _label(
                context,
                'Availability depends on your AI provider and client.',
                'A disponibilidade depende do provedor e do aplicativo de IA.',
                'Ketersediaan bergantung pada penyedia dan aplikasi AI.',
                'يعتمد التوفر على مزود وأداة الذكاء الاصطناعي.'),
            style: Theme.of(context).textTheme.bodySmall),
      ],
      for (final entry in platforms.entries)
        if ((entry.value as Map)['ready'] == true &&
            (entry.value as Map)['url'] is String)
          TextButton.icon(
              onPressed: () async {
                final url = Uri.tryParse('${(entry.value as Map)['url']}');
                const hosts = {
                  'chatgpt': 'chatgpt.com',
                  'claude': 'claude.ai',
                  'gemini': 'gemini.google.com'
                };
                if (url == null ||
                    url.scheme != 'https' ||
                    url.host != hosts[entry.key] ||
                    url.hasPort ||
                    url.userInfo.isNotEmpty ||
                    url.hasFragment) {
                  return;
                }
                final opened =
                    await launchUrl(url, mode: LaunchMode.externalApplication);
                if (!opened && context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                      content: Text(_label(
                          context,
                          'Could not open the provider.',
                          'Não foi possível abrir o provedor.',
                          'Gagal membuka penyedia.',
                          'تعذر فتح المزود.'))));
                }
              },
              icon: const Icon(Icons.open_in_new_rounded),
              label: Text('${(entry.value as Map)['name']}')),
    ]));
  }
}

class _ConnectionDetailPage extends StatefulWidget {
  const _ConnectionDetailPage({required this.id});
  final String id;
  @override
  State<_ConnectionDetailPage> createState() => _ConnectionDetailPageState();
}

class _ConnectionDetailPageState extends State<_ConnectionDetailPage> {
  late Future<Map<String, dynamic>> _future = _load();
  Map<String, dynamic>? _record;
  Set<String> _selected = {};
  bool _busy = false;

  String t(String en, String pt, String id, String ar) =>
      _label(context, en, pt, id, ar);

  Future<Map<String, dynamic>> _load() async {
    final response =
        await authGet(Uri.parse('$apiBaseUrl/api/ai-connections/${widget.id}'));
    if (response.statusCode != 200) {
      throw Exception('Could not load connection');
    }
    final data = Map<String, dynamic>.from(
        (jsonDecode(response.body) as Map)['data'] as Map);
    _record = data;
    _selected = Set<String>.from(data['permissions'] as List);
    return data;
  }

  Future<void> _submit({required bool revoke}) async {
    final record = _record;
    if (record == null || _busy) return;
    final before = Set<String>.from(record['permissions'] as List);
    final removed = before.difference(_selected).toList();
    if (!revoke && removed.isEmpty) return;
    final confirmed = await showDialog<bool>(
        context: context,
        builder: (context) => AlertDialog(
              title: Text(revoke
                  ? t('Disconnect assistant?', 'Desconectar assistente?',
                      'Putuskan asisten?', 'قطع اتصال المساعد؟')
                  : t('Remove permissions?', 'Remover permissões?',
                      'Hapus izin?', 'إزالة الأذونات؟')),
              content: SingleChildScrollView(
                  child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                    Text(revoke
                        ? t(
                            'This connection will lose access and its pending proposals will be cancelled.',
                            'Esta conexão perderá acesso e suas propostas pendentes serão canceladas.',
                            'Koneksi akan kehilangan akses dan usulan tertunda akan dibatalkan.',
                            'سيفقد هذا الاتصال الوصول وستُلغى اقتراحاته المعلقة.')
                        : t(
                            'Removing permissions takes effect immediately and cancels affected pending proposals. Appointment share links may stop working.',
                            'A remoção tem efeito imediato e cancela propostas pendentes afetadas. Links de agendamento podem deixar de funcionar.',
                            'Penghapusan langsung berlaku dan membatalkan usulan terkait. Tautan janji mungkin berhenti berfungsi.',
                            'تسري إزالة الأذونات فوراً وتلغي الاقتراحات المتأثرة، وقد تتوقف روابط المواعيد عن العمل.')),
                    if (!revoke) ...[
                      const SizedBox(height: 12),
                      for (final key in removed)
                        Text('• ${_permission(context, key)}')
                    ],
                  ])),
              actions: [
                TextButton(
                    onPressed: () => Navigator.pop(context, false),
                    child: Text(t('Cancel', 'Cancelar', 'Batal', 'إلغاء'))),
                FilledButton(
                    onPressed: () => Navigator.pop(context, true),
                    child: Text(revoke
                        ? t('Disconnect', 'Desconectar', 'Putuskan',
                            'قطع الاتصال')
                        : t('Remove', 'Remover', 'Hapus', 'إزالة')))
              ],
            ));
    if (confirmed != true || !mounted) return;
    setState(() => _busy = true);
    try {
      final uri = Uri.parse(
          '$apiBaseUrl/api/ai-connections/${widget.id}/${revoke ? 'revoke' : 'permissions'}');
      final headers = {
        'Accept': 'application/json',
        'Content-Type': 'application/json'
      };
      final response = revoke
          ? await authPost(uri,
              headers: headers, body: jsonEncode({'confirmed': true}))
          : await authPut(uri,
              headers: headers,
              body: jsonEncode({
                'confirmed': true,
                'permissions': _selected.toList(),
                'version': record['permission_version']
              }));
      if (!mounted) return;
      if (response.statusCode != 200) throw StateError('Save failed');
      final result = Map<String, dynamic>.from(
          (jsonDecode(response.body) as Map)['data'] as Map);
      setState(() {
        _record = result;
        _selected = Set<String>.from(result['permissions'] as List);
        _future = Future.value(result);
      });
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text(revoke
              ? t('Connection disconnected.', 'Conexão desconectada.',
                  'Koneksi terputus.', 'تم قطع الاتصال.')
              : t('Permissions updated.', 'Permissões atualizadas.',
                  'Izin diperbarui.', 'تم تحديث الأذونات.'))));
    } catch (_) {
      if (!mounted) return;
      setState(() => _future = _load());
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text(t(
              'Could not update. Reload and try again.',
              'Não foi possível atualizar. Recarregue e tente novamente.',
              'Gagal memperbarui. Muat ulang dan coba lagi.',
              'تعذر التحديث. أعد التحميل وحاول مجدداً.'))));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) => StudioScaffold(
      appBar: AppBar(
          title: Text(t('Connection details', 'Detalhes da conexão',
              'Detail koneksi', 'تفاصيل الاتصال'))),
      body: FutureBuilder<Map<String, dynamic>>(
          future: _future,
          builder: (context, snapshot) {
            if (snapshot.connectionState != ConnectionState.done) {
              return const Center(child: CircularProgressIndicator());
            }
            if (snapshot.hasError || !snapshot.hasData) {
              return Center(
                  child: TextButton(
                      onPressed: () => setState(() => _future = _load()),
                      child: Text(t(
                          'Could not load. Retry',
                          'Não foi possível carregar. Tentar novamente',
                          'Gagal memuat. Coba lagi',
                          'تعذر التحميل. حاول مجددًا'))));
            }
            final record = snapshot.data!;
            final active = record['status'] == 'active';
            final original = Set<String>.from(record['permissions'] as List);
            final enabled = record['management_enabled'] == true;
            final canEdit =
                active && enabled && record['can_edit_permissions'] == true;
            return ListView(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
                children: [
                  AiPanel(
                      child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                        Text('${record['name']}',
                            style: Theme.of(context)
                                .textTheme
                                .headlineSmall
                                ?.copyWith(fontWeight: FontWeight.w700)),
                        const SizedBox(height: 8),
                        Text(_status(context, '${record['status']}')),
                        const SizedBox(height: 10),
                        Text(
                            '${t('Type', 'Tipo', 'Jenis', 'النوع')}: ${record['authentication_type'] == 'oauth' ? t('Account', 'Conta', 'Akun', 'حساب') : t('Manual key', 'Chave manual', 'Kunci manual', 'مفتاح يدوي')}'),
                        Text(
                            '${t('Last used', 'Último uso', 'Terakhir digunakan', 'آخر استخدام')}: ${_date(context, record['last_used_at'])}'),
                        Text(
                            '${t('Expires', 'Expira', 'Kedaluwarsa', 'ينتهي')}: ${_date(context, record['expires_at'])}'),
                        Text(
                            '${t('Pending proposals', 'Propostas pendentes', 'Usulan tertunda', 'الاقتراحات المعلقة')}: ${record['pending_count'] ?? 0}'),
                      ])),
                  const SizedBox(height: 16),
                  AiPanel(
                      child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                        Text(t('Permissions', 'Permissões', 'Izin', 'الأذونات'),
                            style: Theme.of(context)
                                .textTheme
                                .titleLarge
                                ?.copyWith(fontWeight: FontWeight.w700)),
                        const SizedBox(height: 6),
                        Text(t(
                            'Basic page access is included. Changes still require your approval.',
                            'O acesso básico à página está incluído. Alterações exigem sua aprovação.',
                            'Akses dasar halaman disertakan. Perubahan tetap memerlukan persetujuan Anda.',
                            'يتضمن الوصول الأساسي للصفحة. لا تزال التغييرات تتطلب موافقتك.')),
                        if (original.isEmpty)
                          Padding(
                              padding: const EdgeInsets.only(top: 12),
                              child: Text(t(
                                  'No additional permissions.',
                                  'Nenhuma permissão adicional.',
                                  'Tidak ada izin tambahan.',
                                  'لا توجد أذونات إضافية.'))),
                        for (final key in original)
                          CheckboxListTile(
                              contentPadding: EdgeInsets.zero,
                              controlAffinity: ListTileControlAffinity.leading,
                              title: Text(_permission(context, key)),
                              value: _selected.contains(key),
                              onChanged: canEdit && !_busy
                                  ? (value) => setState(() {
                                        if (value == true) {
                                          _selected.add(key);
                                        } else {
                                          _selected.remove(key);
                                        }
                                      })
                                  : null),
                        if (active && !enabled)
                          Text(t(
                              'Permission changes are currently unavailable.',
                              'As alterações de permissões estão indisponíveis.',
                              'Perubahan izin saat ini tidak tersedia.',
                              'تغيير الأذونات غير متاح حالياً.')),
                        if (active && enabled && !canEdit)
                          Text(t(
                              'Some permissions require Studio to manage.',
                              'Algumas permissões devem ser gerenciadas no Studio.',
                              'Beberapa izin harus dikelola di Studio.',
                              'تتطلب بعض الأذونات إدارتها في Studio.')),
                        if (active && record['authentication_type'] == 'oauth')
                          Text(t(
                              'To add permissions, reconnect from your AI assistant.',
                              'Para adicionar permissões, reconecte pelo assistente de IA.',
                              'Untuk menambah izin, hubungkan kembali dari asisten AI.',
                              'لإضافة أذونات، أعد الاتصال من مساعد الذكاء الاصطناعي.')),
                        if (active && record['authentication_type'] != 'oauth')
                          Text(t(
                              'To add permissions, use Liik Studio.',
                              'Para adicionar permissões, use o Liik Studio.',
                              'Untuk menambah izin, gunakan Liik Studio.',
                              'لإضافة أذونات، استخدم Liik Studio.')),
                        if (canEdit)
                          FilledButton(
                              onPressed: _busy ||
                                      original.difference(_selected).isEmpty
                                  ? null
                                  : () => _submit(revoke: false),
                              child: Text(t('Save changes', 'Salvar alterações',
                                  'Simpan perubahan', 'حفظ التغييرات'))),
                      ])),
                  if (active) ...[
                    const SizedBox(height: 16),
                    OutlinedButton.icon(
                        onPressed: _busy ? null : () => _submit(revoke: true),
                        icon: const Icon(Icons.link_off_rounded),
                        label: Text(t('Disconnect', 'Desconectar', 'Putuskan',
                            'قطع الاتصال')))
                  ],
                ]);
          }));
}
