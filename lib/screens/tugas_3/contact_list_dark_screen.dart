import 'package:flutter/material.dart';
import '../../models/tugas_3/contact.dart';
import '../../widgets/tugas_3/contact_card.dart';
import '../../utils/responsive_helper.dart';

class ContactListDarkScreen extends StatefulWidget {
  const ContactListDarkScreen({Key? key}) : super(key: key);

  @override
  State<ContactListDarkScreen> createState() => _ContactListDarkScreenState();
}

class _ContactListDarkScreenState extends State<ContactListDarkScreen> {
  late List<Contact> contacts;

  @override
  void initState() {
    super.initState();
    _initializeSampleContacts();
  }

  void _initializeSampleContacts() {
    contacts = [
      Contact(
        id: '1',
        name: 'Adi Rahman',
        phoneNumber: '+62 812-3456-7890',
        status: ContactStatus.online,
        avatarLetter: 'A',
      ),
      Contact(
        id: '2',
        name: 'Budi Santoso',
        phoneNumber: '+62 821-9876-5432',
        status: ContactStatus.away,
        avatarLetter: 'B',
      ),
      Contact(
        id: '3',
        name: 'Citra Dewi',
        phoneNumber: '+62 838-1234-5678',
        status: ContactStatus.online,
        avatarLetter: 'C',
      ),
      Contact(
        id: '4',
        name: 'Dedi Kusuma',
        phoneNumber: '+62 815-5555-6666',
        status: ContactStatus.offline,
        avatarLetter: 'D',
      ),
      Contact(
        id: '5',
        name: 'Eka Putri',
        phoneNumber: '+62 818-7777-8888',
        status: ContactStatus.online,
        avatarLetter: 'E',
      ),
      Contact(
        id: '6',
        name: 'Fajar Wijaya',
        phoneNumber: '+62 812-9999-0000',
        status: ContactStatus.away,
        avatarLetter: 'F',
      ),
      Contact(
        id: '7',
        name: 'Gita Sari',
        phoneNumber: '+62 822-1111-2222',
        status: ContactStatus.offline,
        avatarLetter: 'G',
      ),
      Contact(
        id: '8',
        name: 'Hendra Pratama',
        phoneNumber: '+62 816-3333-4444',
        status: ContactStatus.online,
        avatarLetter: 'H',
      ),
    ];
  }

  void _handleCallPressed(Contact contact) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.grey[900],
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(
            ResponsiveHelper.getBorderRadius(context),
          ),
        ),
        title: Text(
          'Panggilan',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        content: Text(
          'Memanggil ${contact.name}...\n${contact.phoneNumber}',
          style: TextStyle(
            color: Colors.grey[300],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text(
              'Tutup',
              style: TextStyle(color: Colors.blue),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = ResponsiveHelper.isMobile(context);
    final backgroundColor = Colors.grey[950];

    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(isMobile ? 56 : 64),
        child: AppBar(
          backgroundColor: Colors.grey[900],
          elevation: 4,
          shadowColor: Colors.black.withOpacity(0.3),
          title: Text(
            'Daftar Kontak',
            style: TextStyle(
              fontSize: isMobile ? 20 : 24,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          centerTitle: true,
        ),
      ),
      body: SingleChildScrollView(
        child: ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: contacts.length,
          itemBuilder: (context, index) {
            return ContactCard(
              contact: contacts[index],
              onCallPressed: () => _handleCallPressed(contacts[index]),
              isDarkMode: true,
            );
          },
        ),
      ),
    );
  }
}
