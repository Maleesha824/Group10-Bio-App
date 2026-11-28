import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../main.dart';
import 'bios/bio_23it0542_viraj.dart';
import 'bios/bio_23it0543_vithusanan.dart';
import 'bios/bio_23it0544_nirman.dart';
import 'bios/bio_23it0545_dewni.dart';
import 'bios/bio_23it0546_ravindu.dart';
import 'bios/bio_23it0547_hasidha.dart';
import 'bios/bio_23it0548_maleesha.dart';
import 'bios/bio_23it0549_dilshan.dart';
import 'bios/bio_23it0550_janindu.dart';
import 'login_screen.dart';

class GroupMemberItem {
  final String studentId;
  final String name;
  final String? assetImage;
  final Widget Function() screenBuilder;

  const GroupMemberItem({
    required this.studentId,
    required this.name,
    this.assetImage,
    required this.screenBuilder,
  });
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static final List<GroupMemberItem> _members = [
    GroupMemberItem(
      studentId: '23IT0542',
      name: 'K K S Viraj',
      assetImage: 'assets/images/Viraj.jpeg',
      screenBuilder: () => const Bio23IT0542VirajScreen(),
    ),
    GroupMemberItem(
      studentId: '23IT0543',
      name: 'T Vithusanan',
      assetImage: 'assets/images/Vithusanan.jpeg',
      screenBuilder: () => const Bio23IT0543VithusananScreen(),
    ),
    GroupMemberItem(
      studentId: '23IT0544',
      name: 'W N A Wedikkara',
      assetImage: 'assets/images/Nirman.jpeg',
      screenBuilder: () => const Bio23IT0544NirmanScreen(),
    ),
    GroupMemberItem(
      studentId: '23IT0545',
      name: 'W M M M D C Weerarathna',
      assetImage: 'assets/images/Dewni.jpeg',
      screenBuilder: () => const Bio23IT0545DewniScreen(),
    ),
    GroupMemberItem(
      studentId: '23IT0546',
      name: 'R L Weerasinghe',
      assetImage: 'assets/images/Ravindu.jpg',
      screenBuilder: () => const RavinduBioScreen(),
    ),
    GroupMemberItem(
      studentId: '23IT0547',
      name: 'W A D H D Wickramaarachchi',
      assetImage: 'assets/images/Hasidha.jpeg',
      screenBuilder: () => const Bio23IT0547HasidhaScreen(),
    ),
    GroupMemberItem(
      studentId: '23IT0548',
      name: 'W A M S Wickramaarachchi',
      assetImage: 'assets/images/Maleesha.jpeg',
      screenBuilder: () => const Bio23IT0548Screen(),
    ),
    GroupMemberItem(
      studentId: '23IT0549',
      name: 'P G G D Wickramapala',
      assetImage: 'assets/images/Dilshan.jpeg',
      screenBuilder: () => const Bio23IT0549DilshanScreen(),
    ),
    GroupMemberItem(
      studentId: '23IT0550',
      name: 'J C Wijayanayaka',
      assetImage: 'assets/images/Janindu.jpeg',
      screenBuilder: () => const Bio23IT0550JaninduScreen(),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D0F14),
      appBar: AppBar(
        title: const Text('Group 10 – Members'),
        actions: [
          IconButton(
            tooltip: 'Logout',
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await context.read<AuthStateProvider>().signOut();
              if (context.mounted) {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (_) => const LoginScreen()),
                  (_) => false,
                );
              }
            },
          ),
        ],
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: _members.length,
        separatorBuilder: (_, _) => const SizedBox(height: 10),
        itemBuilder: (context, index) {
          final member = _members[index];
          return Card(
            color: const Color(0xFF171B24),
            child: ListTile(
              leading: CircleAvatar(
                radius: 24,
                backgroundColor: Colors.cyanAccent.withValues(alpha: 0.16),
                child: member.assetImage != null
                    ? ClipOval(
                        child: Image.asset(
                          member.assetImage!,
                          width: 48,
                          height: 48,
                          fit: BoxFit.cover,
                          errorBuilder: (_, _, _) => const Icon(
                            Icons.person,
                            color: Colors.cyanAccent,
                          ),
                        ),
                      )
                    : const Icon(Icons.person, color: Colors.cyanAccent),
              ),
              title: Text(member.name),
              subtitle: Text(member.studentId),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => member.screenBuilder()),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
