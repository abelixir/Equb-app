import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/database/app_database.dart';
import '../groups/group_providers.dart';
import 'member_providers.dart';
import 'member_repository.dart';

class MemberFormScreen extends ConsumerWidget {
  const MemberFormScreen({required this.groupId, this.memberId, super.key});

  final String groupId;
  final String? memberId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final group = ref.watch(groupByIdProvider(groupId));
    final member = memberId == null
        ? null
        : ref.watch(memberByIdProvider((groupId, memberId!)));
    return Scaffold(
      appBar: AppBar(
        leading: const BackButton(),
        title: Text(memberId == null ? 'Add member' : 'Edit member'),
      ),
      body: group.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stackTrace) =>
            Center(child: Text('Could not load group: $error')),
        data: (groupValue) {
          if (groupValue == null) {
            return const Center(child: Text('Group not found'));
          }
          if (groupValue.status == 'completed') {
            return const Center(child: Text('Completed groups are read-only.'));
          }
          if (memberId == null && groupValue.status != 'draft') {
            return const Center(
              child: Text('Members cannot be added after group activation.'),
            );
          }
          if (member == null) {
            return _MemberForm(groupId: groupId);
          }
          return member.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (error, stackTrace) =>
                Center(child: Text('Could not load member: $error')),
            data: (memberValue) {
              if (memberValue == null) {
                return const Center(child: Text('Member not found'));
              }
              if (memberValue.status == 'removed') {
                return const Center(
                  child: Text('Removed members cannot be edited.'),
                );
              }
              return _MemberForm(
                key: ValueKey(memberValue.id),
                groupId: groupId,
                member: memberValue,
              );
            },
          );
        },
      ),
    );
  }
}

class _MemberForm extends ConsumerStatefulWidget {
  const _MemberForm({required this.groupId, this.member, super.key});

  final String groupId;
  final Membership? member;

  @override
  ConsumerState<_MemberForm> createState() => _MemberFormState();
}

class _MemberFormState extends ConsumerState<_MemberForm> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late final TextEditingController _phoneController;
  late final TextEditingController _emailController;
  late DateTime _joinedDate;
  bool _isSaving = false;
  String? _saveError;

  @override
  void initState() {
    super.initState();
    final member = widget.member;
    _nameController = TextEditingController(text: member?.fullName ?? '');
    _phoneController = TextEditingController(text: member?.phone ?? '');
    _emailController = TextEditingController(text: member?.email ?? '');
    _joinedDate = member == null
        ? DateTime.now()
        : DateTime.parse(member.joinedDate);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: Form(
            key: _formKey,
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
              children: [
                TextFormField(
                  controller: _nameController,
                  enabled: !_isSaving,
                  maxLength: 80,
                  textCapitalization: TextCapitalization.words,
                  decoration: const InputDecoration(labelText: 'Full name'),
                  validator: (value) {
                    final length = value?.trim().length ?? 0;
                    return length < 3 || length > 80
                        ? 'Name must be between 3 and 80 characters.'
                        : null;
                  },
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _phoneController,
                  enabled: !_isSaving,
                  keyboardType: TextInputType.phone,
                  decoration: const InputDecoration(
                    labelText: 'Phone',
                    hintText: '09XXXXXXXX',
                  ),
                  validator: (value) =>
                      normalizeEthiopianPhone(value ?? '') == null
                      ? 'Enter a valid Ethiopian mobile number.'
                      : null,
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _emailController,
                  enabled: !_isSaving,
                  keyboardType: TextInputType.emailAddress,
                  decoration: const InputDecoration(
                    labelText: 'Email (optional)',
                  ),
                  validator: (value) {
                    final email = value?.trim() ?? '';
                    if (email.isNotEmpty &&
                        !RegExp(
                          r'^[^@\s]+@[^@\s]+\.[^@\s]+$',
                        ).hasMatch(email)) {
                      return 'Enter a valid email address.';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 12),
                InputDecorator(
                  decoration: const InputDecoration(labelText: 'Joined date'),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: TextButton.icon(
                      onPressed: _isSaving ? null : _selectJoinedDate,
                      icon: const Icon(Icons.calendar_today_outlined),
                      label: Text(_dateOnly(_joinedDate)),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        SafeArea(
          minimum: const EdgeInsets.fromLTRB(16, 8, 16, 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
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
                    : const Text('Save member'),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Future<void> _selectJoinedDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: _joinedDate,
      firstDate: DateTime(1900),
      lastDate: DateTime(2100),
    );
    if (date != null) setState(() => _joinedDate = date);
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() {
      _isSaving = true;
      _saveError = null;
    });
    final input = SaveMemberInput(
      fullName: _nameController.text,
      phone: _phoneController.text,
      email: _emailController.text,
      joinedDate: _joinedDate,
    );
    try {
      final repository = ref.read(memberRepositoryProvider);
      if (widget.member == null) {
        await repository.createMember(widget.groupId, input);
      } else {
        await repository.editMember(widget.groupId, widget.member!.id, input);
      }
      if (mounted) {
        ref.invalidate(membersByGroupProvider(widget.groupId));
        context.go('/groups/${widget.groupId}/members');
      }
    } on Exception catch (error) {
      if (mounted) {
        setState(() => _saveError = 'Could not save member: $error');
      }
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }
}

String _dateOnly(DateTime date) =>
    '${date.year.toString().padLeft(4, '0')}-'
    '${date.month.toString().padLeft(2, '0')}-'
    '${date.day.toString().padLeft(2, '0')}';
