class TeamMember {
  String name;
  String role;
  List<String> skills;
  String bio;
  dynamic image;

  TeamMember({
    required this.name,
    required this.role,
    required this.skills,
    required this.bio,
    this.image,
  });
}
