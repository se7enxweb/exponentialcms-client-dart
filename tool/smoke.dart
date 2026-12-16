// The client against tests/mock_server.py: dart run tool/smoke.dart (after dart pub get)
import "package:exponentialcms_client/api.dart";

Future<void> main() async {
  final client = ApiClient(basePath: "http://127.0.0.1:8765/api/content/v1");
  final version = await ContractApi(client).getVersion();
  if (version == null || version.api != 1 || version.kernel != "6.0.15stable") {
    throw StateError("FAIL getVersion answered $version");
  }
  print("PASS getVersion: API v${version.api}, kernel ${version.kernel}");
}
