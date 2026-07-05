import '../../data/models/phrase_model.dart';

abstract class PhraseRepository {
  Future<List<PhraseModel>> getPhrases(int languageId);
}
