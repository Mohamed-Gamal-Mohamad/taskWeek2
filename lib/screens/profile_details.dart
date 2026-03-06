import 'package:flutter/material.dart';
import '../models/team_member.dart';

class ProfileDetails extends StatelessWidget {
  final TeamMember member;

  const ProfileDetails({super.key, required this.member});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(member.name)),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const CircleAvatar(
              radius: 60,
              backgroundImage: AssetImage("assets/avatar.png"),
            ),

            const SizedBox(height: 20),

            Text(
              member.name,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),

            Text(member.role),

            const SizedBox(height: 20),

            Text(member.bio),

            const SizedBox(height: 20),

            Wrap(
              spacing: 8,
              children: member.skills
                  .map((skill) => Chip(label: Text(skill)))
                  .toList(),
            ),
          ],
        ),
      ),
    );
  }
}
