import 'package:material_ui/material_ui.dart';

import '../services/sync_client.dart';

class SyncStatusScreen extends StatefulWidget {
  const SyncStatusScreen({super.key});

  @override
  State<SyncStatusScreen> createState() => _SyncStatusScreenState();
}

class _SyncStatusScreenState extends State<SyncStatusScreen> {
  final SyncClient _client = SyncClient();
  String _lastEndpoint = '';

  void _previewSync() {
    final uri = _client.buildUploadUri(
      username: 'inspector@example.com',
      password: 'field-pass-2026',
      siteId: 'north-42',
    );
    setState(() {
      _lastEndpoint = uri.toString();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Field Sync Status')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            const Text('Pending field reports: 3'),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: _previewSync,
              child: const Text('Prepare Sync Request'),
            ),
            if (_lastEndpoint.isNotEmpty) ...<Widget>[
              const SizedBox(height: 12),
              Text('Target: $_lastEndpoint'),
            ],
          ],
        ),
      ),
    );
  }
}
