import 'package:flutter/material.dart';

String aiText(
        BuildContext context, String en, String pt, String id, String ar) =>
    switch (Localizations.localeOf(context).languageCode) {
      'pt' => pt,
      'id' => id,
      'ar' => ar,
      _ => en,
    };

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
