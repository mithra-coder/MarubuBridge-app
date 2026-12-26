import 'package:flutter/foundation.dart';
import '../data/local_user_repository.dart';

class UserProfile {
  const UserProfile({
    required this.name,
    required this.role,
    required this.location,
    required this.bio,
    required this.interests,
    required this.selectedSkills,
  });

  final String name;
  final String role;
  final String location;
  final String bio;
  final List<String> interests;
  final List<String> selectedSkills;

  UserProfile copyWith({
    String? name,
    String? role,
    String? location,
    String? bio,
    List<String>? interests,
    List<String>? selectedSkills,
  }) {
    return UserProfile(
      name: name ?? this.name,
      role: role ?? this.role,
      location: location ?? this.location,
      bio: bio ?? this.bio,
      interests: interests ?? this.interests,
      selectedSkills: selectedSkills ?? this.selectedSkills,
    );
  }

  Map<String, dynamic> toJson() => {
        'name': name,
        'role': role,
        'location': location,
        'bio': bio,
        'interests': interests,
        'selectedSkills': selectedSkills,
      };

  factory UserProfile.fromJson(Map<String, dynamic> json) {
    return UserProfile(
      name: (json['name'] as String?) ?? 'Ananya Krishnan',
      role: (json['role'] as String?) ?? 'Craft Apprentice',
      location: (json['location'] as String?) ?? 'Chennai, Tamil Nadu',
      bio: (json['bio'] as String?) ??
          'Exploring traditional handloom weaving, botanical dyes, and South Indian pottery.',
      interests: List<String>.from(
        (json['interests'] as List?) ??
            const ['Handloom Weaving', 'Natural Dyes', 'Oral Histories'],
      ),
      selectedSkills: List<String>.from(
        (json['selectedSkills'] as List?) ??
            const ['Alum Mordanting', 'Korvai Interlock'],
      ),
    );
  }
}

const List<String> kAvailableInterests = [
  'Handloom Weaving',
  'Terracotta Pottery',
  'Madhubani Folk Art',
  'Lost-Wax Bronze',
  'Natural Dyes',
  'Wood Inlay',
  'Oral Histories',
];

const List<String> kAvailableSkills = [
  'Korvai Interlock',
  'Alum Mordanting',
  'Wheel Centering',
  'Kachni Hatching',
  'Dabu Resist',
  'Beeswax Modeling',
];

const List<String> kLearnerRoles = [
  'Craft Apprentice',
  'Hobbyist Learner',
  'Design Student',
  'Cultural Researcher',
];

/// Persistent store for the learner's editable profile backed by UserRepository.
class UserProfileStore extends ChangeNotifier {
  UserProfileStore(this._repository);

  final UserRepository _repository;
  UserProfile _profile = const UserProfile(
    name: 'Ananya Krishnan',
    role: 'Craft Apprentice',
    location: 'Chennai, Tamil Nadu',
    bio:
        'Exploring traditional handloom weaving, botanical dyes, and South Indian pottery.',
    interests: ['Handloom Weaving', 'Natural Dyes', 'Oral Histories'],
    selectedSkills: ['Alum Mordanting', 'Korvai Interlock'],
  );

  UserProfile get profile => _profile;

  Future<void> init() async {
    _profile = await _repository.loadProfile();
    notifyListeners();
  }

  Future<void> updatePersonalDetails({
    required String name,
    required String role,
    required String location,
    required String bio,
  }) async {
    _profile = _profile.copyWith(
      name: name,
      role: role,
      location: location,
      bio: bio,
    );
    notifyListeners();
    await _repository.saveProfile(_profile);
  }

  Future<void> toggleInterest(String interest) async {
    final updated = List<String>.from(_profile.interests);
    if (updated.contains(interest)) {
      updated.remove(interest);
    } else {
      updated.add(interest);
    }
    _profile = _profile.copyWith(interests: updated);
    notifyListeners();
    await _repository.saveProfile(_profile);
  }

  Future<void> toggleSkill(String skill) async {
    final updated = List<String>.from(_profile.selectedSkills);
    if (updated.contains(skill)) {
      updated.remove(skill);
    } else {
      updated.add(skill);
    }
    _profile = _profile.copyWith(selectedSkills: updated);
    notifyListeners();
    await _repository.saveProfile(_profile);
  }
}
