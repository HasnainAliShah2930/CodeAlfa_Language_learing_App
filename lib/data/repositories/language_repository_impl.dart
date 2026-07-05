import '../../core/network/language_service.dart';
import '../../core/services/content_generator.dart';
import '../../domain/repositories/language_repository.dart';
import '../models/language_model.dart';

class LanguageRepositoryImpl implements LanguageRepository {
  final LanguageService languageService;

  LanguageRepositoryImpl(this.languageService);

  @override
  Future<List<LanguageModel>> getLanguages() async {
    try {
      final response = await languageService.getLanguages();
      if (response.data['success'] == true) {
        final List data = response.data['data'] ?? [];
        final languages = data.map((e) => LanguageModel.fromJson(e)).toList();
        if (languages.isNotEmpty) return languages;
      }
    } catch (_) {
      // Backend unreachable - fall back to offline content.
    }
    return ContentGenerator.generateLanguages();
  }

  @override
  Future<void> addLanguage(String name, String image) async {
    await languageService.dio.post('/languages', data: {
      'language_name': name,
      'language_image': image,
    });
  }
}
