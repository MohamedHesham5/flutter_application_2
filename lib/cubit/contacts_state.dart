import '../models/contact.dart';

abstract class ContactsState {
  const ContactsState();
}

class ContactsInitial extends ContactsState {
  const ContactsInitial();
}

class ContactsLoading extends ContactsState {
  const ContactsLoading();
}

class ContactsLoaded extends ContactsState {
  final List<Contact> items;
  const ContactsLoaded(this.items);
}

class ContactsError extends ContactsState {
  final String message;
  const ContactsError(this.message);
}
