import '../widgets/studio_scaffold.dart';
import 'dart:io';
import 'dart:typed_data';

import 'package:file_selector/file_selector.dart';
import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../auth.dart';
import '../l10n/app_localizations.dart';
import '../services/customer_csv_api.dart';
import '../widgets/studio_page.dart';

class CustomerCsvPage extends StatefulWidget {
  const CustomerCsvPage(
      {super.key,
      this.search = '',
      this.startsWith,
      this.selectFile,
      this.shareFile});

  final String search;
  final String? startsWith;
  final Future<XFile?> Function()? selectFile;
  final Future<void> Function(Uint8List bytes, String name, Rect origin)?
      shareFile;

  @override
  State<CustomerCsvPage> createState() => _CustomerCsvPageState();
}

class _CustomerCsvPageState extends State<CustomerCsvPage> {
  final _api = CustomerCsvApi();
  final _formKey = GlobalKey<FormState>();
  Uint8List? _bytes;
  String? _filename;
  Map<String, dynamic>? _preview;
  final Map<String, int?> _mapping = {};
  bool _busy = false;
  String? _error;
  AppLocalizations get loc => AppLocalizations.of(context);
  static const _fields = [
    'name',
    'phone',
    'country',
    'email',
    'address',
    'notes'
  ];
  static const _required = ['name'];

  String _label(String field) => switch (field) {
        'name' => loc.customersName,
        'phone' => loc.customersPhone,
        'country' => loc.customerCsvCountry,
        'email' => loc.customersEmail,
        'address' => loc.customersAddress,
        _ => loc.customersNotes,
      };

  String _failure(Object error) {
    if (error is AuthRequiredException) return loc.customersSessionMissing;
    if (error is CustomerCsvException && error.toString().isNotEmpty) {
      return error.toString();
    }
    return loc.customerCsvFailed;
  }

  Future<void> _chooseFile() async {
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final file = await (widget.selectFile?.call() ??
          openFile(acceptedTypeGroups: const [
            XTypeGroup(label: 'CSV', extensions: [
              'csv',
              'txt'
            ], mimeTypes: [
              'text/csv',
              'text/plain',
              'application/csv'
            ], uniformTypeIdentifiers: [
              'public.comma-separated-values-text',
              'public.plain-text'
            ]),
          ]));
      if (!mounted || file == null) return;
      if (await file.length() > 2048 * 1024) {
        throw CustomerCsvException(loc.customerCsvFileLimit, {}, 422);
      }
      if (!RegExp(r'\.(csv|txt)$', caseSensitive: false).hasMatch(file.name)) {
        throw CustomerCsvException(loc.customerCsvFileLimit, {}, 422);
      }
      final bytes = await file.readAsBytes();
      if (!mounted) return;
      setState(() {
        _bytes = bytes;
        _filename = file.name;
        _preview = null;
        _mapping.clear();
      });
      await _loadPreview();
    } catch (error) {
      if (mounted) setState(() => _error = _failure(error));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _loadPreview() async {
    final preview = await _api.preview(_bytes!, _filename!);
    if (!mounted) return;
    final headers = List<String>.from(preview['headers'] as List);
    final proposed = Map<String, dynamic>.from(preview['mapping'] as Map);
    setState(() {
      _preview = preview;
      _mapping.clear();
      for (final field in _fields) {
        final index = int.tryParse('${proposed[field]}');
        _mapping[field] = index != null && index >= 0 && index < headers.length
            ? index
            : null;
      }
    });
  }

  Future<void> _retryPreview() async {
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await _loadPreview();
    } catch (error) {
      if (mounted) setState(() => _error = _failure(error));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _import() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final result = await _api.import(
          _bytes!, _filename!, _preview!['preview_token'] as String, _mapping);
      if (mounted) Navigator.of(context).pop(result);
    } catch (error) {
      if (mounted) {
        setState(() {
          _error = _failure(error);
          if (error is CustomerCsvException && error.needsPreview) {
            _preview = null;
          }
        });
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _download(BuildContext source, {bool template = false}) async {
    final box = source.findRenderObject() as RenderBox;
    final origin = box.localToGlobal(Offset.zero) & box.size;
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final bytes = await _api.download(
          template: template,
          search: widget.search,
          startsWith: widget.startsWith);
      if (!mounted) return;
      final filename = template
          ? 'clients-template.csv'
          : 'clients-${DateTime.now().toIso8601String().substring(0, 10)}.csv';
      if (widget.shareFile != null) {
        await widget.shareFile!(bytes, filename, origin);
      } else {
        final directory = await getTemporaryDirectory();
        final file = File('${directory.path}/$filename');
        await file.writeAsBytes(bytes, flush: true);
        if (!mounted) return;
        await Share.shareXFiles([XFile(file.path, mimeType: 'text/csv')],
            sharePositionOrigin: origin);
      }
    } catch (error) {
      if (mounted) setState(() => _error = _failure(error));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final headers = List<String>.from(_preview?['headers'] ?? []);
    final samples = List<dynamic>.from(_preview?['samples'] ?? []);
    return PopScope(
      canPop: !_busy,
      child: StudioScaffold(
        navigationIndex: 2,
        backgroundColor: StudioPageStyle.background,
        appBar: AppBar(
            title: Text(loc.customerCsvTitle),
            backgroundColor: StudioPageStyle.background),
        body: SafeArea(
            child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(loc.customerCsvIntro,
                          style: const TextStyle(
                              color: StudioPageStyle.secondary, height: 1.5)),
                      const SizedBox(height: 16),
                      Wrap(spacing: 8, runSpacing: 8, children: [
                        Builder(
                            builder: (source) => OutlinedButton.icon(
                                onPressed:
                                    _busy ? null : () => _download(source),
                                icon: const Icon(Icons.ios_share),
                                label: Text(loc.customerCsvExport))),
                        Builder(
                            builder: (source) => TextButton.icon(
                                onPressed: _busy
                                    ? null
                                    : () => _download(source, template: true),
                                icon: const Icon(Icons.download_outlined),
                                label: Text(loc.customerCsvTemplate))),
                      ]),
                      const SizedBox(height: 16),
                      Card(
                          color: StudioPageStyle.surface,
                          margin: EdgeInsets.zero,
                          child: Padding(
                              padding: const EdgeInsets.all(16),
                              child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.stretch,
                                  children: [
                                    Text(loc.customerCsvImport,
                                        style: Theme.of(context)
                                            .textTheme
                                            .titleLarge),
                                    const SizedBox(height: 8),
                                    Text(loc.customerCsvFileLimit,
                                        style: const TextStyle(
                                            color: StudioPageStyle.secondary)),
                                    const SizedBox(height: 16),
                                    if (_filename != null)
                                      Padding(
                                          padding:
                                              const EdgeInsets.only(bottom: 8),
                                          child: Text(_filename!,
                                              style: const TextStyle(
                                                  fontWeight:
                                                      FontWeight.w600))),
                                    OutlinedButton.icon(
                                        key: const ValueKey('csv-select-file'),
                                        onPressed: _busy ? null : _chooseFile,
                                        icon: const Icon(
                                            Icons.upload_file_outlined),
                                        label: Text(_filename == null
                                            ? loc.customerCsvChoose
                                            : loc.customerCsvChange)),
                                    if (_bytes != null &&
                                        _preview == null &&
                                        !_busy)
                                      TextButton(
                                          onPressed: _retryPreview,
                                          child: Text(loc.customerCsvPreview)),
                                  ]))),
                      if (_busy)
                        Padding(
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            child: Column(children: [
                              const LinearProgressIndicator(),
                              const SizedBox(height: 8),
                              Text(loc.customerCsvProcessing),
                            ])),
                      if (_error != null)
                        Padding(
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            child: Semantics(
                                liveRegion: true,
                                child: Text(_error!,
                                    style: const TextStyle(
                                        color: StudioPageStyle.danger)))),
                      if (_preview != null) ...[
                        const SizedBox(height: 20),
                        Text(loc.customerCsvMapping,
                            style: Theme.of(context).textTheme.titleLarge),
                        const SizedBox(height: 8),
                        Text(loc.customerCsvMappingHelp),
                        const SizedBox(height: 16),
                        Form(
                            key: _formKey,
                            child: Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  for (final field in _fields)
                                    Padding(
                                        padding:
                                            const EdgeInsets.only(bottom: 16),
                                        child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              DropdownButtonFormField<int>(
                                                  key: ValueKey(
                                                      'csv-mapping-$field'),
                                                  initialValue: _mapping[field],
                                                  isExpanded: true,
                                                  decoration: InputDecoration(
                                                      labelText:
                                                          '${_label(field)}${_required.contains(field) ? ' *' : ''}',
                                                      border:
                                                          const OutlineInputBorder(),
                                                      filled: true,
                                                      fillColor: StudioPageStyle
                                                          .surface),
                                                  items: [
                                                    DropdownMenuItem<int>(
                                                        value: null,
                                                        child: Text(loc
                                                            .customerCsvUnmapped)),
                                                    for (var index = 0;
                                                        index < headers.length;
                                                        index++)
                                                      DropdownMenuItem(
                                                          value: index,
                                                          child: Text(
                                                              '${index + 1}. ${headers[index]}',
                                                              overflow:
                                                                  TextOverflow
                                                                      .ellipsis))
                                                  ],
                                                  onChanged: _busy
                                                      ? null
                                                      : (value) => setState(
                                                          () =>
                                                              _mapping[field] =
                                                                  value),
                                                  validator: (value) {
                                                    if (value == null) {
                                                      return _required
                                                              .contains(field)
                                                          ? loc
                                                              .customerCsvRequired
                                                          : null;
                                                    }
                                                    if (_mapping.values
                                                            .where((other) =>
                                                                other == value)
                                                            .length >
                                                        1) {
                                                      return loc
                                                          .customerCsvDuplicate;
                                                    }
                                                    return null;
                                                  }),
                                              if (_mapping[field] != null)
                                                Padding(
                                                    padding:
                                                        const EdgeInsets.only(
                                                            top: 6),
                                                    child: Text(
                                                        '${loc.customerCsvSamples}: ${samples.map((row) => (row as List)[_mapping[field]!]).where((value) => value.toString().isNotEmpty).join(' · ')}',
                                                        style: const TextStyle(
                                                            fontSize: 12,
                                                            color: StudioPageStyle
                                                                .secondary))),
                                            ])),
                                  Text(loc.customerCsvSafeHint,
                                      style: const TextStyle(
                                          color: StudioPageStyle.secondary)),
                                  const SizedBox(height: 12),
                                  FilledButton.icon(
                                      key: const ValueKey('csv-import'),
                                      onPressed: _busy ? null : _import,
                                      icon: const Icon(
                                          Icons.file_download_outlined),
                                      label: Text(loc.customerCsvImport)),
                                ])),
                      ],
                    ]))),
      ),
    );
  }
}
