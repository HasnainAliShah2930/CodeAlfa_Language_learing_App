import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../core/di/injection_container.dart';
import '../bloc/phrase/phrase_bloc.dart';
import '../../data/repositories/settings_repository_impl.dart';

class PhrasesScreen extends StatelessWidget {
  const PhrasesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final languageId = sl<SettingsRepository>().getSelectedLanguageId();
    
    return BlocProvider(
      create: (context) => sl<PhraseBloc>()..add(LoadPhrases(languageId)),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Phrases'),
          actions: [IconButton(onPressed: () {}, icon: const Icon(Icons.search))],
        ),
        body: BlocBuilder<PhraseBloc, PhraseState>(
          builder: (context, state) {
            if (state is PhraseLoading) {
              return const Center(child: CircularProgressIndicator());
            }
            if (state is PhrasesLoaded) {
              return Column(
                children: [
                  Expanded(
                    child: ListView.builder(
                      padding: const EdgeInsets.all(24),
                      itemCount: state.phrases.length,
                      itemBuilder: (context, index) {
                        final phrase = state.phrases[index];
                        return Container(
                          margin: const EdgeInsets.only(bottom: 16),
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: theme.cardColor,
                            borderRadius: BorderRadius.circular(15),
                            boxShadow: theme.brightness == Brightness.light ? [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.02),
                                blurRadius: 10,
                              ),
                            ] : null,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                phrase.phrase,
                                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                              ),
                              Text(
                                phrase.translation,
                                style: theme.textTheme.bodyMedium,
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(24.0),
                    child: ElevatedButton(
                      onPressed: () {},
                      child: const Text('Practice Phrases'),
                    ),
                  ),
                ],
              );
            }
            if (state is PhraseError) {
              return Center(
                child: Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.wifi_off_rounded, size: 64, color: Colors.grey),
                      const SizedBox(height: 16),
                      Text(state.message, textAlign: TextAlign.center),
                      const SizedBox(height: 24),
                      ElevatedButton(
                        onPressed: () => context.read<PhraseBloc>().add(LoadPhrases(languageId)),
                        child: const Text("Retry Connection"),
                      )
                    ],
                  ),
                ),
              );
            }
            return const Center(child: Text("No phrases found"));
          },
        ),
      ),
    );
  }
}
