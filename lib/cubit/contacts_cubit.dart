import 'package:flutter_bloc/flutter_bloc.dart';
import '../models/contact.dart';
import '../db/contact_dao.dart';
import 'contacts_state.dart';

class ContactsCubit extends Cubit<ContactsState> {
  final ContactDao dao;
  ContactsCubit(this.dao) : super(const ContactsInitial());

  Future<void> load() async {
    try {
      emit(const ContactsLoading());
      final items = await dao.getAll();
      emit(ContactsLoaded(items));
    } catch (e) {
      emit(ContactsError(e.toString()));
    }
  }

  Future<void> add(Contact c) async {
    final created = await dao.insert(c);
    if (state is ContactsLoaded) {
      final current = (state as ContactsLoaded).items;
      emit(ContactsLoaded([created, ...current]));
    } else {
      await load();
    }
  }

  Future<void> update(Contact c) async {
    if (c.id == null) return;
    await dao.update(c);
    if (state is ContactsLoaded) {
      final list = (state as ContactsLoaded).items
          .map((e) => e.id == c.id ? c : e)
          .toList();
      emit(ContactsLoaded(list));
    } else {
      await load();
    }
  }

  Future<void> remove(int id) async {
    await dao.delete(id);
    if (state is ContactsLoaded) {
      final list = (state as ContactsLoaded).items
          .where((e) => e.id != id)
          .toList();
      emit(ContactsLoaded(list));
    } else {
      await load();
    }
  }
}
