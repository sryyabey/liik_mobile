import 'dart:convert';

import 'package:flutter/material.dart';

import '../billing/premium_page.dart';
import '../l10n/app_localizations.dart';

String aiText(
        BuildContext context, String en, String pt, String id, String ar) =>
    switch (Localizations.localeOf(context).languageCode) {
      'pt' => pt,
      'id' => id,
      'ar' => ar,
      _ => en,
    };

class AiPlanPanel extends StatelessWidget {
  const AiPlanPanel({super.key, required this.plan, this.onReturn});
  final Map plan;
  final VoidCallback? onReturn;

  @override
  Widget build(BuildContext context) {
    final premium = plan['plan'] == 'premium';
    final active = plan['active_connections'];
    final connectionLimit = plan['connection_limit'];
    final used = plan['monthly_changes_used'];
    final limit = plan['monthly_changes_limit'];
    final timezone = plan['timezone'];
    final offers = plan['plans'];
    return AiPanel(
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(
            premium
                ? 'Premium'
                : aiText(context, 'Free plan', 'Plano gratuito', 'Paket gratis',
                    'الخطة المجانية'),
            style: Theme.of(context)
                .textTheme
                .titleMedium
                ?.copyWith(fontWeight: FontWeight.w700)),
        const SizedBox(height: 8),
        Text(aiText(
            context,
            'Active connections: $active / $connectionLimit',
            'Conexões ativas: $active / $connectionLimit',
            'Koneksi aktif: $active / $connectionLimit',
            'الاتصالات النشطة: $active / $connectionLimit')),
        const SizedBox(height: 4),
        Text(premium
            ? aiText(
                context,
                'No monthly MCP change limit',
                'Sem limite mensal de alterações MCP',
                'Tanpa batas bulanan perubahan MCP',
                'بلا حد شهري لتغييرات MCP')
            : aiText(
                context,
                'Approved changes this month: $used / $limit',
                'Alterações aprovadas neste mês: $used / $limit',
                'Perubahan disetujui bulan ini: $used / $limit',
                'التغييرات المعتمدة هذا الشهر: $used / $limit')),
        if (!premium) ...[
          const SizedBox(height: 4),
          Text(aiText(
              context,
              'Resets monthly in $timezone. Custom bio design requires Premium.',
              'Renova mensalmente no fuso $timezone. O design de bio personalizado requer Premium.',
              'Direset setiap bulan di $timezone. Desain bio khusus memerlukan Premium.',
              'يتجدد شهرياً حسب $timezone. يتطلب تصميم الصفحة المخصص اشتراك Premium.')),
          TextButton(
              onPressed: () async {
                await openPremium(context);
                if (context.mounted) onReturn?.call();
              },
              child: Text(AppLocalizations.of(context).premiumUpgrade)),
        ],
        if (offers is Map && offers['free'] is Map && offers['premium'] is Map)
          _AiPlanDetails(offers: offers, timezone: '$timezone'),
      ]),
    );
  }
}

class _AiPlanDetails extends StatelessWidget {
  const _AiPlanDetails({required this.offers, required this.timezone});
  final Map offers;
  final String timezone;

  @override
  Widget build(BuildContext context) {
    final free = offers['free'] as Map;
    final premium = offers['premium'] as Map;
    final freeConnections = free['connections'];
    final freeChanges = free['monthly_changes'];
    final paidConnections = premium['connections'];
    final colors = Theme.of(context).colorScheme;
    Widget feature(String value) => Padding(
          padding: const EdgeInsets.only(top: 6),
          child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Icon(Icons.check_circle_outline, size: 16, color: colors.primary),
            const SizedBox(width: 8),
            Expanded(child: Text(value)),
          ]),
        );
    Widget offer(String title, List<String> features,
            {bool highlighted = false}) =>
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: highlighted
                ? colors.primaryContainer.withValues(alpha: .35)
                : colors.surface,
            border: Border.all(color: colors.outlineVariant),
            borderRadius: BorderRadius.circular(12),
          ),
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(title,
                style: Theme.of(context)
                    .textTheme
                    .titleSmall
                    ?.copyWith(fontWeight: FontWeight.w700)),
            for (final item in features) feature(item),
          ]),
        );
    return ExpansionTile(
      tilePadding: EdgeInsets.zero,
      childrenPadding: const EdgeInsets.only(bottom: 4),
      title: Text(
          aiText(
              context,
              'Compare plans and limits',
              'Comparar planos e limites',
              'Bandingkan paket dan batas',
              'مقارنة الخطط والحدود'),
          style: Theme.of(context).textTheme.labelLarge),
      children: [
        offer(aiText(context, 'Free', 'Gratuito', 'Gratis', 'مجاني'), [
          aiText(
              context,
              '$freeConnections active AI connection',
              '$freeConnections conexão de IA ativa',
              '$freeConnections koneksi AI aktif',
              '$freeConnections اتصال ذكاء اصطناعي نشط'),
          aiText(
              context,
              '$freeChanges approved changes per month',
              '$freeChanges alterações aprovadas por mês',
              '$freeChanges perubahan disetujui per bulan',
              '$freeChanges تغييرات معتمدة شهرياً'),
          aiText(
              context,
              'Profile, SEO, links and scheduling with your chosen permissions',
              'Perfil, SEO, links e agenda com as permissões escolhidas',
              'Profil, SEO, tautan, dan jadwal sesuai izin pilihan Anda',
              'الملف الشخصي وSEO والروابط والمواعيد حسب الصلاحيات التي تختارها'),
        ]),
        const SizedBox(height: 10),
        offer(
            'Premium',
            [
              aiText(
                  context,
                  'Up to $paidConnections active AI connections',
                  'Até $paidConnections conexões de IA ativas',
                  'Hingga $paidConnections koneksi AI aktif',
                  'حتى $paidConnections اتصالات ذكاء اصطناعي نشطة'),
              aiText(
                  context,
                  'No monthly MCP change limit',
                  'Sem limite mensal de alterações MCP',
                  'Tanpa batas bulanan perubahan MCP',
                  'بلا حد شهري لتغييرات MCP'),
              aiText(
                  context,
                  'Custom bio designs prepared by your assistant',
                  'Designs de bio personalizados preparados pelo assistente',
                  'Desain bio khusus yang disiapkan asisten Anda',
                  'تصاميم صفحة شخصية مخصصة يُعدّها مساعدك'),
            ],
            highlighted: true),
        const SizedBox(height: 14),
        Text(
            aiText(context, 'What counts?', 'O que é contabilizado?',
                'Apa yang dihitung?', 'ما الذي يُحتسب؟'),
            style: Theme.of(context)
                .textTheme
                .titleSmall
                ?.copyWith(fontWeight: FontWeight.w700)),
        const SizedBox(height: 6),
        Text(aiText(
            context,
            'Only approved changes that are successfully applied use your allowance. Reading, rejected proposals and failed changes do not. Permitted share links are separate actions.',
            'Somente alterações aprovadas e aplicadas com sucesso usam seu limite. Leituras, propostas rejeitadas e alterações com falha não contam. Links de compartilhamento permitidos são ações separadas.',
            'Hanya perubahan yang disetujui dan berhasil diterapkan yang memakai kuota. Pembacaan, usulan ditolak, dan perubahan gagal tidak dihitung. Tautan berbagi yang diizinkan adalah tindakan terpisah.',
            'تُحتسب فقط التغييرات المعتمدة والمطبقة بنجاح. لا تُحتسب القراءة أو المقترحات المرفوضة أو التغييرات الفاشلة. روابط المشاركة المسموح بها إجراءات منفصلة.')),
        const SizedBox(height: 8),
        Text(aiText(
            context,
            'The free allowance resets on the first day of each month in $timezone.',
            'O limite gratuito é renovado no primeiro dia de cada mês em $timezone.',
            'Kuota gratis diperbarui pada hari pertama setiap bulan di $timezone.',
            'يتجدد الحد المجاني في اليوم الأول من كل شهر حسب $timezone.')),
        const SizedBox(height: 8),
        Text(aiText(
            context,
            'Supported changes require your approval. Custom bio designs are reviewed in Studio. Other Liik features may have their own plan limits.',
            'Alterações compatíveis exigem sua aprovação. Designs de bio personalizados são revisados no Studio. Outros recursos do Liik podem ter limites próprios.',
            'Perubahan yang didukung memerlukan persetujuan Anda. Desain bio khusus ditinjau di Studio. Fitur Liik lainnya mungkin memiliki batas paket tersendiri.',
            'تتطلب التغييرات المدعومة موافقتك. تُراجع تصاميم الصفحة المخصصة في Studio. قد تخضع ميزات Liik الأخرى لحدود خاصة بها.')),
        const SizedBox(height: 8),
        Text(aiText(
            context,
            'Your AI assistant provider may charge separately.',
            'O provedor do seu assistente de IA pode cobrar separadamente.',
            'Penyedia asisten AI Anda mungkin mengenakan biaya terpisah.',
            'قد يفرض مزود مساعد الذكاء الاصطناعي رسوماً منفصلة.')),
      ],
    );
  }
}

String aiOperation(BuildContext context, String value) {
  final words = switch (value) {
    'appointment.create' => [
        'New appointment',
        'Novo agendamento',
        'Janji baru',
        'موعد جديد'
      ],
    'appointment.update' => [
        'Update appointment',
        'Atualizar agendamento',
        'Ubah janji',
        'تحديث موعد'
      ],
    'appointment.cancel' => [
        'Cancel appointment',
        'Cancelar agendamento',
        'Batalkan janji',
        'إلغاء موعد'
      ],
    'customer.create' => [
        'New customer',
        'Novo cliente',
        'Pelanggan baru',
        'عميل جديد'
      ],
    'working_hours.update' => [
        'Update working hours',
        'Atualizar horário de trabalho',
        'Ubah jam kerja',
        'تحديث ساعات العمل'
      ],
    'holiday.change' => [
        'Update time off',
        'Atualizar folgas',
        'Ubah hari libur',
        'تحديث الإجازات'
      ],
    'profile.update' => [
        'Update profile',
        'Atualizar perfil',
        'Ubah profil',
        'تحديث الملف الشخصي'
      ],
    'theme.custom' => [
        'Custom design',
        'Design personalizado',
        'Desain khusus',
        'تصميم مخصص'
      ],
    'theme.apply' => [
        'Change theme',
        'Alterar tema',
        'Ubah tema',
        'تغيير المظهر'
      ],
    'seo.update' => [
        'Update search settings',
        'Atualizar configurações de busca',
        'Ubah pengaturan pencarian',
        'تحديث إعدادات البحث'
      ],
    'link.create' => [
        'Add link',
        'Adicionar link',
        'Tambah tautan',
        'إضافة رابط'
      ],
    'link.update' => [
        'Update link',
        'Atualizar link',
        'Ubah tautan',
        'تحديث الرابط'
      ],
    'link.delete' => [
        'Remove link',
        'Remover link',
        'Hapus tautan',
        'حذف الرابط'
      ],
    _ => null,
  };
  return words == null
      ? aiHumanize(value)
      : aiText(context, words[0], words[1], words[2], words[3]);
}

String aiHumanize(String value) {
  final words = value.replaceAll(RegExp(r'[._-]+'), ' ').trim();
  return words.isEmpty ? '—' : '${words[0].toUpperCase()}${words.substring(1)}';
}

String aiStatus(BuildContext context, String value) => switch (value) {
      'pending' => aiText(context, 'Awaiting review', 'Aguardando revisão',
          'Menunggu tinjauan', 'بانتظار المراجعة'),
      'applied' =>
        aiText(context, 'Applied', 'Aplicada', 'Diterapkan', 'تم التطبيق'),
      'cancelled' ||
      'rejected' =>
        aiText(context, 'Rejected', 'Rejeitada', 'Ditolak', 'مرفوض'),
      'expired' =>
        aiText(context, 'Expired', 'Expirada', 'Kedaluwarsa', 'منتهي الصلاحية'),
      'failed' => aiText(context, 'Failed', 'Falhou', 'Gagal', 'فشل'),
      _ => aiHumanize(value),
    };

IconData aiIcon(String operation) {
  if (operation.startsWith('appointment.')) {
    return Icons.calendar_month_outlined;
  }
  if (operation.startsWith('customer.')) return Icons.person_outline_rounded;
  if (operation.startsWith('working_hours.') ||
      operation.startsWith('holiday.')) {
    return Icons.schedule_rounded;
  }
  if (operation.startsWith('theme.')) return Icons.palette_outlined;
  if (operation.startsWith('link.')) return Icons.link_rounded;
  return Icons.auto_awesome_outlined;
}

class AiStatusChip extends StatelessWidget {
  const AiStatusChip({super.key, required this.status});
  final String status;
  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final color = switch (status) {
      'pending' => colors.primary,
      'applied' => const Color(0xff37a878),
      'cancelled' || 'rejected' || 'failed' => colors.error,
      _ => colors.onSurfaceVariant,
    };
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
          color: color.withValues(alpha: .12),
          borderRadius: BorderRadius.circular(20)),
      child: Text(aiStatus(context, status),
          style: Theme.of(context)
              .textTheme
              .labelMedium
              ?.copyWith(color: color, fontWeight: FontWeight.w700)),
    );
  }
}

class AiPanel extends StatelessWidget {
  const AiPanel(
      {super.key,
      required this.child,
      this.padding = const EdgeInsets.all(16)});
  final Widget child;
  final EdgeInsetsGeometry padding;
  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Container(
      padding: padding,
      decoration: BoxDecoration(
          color: colors.surfaceContainerLow,
          border:
              Border.all(color: colors.outlineVariant.withValues(alpha: .5)),
          borderRadius: BorderRadius.circular(18)),
      child: Material(type: MaterialType.transparency, child: child),
    );
  }
}

String _fieldName(BuildContext context, String key) {
  final labels = switch (key) {
    'name' => ['Name', 'Nome', 'Nama', 'الاسم'],
    'customer_name' => ['Customer', 'Cliente', 'Pelanggan', 'العميل'],
    'customer_id' => [
        'Customer ID',
        'ID do cliente',
        'ID pelanggan',
        'معرّف العميل'
      ],
    'appointment_ids' => [
        'Appointment IDs',
        'IDs dos agendamentos',
        'ID janji',
        'معرّفات المواعيد'
      ],
    'date' => ['Date', 'Data', 'Tanggal', 'التاريخ'],
    'time' => ['Time', 'Horário', 'Waktu', 'الوقت'],
    'times' => ['Times', 'Horários', 'Waktu', 'الأوقات'],
    'duration_minutes' => [
        'Duration (minutes)',
        'Duração (minutos)',
        'Durasi (menit)',
        'المدة (دقائق)'
      ],
    'status' => ['Status', 'Estado', 'Status', 'الحالة'],
    'timezone' => [
        'Time zone',
        'Fuso horário',
        'Zona waktu',
        'المنطقة الزمنية'
      ],
    'sms_notification' => [
        'SMS notification',
        'Notificação por SMS',
        'Notifikasi SMS',
        'إشعار SMS'
      ],
    'phone' => ['Phone', 'Telefone', 'Telepon', 'الهاتف'],
    'email' => ['Email', 'E-mail', 'Email', 'البريد الإلكتروني'],
    'id' => ['ID', 'ID', 'ID', 'المعرّف'],
    _ => null,
  };
  return labels == null
      ? aiHumanize(key)
      : aiText(context, labels[0], labels[1], labels[2], labels[3]);
}

String _value(BuildContext context, Object? value) {
  if (value == null) return '—';
  if (value is bool) {
    return value
        ? aiText(context, 'Yes', 'Sim', 'Ya', 'نعم')
        : aiText(context, 'No', 'Não', 'Tidak', 'لا');
  }
  return value.toString();
}

/// Renders every supplied field, including unknown and nested fields.
class AiDataPanel extends StatelessWidget {
  const AiDataPanel({super.key, required this.title, required this.data});
  final String title;
  final Object? data;
  @override
  Widget build(BuildContext context) => AiPanel(
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(title,
            style: Theme.of(context)
                .textTheme
                .titleMedium
                ?.copyWith(fontWeight: FontWeight.w700)),
        const SizedBox(height: 12),
        _AiValue(data: data),
      ]));
}

class _AiValue extends StatelessWidget {
  const _AiValue({required this.data, this.depth = 0});
  final Object? data;
  final int depth;
  @override
  Widget build(BuildContext context) {
    final value = data;
    if (value is Map && value.isNotEmpty) {
      return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        for (final entry in value.entries)
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child:
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(_fieldName(context, entry.key.toString()),
                  style: Theme.of(context).textTheme.labelMedium?.copyWith(
                      color: Theme.of(context).colorScheme.onSurfaceVariant)),
              const SizedBox(height: 3),
              if (entry.key == 'avatar' &&
                  entry.value is String &&
                  (entry.value as String).startsWith('data:image/'))
                Image.memory(
                    base64Decode((entry.value as String).split(',').last),
                    width: 160,
                    height: 160,
                    fit: BoxFit.contain)
              else if (entry.key == 'avatar' &&
                  entry.value is String &&
                  (entry.value as String).startsWith('https://'))
                Image.network(entry.value as String,
                    width: 160, height: 160, fit: BoxFit.contain)
              else
                _AiValue(data: entry.value, depth: depth + 1),
            ]),
          ),
      ]);
    }
    if (value is List && value.isNotEmpty) {
      if (value.every((item) => item is! Map && item is! List)) {
        return SelectableText(
            value.map((item) => _value(context, item)).join(', '));
      }
      return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        for (var index = 0; index < value.length; index++)
          Padding(
            padding: const EdgeInsets.only(top: 4, bottom: 8),
            child: AiPanel(
                padding: const EdgeInsets.all(12),
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('${index + 1}',
                          style: Theme.of(context).textTheme.labelSmall),
                      const SizedBox(height: 6),
                      _AiValue(data: value[index], depth: depth + 1),
                    ])),
          ),
      ]);
    }
    if (value is Map || value is List) {
      return Text(aiText(context, 'None', 'Nenhum', 'Tidak ada', 'لا شيء'));
    }
    return SelectableText(_value(context, value));
  }
}
