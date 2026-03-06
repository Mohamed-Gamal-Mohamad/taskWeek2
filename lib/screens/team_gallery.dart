import 'package:flutter/material.dart';
import '../models/team_member.dart';
import '../widgets/member_card.dart';
import 'profile_details.dart';

class TeamGallery extends StatelessWidget {
  const TeamGallery({super.key});

  @override
  Widget build(BuildContext context) {
    List<TeamMember> members = [
      TeamMember(
        name: "Mohamed Gamal",
        role: "Flutter Developer",
        bio: "Student at Faculty of Computers",
        skills: ["Flutter", "Dart", "Firebase"],
      ),
      TeamMember(
        name: "Ahmed Ali",
        role: "Backend Developer",
        bio: "NodeJS Developer",
        skills: ["NodeJS", "MongoDB", "API"],
      ),
      TeamMember(
        name: "Atef basuony",
        role: "UI Designer",
        bio: "Creative UI Designer",
        skills: ["Figma", "UX", "Design"],
      ),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text("Team Profile App"), centerTitle: true),
      body: Column(
        children: [
          const SizedBox(height: 20),

          Center(child: Image.asset("assets/logo.png", height: 80)),

          const SizedBox(height: 20),

          Expanded(
            child: GridView.builder(
              itemCount: members.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: .7,
              ),
              itemBuilder: (context, index) {
                return MemberCard(
                  member: members[index],
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => ProfileDetails(member: members[index]),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
