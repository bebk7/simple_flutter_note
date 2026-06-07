import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'core/themes/app_theme.dart';
import 'data/datasources/isar_local_data_source.dart';
import 'data/repositories/note_repository_impl.dart';
import 'data/repositories/folder_repository_impl.dart';
import 'features/notes/notes_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize local data source
  final isarDataSource = IsarLocalDataSource();
  await isarDataSource.init();
  
  // Inject dependencies
  Get.put(isarDataSource, permanent: true);
  Get.put(NoteRepositoryImpl(Get.find<IsarLocalDataSource>()), permanent: true);
  Get.put(FolderRepositoryImpl(Get.find<IsarLocalDataSource>()), permanent: true);

  runApp(const BebNoteApp());
}

class BebNoteApp extends StatelessWidget {
  const BebNoteApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'BEB Note',
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      home: const NotesScreen(),
    );
  }
}
