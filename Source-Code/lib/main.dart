import 'package:material_ui/material_ui.dart';

import 'app.dart';
import 'services/collection_store.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final store = await CollectionStore.create();
  runApp(ColoraApp(store: store));
}
