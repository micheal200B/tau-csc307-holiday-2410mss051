class Student {
  const Student({
    required this.name,
    required this.matricNo,
    required this.university,
    required this.department,
    required this.level,
    required this.bio,
    required this.email,
    required this.phone,
    required this.address,
    required this.github,
  });

  final String name;
  final String matricNo;
  final String university;
  final String department;
  final String level;
  final String bio;
  final String email;
  final String phone;
  final String address;
  final String github;

  String get initials => name
      .trim()
      .split(RegExp(r'\s+'))
      .where((word) => word.isNotEmpty)
      .take(2)
      .map((word) => word[0].toUpperCase())
      .join();
}
