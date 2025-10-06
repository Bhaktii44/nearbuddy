class AppUser {
  final String? uid;
  final String? name;
  final String? email;
  final String? password;
  final String? confirmPassword;
  final String? photoUrl;
  final String? about;
  final String? gender;
  final String? dob;
  final List<String>? interests;


  AppUser({
    this.uid,
    this.name,
    this.email,
    this.password,
    this.confirmPassword,
    this.photoUrl,
    this.about,
    this.gender,
    this.dob,
    this.interests,
  });

  Map<String, dynamic> toMap() {
    return {
      'uid': uid,
      'name': name,
      'email': email,
      'photoUrl': photoUrl,
      'about': about,
      'gender': gender,
      'dob': dob,
      'interests': interests
    };
  }

  factory AppUser.fromMap(Map<String, dynamic> map) {
    return AppUser(
      uid: map['uid'],
      name: map['name'],
      email: map['email'],
      photoUrl: map['photoUrl'],
      about: map['about'],
      gender: map['gender'],
      dob: map['dob'],
      interests: (map['interests'] != null)
          ? List<String>.from(map['interests'])
          : <String>[]
      ,
    );
  }
}
