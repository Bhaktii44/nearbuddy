class EditUserProfile{
  String username;
  String gender;
  String dob;
  String about;
  List<String> interests;
  String? profileImage;

  EditUserProfile({
    required this.username,
    required this.gender,
    required this.dob,
    required this.about,
    required this.interests,
    this.profileImage,
});
}