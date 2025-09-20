import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubits/home_cubit.dart';
import '../widget/contact_item.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => HomeCubit()..loadContacts(),
      child: BlocBuilder<HomeCubit, HomeState>(
        builder: (context, state) {
          final contacts = state.contacts;
          return CupertinoPageScaffold(
            navigationBar: const CupertinoNavigationBar(
              middle: Text(
                "Contacts",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
              trailing: Icon(CupertinoIcons.person_add),
            ),
            child: SafeArea(
              child: contacts.isEmpty
                  ? const Center(
                      child: Text(
                        "No contacts found",
                        style: TextStyle(color: CupertinoColors.systemGrey),
                      ),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 12),
                      itemCount: contacts.length,
                      itemBuilder: (context, index) {
                        final contact = contacts[index];
                        return ContactItem(contact: contact);
                      },
                    ),
            ),
          );
        },
      ),
    );
  }
}
