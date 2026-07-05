import '../../core/network/api_service.dart';
import '../../core/services/content_generator.dart';
import '../../domain/repositories/phrase_repository.dart';
import '../models/phrase_model.dart';

class PhraseRepositoryImpl implements PhraseRepository {
  final ApiService apiService;

  PhraseRepositoryImpl(this.apiService);

  @override
  Future<List<PhraseModel>> getPhrases(int languageId) async {
    try {
      final response = await apiService.dio.get('/phrases/$languageId');
      // NOTE: the backend wraps results as {success, data: [...]}, not a
      // bare list, so this used to always return an empty list.
      if (response.data is Map && response.data['success'] == true) {
        final List data = response.data['data'] ?? [];
        final phrases = data.map((e) => PhraseModel.fromJson(e)).toList();
        if (phrases.isNotEmpty) return phrases;
      }
    } catch (_) {
      // Backend unreachable - fall back to offline content.
    }
    return ContentGenerator.generatePhrases(languageId);
  }
}
