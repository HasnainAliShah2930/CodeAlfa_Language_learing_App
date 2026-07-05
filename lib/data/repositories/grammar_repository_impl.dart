import 'package:hive/hive.dart';
import '../models/grammar_model.dart';
import '../../core/services/grammar_data.dart';

abstract class GrammarRepository {
  Future<List<GrammarModel>> getGrammarTopics(String languageId);
}

class GrammarRepositoryImpl implements GrammarRepository {
  final Box<GrammarModel> grammarBox;

  GrammarRepositoryImpl(this.grammarBox);

  @override
  Future<List<GrammarModel>> getGrammarTopics(String languageId) async {
    final existing = grammarBox.values.where((g) => g.languageId == languageId).toList();
    if (existing.isNotEmpty) return existing;

    // NOTE: this used to always return the same 2 generic, hardcoded
    // Spanish-flavoured topics regardless of which language was requested.
    final topics = buildGrammarTopics(languageId);
    for (var t in topics) {
      await grammarBox.put(t.id, t);
    }
    return topics;
  }
}
