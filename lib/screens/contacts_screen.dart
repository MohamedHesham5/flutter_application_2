import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/contacts_cubit.dart';
import '../cubit/contacts_state.dart';
import '../models/contact.dart';

class ContactsScreen extends StatelessWidget {
  const ContactsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Contacts')),
      body: SafeArea(
        child: BlocConsumer<ContactsCubit, ContactsState>(
          listenWhen: (p, c) => c is ContactsError,
          listener: (context, state) {
            if (state is ContactsError) {
              // لا يوجد await هنا؛ الاستخدام آمن
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text(state.message)));
            }
          },
          builder: (context, state) {
            if (state is ContactsLoading || state is ContactsInitial) {
              return const Center(child: CircularProgressIndicator());
            }
            if (state is ContactsError) {
              return Center(child: Text('Error: ${state.message}'));
            }
            final items = (state as ContactsLoaded).items;
            if (items.isEmpty) {
              return const Center(child: Text('No contacts yet'));
            }

            return ListView.separated(
              itemCount: items.length,
              separatorBuilder: (_, __) => const Divider(height: 1),
              itemBuilder: (context, i) {
                final c = items[i];
                return ListTile(
                  title: Text(c.name),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [Text(c.email), Text(c.phone)],
                  ),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.edit),
                        onPressed: () => _openEditor(context, contact: c),
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete_outline),
                        // مافيش await، فمفيش مشكلة استخدام context هنا
                        onPressed: () =>
                            context.read<ContactsCubit>().remove(c.id!),
                      ),
                    ],
                  ),
                );
              },
            );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _openEditor(context),
        child: const Icon(Icons.add),
      ),
    );
  }

  Future<void> _openEditor(BuildContext context, {Contact? contact}) async {
    // ✅ امسك المرجع قبل أي await
    final contactsCubit = context.read<ContactsCubit>();

    final name = TextEditingController(text: contact?.name ?? '');
    final email = TextEditingController(text: contact?.email ?? '');
    final phone = TextEditingController(text: contact?.phone ?? '');

    final result = await showDialog<Contact>(
      context: context,
      // نستخدم dialogCtx داخل الـ Dialog بدلاً من context الخارجي
      builder: (dialogCtx) => AlertDialog(
        title: Text(contact == null ? 'Add Contact' : 'Edit Contact'),
        content: SingleChildScrollView(
          child: Column(
            children: [
              TextField(
                controller: name,
                decoration: const InputDecoration(labelText: 'Name'),
              ),
              TextField(
                controller: email,
                decoration: const InputDecoration(labelText: 'Email'),
              ),
              TextField(
                controller: phone,
                decoration: const InputDecoration(labelText: 'Phone'),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogCtx).pop(),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              final c = Contact(
                id: contact?.id,
                name: name.text.trim(),
                email: email.text.trim(),
                phone: phone.text.trim(),
              );
              Navigator.of(dialogCtx).pop(c);
            },
            child: Text(contact == null ? 'Add' : 'Edit'),
          ),
        ],
      ),
    );

    // ✅ بعد الـ await: بنستخدم المرجع المحفوظ (contactsCubit)، مش context
    if (result != null) {
      if (contact == null) {
        await contactsCubit.add(result);
      } else {
        await contactsCubit.update(result);
      }
    }
  }
}
