import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../app/navigation_menu.dart';
import 'profile_providers.dart';

const _organizerNameKey = 'organizer_name';
const _organizerPhoneKey = 'organizer_phone';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final preferences = ref.watch(sharedPreferencesProvider);
    final packageInfo = ref.watch(packageInfoProvider);
    return Scaffold(
      appBar: AppBar(
        leading: const NavigationMenuButton(),
        title: const Text('Profile'),
      ),
      body: preferences.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stackTrace) =>
            Center(child: Text('Could not load profile settings: $error')),
        data: (value) => packageInfo.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (error, stackTrace) =>
              Center(child: Text('Could not load app version: $error')),
          data: (info) => _ProfileForm(preferences: value, packageInfo: info),
        ),
      ),
    );
  }
}

class _ProfileForm extends StatefulWidget {
  const _ProfileForm({required this.preferences, required this.packageInfo});

  final SharedPreferences preferences;
  final PackageInfo packageInfo;

  @override
  State<_ProfileForm> createState() => _ProfileFormState();
}

class _ProfileFormState extends State<_ProfileForm> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late final TextEditingController _phoneController;
  bool _isSaving = false;
  String? _saveError;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(
      text: widget.preferences.getString(_organizerNameKey) ?? '',
    );
    _phoneController = TextEditingController(
      text: widget.preferences.getString(_organizerPhoneKey) ?? '',
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final buildNumber = widget.packageInfo.buildNumber;
    final version = buildNumber.isEmpty
        ? widget.packageInfo.version
        : '${widget.packageInfo.version}+$buildNumber';
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(
          'Organizer details',
          style: Theme.of(context).textTheme.titleLarge,
        ),
        const SizedBox(height: 12),
        Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _nameController,
                enabled: !_isSaving,
                textCapitalization: TextCapitalization.words,
                decoration: const InputDecoration(labelText: 'Organizer name'),
                validator: (value) => value == null || value.trim().isEmpty
                    ? 'Enter an organizer name.'
                    : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _phoneController,
                enabled: !_isSaving,
                keyboardType: TextInputType.phone,
                decoration: const InputDecoration(labelText: 'Phone number'),
                validator: (value) => value == null || value.trim().isEmpty
                    ? 'Enter a phone number.'
                    : null,
              ),
              const SizedBox(height: 16),
              if (_saveError != null) ...[
                Text(
                  _saveError!,
                  style: TextStyle(color: Theme.of(context).colorScheme.error),
                ),
                const SizedBox(height: 12),
              ],
              FilledButton(
                onPressed: _isSaving ? null : _save,
                child: _isSaving
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Text('Save profile'),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        Card(
          child: ListTile(
            leading: const Icon(Icons.info_outline),
            title: const Text('App version'),
            subtitle: Text(version),
          ),
        ),
        const Card(
          child: Padding(
            padding: EdgeInsets.all(16),
            child: Text(
              'No login yet. Your organizer details and Equb data are stored '
              'only on this phone. Uninstalling the app deletes this local data.',
            ),
          ),
        ),
      ],
    );
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() {
      _isSaving = true;
      _saveError = null;
    });

    final nameSaved = await widget.preferences.setString(
      _organizerNameKey,
      _nameController.text.trim(),
    );
    final phoneSaved = await widget.preferences.setString(
      _organizerPhoneKey,
      _phoneController.text.trim(),
    );
    if (!mounted) return;
    setState(() {
      _isSaving = false;
      if (!nameSaved || !phoneSaved) {
        _saveError = 'Could not save your profile on this phone.';
      }
    });
    if (nameSaved && phoneSaved) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Profile saved.')));
    }
  }
}
