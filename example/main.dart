// Reads an Exponential installation anonymously with the generated client:
//
//   dart run example/main.dart https://www.example.com
//
// Prints the API version and the schema hash, then the first items below the content root.
import 'package:exponentialcms_client/api.dart';

Future<void> main(List<String> args) async {
  final site = args.isNotEmpty ? args.first : 'https://www.example.com';
  final client = ApiClient(basePath: '$site/api/content/v1');

  final version = await ContractApi(client).getVersion();
  if (version == null) {
    print('No answer from $site');
    return;
  }
  print(
      'API v${version.api}, kernel ${version.kernel}, schema ${version.schemaHash}');

  final root = await ContentApi(client).resolvePath('/');
  final locationId = root?.location.id;
  if (locationId == null) return;
  final page = await ContentApi(client).listChildren(locationId, limit: 5);
  for (final item in page?.items ?? const []) {
    print('- ${item.name} (${item.classIdentifier})');
  }
}
