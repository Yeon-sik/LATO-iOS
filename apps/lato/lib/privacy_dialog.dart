import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'lato_layout.dart';
import 'morning_reminder.dart';
import 'store_info.dart';

class PrivacyDialog extends StatelessWidget {
  const PrivacyDialog({required this.info, required this.personal, super.key});

  final StoreInfo? info;
  final bool personal;

  @override
  Widget build(BuildContext context) {
    final details = info;
    final heading = Theme.of(context).textTheme.titleSmall;
    return AlertDialog(
      title: const Text('개인정보 처리 안내'),
      content: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (final item in privacySections(
              apple: latoIsIOS,
              android: MorningReminderRow.supported,
              personal: personal,
            )) ...[
              Text(item.title, style: heading),
              const SizedBox(height: 4),
              Text(item.body),
              const SizedBox(height: 16),
            ],
            const Text(purposeNotice),
            if (details != null) ...[
              const SizedBox(height: 16),
              Text('운영 및 문의', style: heading),
              Text('${details.operatorName} · 시행일 ${details.effectiveDate}'),
              SelectableText(details.email),
              Text(details.retention),
              const Text(supportNotice),
              _ExternalLink('개인정보 처리방침', details.policyUrl),
              _ExternalLink('고객 지원', details.supportUrl),
            ],
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('닫기'),
        ),
      ],
    );
  }
}

class _ExternalLink extends StatefulWidget {
  const _ExternalLink(this.label, this.url);

  final String label;
  final String url;

  @override
  State<_ExternalLink> createState() => _ExternalLinkState();
}

class _ExternalLinkState extends State<_ExternalLink> {
  bool failed = false;

  Future<void> _open() async {
    var opened = false;
    try {
      opened =
          await const MethodChannel('lato/public_links')
              .invokeMethod<bool>('open', widget.url) ??
          false;
    } on PlatformException {
      // Keep the URL available for browsers outside the app.
    } on MissingPluginException {
      // Unsupported platform.
    }
    if (mounted) setState(() => failed = !opened);
  }

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      TextButton.icon(
        onPressed: _open,
        icon: const Icon(Icons.open_in_new),
        label: Text(widget.label),
      ),
      if (failed) SelectableText('브라우저에서 열어 주세요.\n${widget.url}'),
    ],
  );
}
