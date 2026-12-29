import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/locale_provider.dart';
import '../../l10n/app_localizations.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final localizations = AppLocalizations.of(context);
    final locale = ref.watch(localeProvider);

    return Scaffold(
      appBar: AppBar(title: Text(localizations.profile)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: DropdownButtonFormField<String>(
          initialValue: locale?.languageCode ?? '',
          decoration: InputDecoration(labelText: localizations.language),
          items: [
            DropdownMenuItem(
              value: '',
              child: Text(localizations.systemDefault),
            ),
            const DropdownMenuItem(value: 'en', child: Text('English')),
            const DropdownMenuItem(value: 'am', child: Text('አማርኛ')),
            const DropdownMenuItem(value: 'om', child: Text('Afaan Oromoo')),
          ],
          onChanged: (languageCode) async {
            if (languageCode == null) return;
            await ref
                .read(localeProvider.notifier)
                .setLocale(localeForLanguageCode(languageCode));
          },
        ),
      ),
    );
  }
}
