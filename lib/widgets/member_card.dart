import 'package:flutter/material.dart';
import '../models/team_member.dart';

class MemberCard extends StatelessWidget {
  final TeamMember member;
  final VoidCallback onTap;

  const MemberCard({super.key, required this.member, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        margin: const EdgeInsets.all(10),
        elevation: 5,
        child: Stack(
          children: [
            Container(
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage("assets/bg.jpg"),
                  fit: BoxFit.cover,
                ),
              ),
            ),

            Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const CircleAvatar(
                  radius: 35,
                  backgroundImage: AssetImage("assets/avatar.png"),
                ),

                const SizedBox(height: 10),

                Text(
                  member.name,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),

                Text(member.role),

                const Divider(),

                Wrap(
                  spacing: 6,
                  children: member.skills
                      .map((skill) => Chip(label: Text(skill)))
                      .toList(),
                ),
              ],
            ),

            const Positioned(
              top: 10,
              right: 10,
              child: CircleAvatar(radius: 6, backgroundColor: Colors.green),
            ),
          ],
        ),
      ),
    );
  }
}
