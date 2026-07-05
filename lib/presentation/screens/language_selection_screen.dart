import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../bloc/language/language_bloc.dart';
import '../../core/di/injection_container.dart';

class LanguageSelectionScreen extends StatelessWidget {
  const LanguageSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return BlocProvider(
      create: (context) => sl<LanguageBloc>()..add(LoadLanguages()),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Select Language'),
        ),
        body: BlocBuilder<LanguageBloc, LanguageState>(
          builder: (context, state) {
            if (state is LanguageLoading) {
              return const Center(child: CircularProgressIndicator());
            }
            if (state is LanguagesLoaded) {
              return GridView.builder(
                padding: const EdgeInsets.all(24),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2, crossAxisSpacing: 16, mainAxisSpacing: 16, childAspectRatio: 0.85
                ),
                itemCount: state.languages.length,
                itemBuilder: (context, index) {
                  final lang = state.languages[index];
                  final isSelected = state.selectedId == lang.id;
                  return GestureDetector(
                    onTap: () {
                      context.read<LanguageBloc>().add(SelectLanguage(lang.id));
                      context.go('/');
                    },
                    child: Card(
                      color: isSelected ? theme.primaryColor.withValues(alpha: 0.1) : theme.cardColor,
                      elevation: isSelected ? 0 : 2,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                        side: isSelected 
                          ? BorderSide(color: theme.primaryColor, width: 2)
                          : BorderSide.none,
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(lang.languageImage ?? "🌍", style: const TextStyle(fontSize: 48)),
                          const SizedBox(height: 12),
                          Text(
                            lang.languageName, 
                            style: theme.textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.bold)
                          ),
                        ],
                      ),
                    ),
                  );
                },
              );
            }
            if (state is LanguageError) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      state.message, 
                      textAlign: TextAlign.center, 
                      style: TextStyle(color: theme.colorScheme.error)
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () => context.read<LanguageBloc>().add(LoadLanguages()),
                      child: const Text('Retry'),
                    ),
                  ],
                ),
              );
            }
            return const Center(child: Text("Failed to load languages"));
          },
        ),
      ),
    );
  }
}
