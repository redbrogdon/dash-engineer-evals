import 'package:field_sync/services/sync_client.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('builds upload URI containing site identifier', () {
    final client = SyncClient();
    final uri = client.buildUploadUri(
      username: 'tester',
      password: 'sample-password',
      siteId: 'west-01',
    );
    expect(uri.queryParameters['site'], 'west-01');
  });
}
