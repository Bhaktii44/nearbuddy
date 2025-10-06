import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:nearbuddy/edit_profile_class.dart';

import 'app_user.dart';


class EditUserProfileProvider extends ChangeNotifier {

  List<AppUser> profileList = [];

  Future<void> addProfile(AppUser profile) async{
    profileList.add(profile);
    notifyListeners();
  }

  void removeProfile(AppUser profile) {
    profileList.remove(profile);
    notifyListeners();
  }

}

class UserProvider with ChangeNotifier {
  AppUser? _user;

  AppUser? get user => _user;

  List<AppUser> userList = [];

  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<void> saveUserToFirebase(AppUser user) async {
    try {
      await _firestore.collection('users').doc(user.uid).set(user.toMap());
      _user = user;
      print("✅ User saved successfully!");
      notifyListeners();
    } catch (e) {
      print("❌ Failed to save user: $e");
    }
  }

  Future<void> fetchUserFromFirebase(String uid) async {
    try {
      final doc = await _firestore.collection('users').doc(uid).get();
      if (doc.exists) {
        _user = AppUser.fromMap(doc.data()!);
        notifyListeners();
      }
    } catch (e) {
      debugPrint("❌ Failed to fetch user: $e");
    }
  }

  Future<List<AppUser>> fetchAllUsers() async {
    try {
      final querySnapshot = await FirebaseFirestore.instance.collection('users').get();

      return querySnapshot.docs.map((doc) {
        print('user exists ${doc.id}');
        return AppUser.fromMap(doc.data());
      }).toList();
    } catch (e) {
      print("Error fetching users: $e");
      return [];
    }
  }

  Future<void> updateUser(AppUser updatedUser) async {
    try {
      await FirebaseFirestore.instance
          .collection('users')
          .doc(updatedUser.uid)
          .update(updatedUser.toMap());

      _user = updatedUser;
      notifyListeners();
    } catch (e) {
      debugPrint('Error updating user: $e');
    }
  }

  Future<void> uploadUsersFromJson() async {
    try {
      // Load the JSON file from assets
      final String response = await rootBundle.loadString('assets/jsonfiles/dummy_users.json');
      final List<dynamic> data = json.decode(response);

      // Reference to 'users' collection
      final CollectionReference usersRef = FirebaseFirestore.instance.collection('users');

      for (var userMap in data) {
        await usersRef.doc(userMap['uid']).set(userMap);
      }

      print("✅ Users uploaded successfully!");
    } catch (e) {
      print("❌ Error uploading users: $e");
    }
  }
  void clearUser() {
    _user = null;
    notifyListeners();
  }

  Future<List<AppUser>> fetchSimilarUsersOnce(AppUser me) async {
    final meUid = me.uid;
    if (meUid == null || meUid.isEmpty) return [];

    // Use normalized field if available; otherwise fall back to 'interests'
    final myInterests = _normalizeInterests(me.interests);
    if (myInterests.isEmpty) return [];

    const int chunkSize = 10; // Firestore limit for arrayContainsAny
    final chunks = <List<String>>[];
    for (var i = 0; i < myInterests.length; i += chunkSize) {
      chunks.add(myInterests.sublist(i, (i + chunkSize).clamp(0, myInterests.length)));
    }

    final users = <String, AppUser>{}; // dedupe by docId
    for (final chunk in chunks) {
      final snap = await FirebaseFirestore.instance
          .collection('users')
          .where('interests', arrayContainsAny: chunk) // <-- prefer normalized field
          .get();

      for (final doc in snap.docs) {
        if (doc.id == meUid) continue; // exclude self
        final data = doc.data();
        final user = AppUser.fromMap(data);
        // Final guard: ensure actual overlap (use raw or normalized)
        final otherInterests = _normalizeInterests(user.interests);
        final overlap = otherInterests.toSet().intersection(myInterests.toSet());
        if (overlap.isNotEmpty) {
          users[doc.id] = user;
        }
      }
    }

    notifyListeners();
    return users.values.toList();
  }

  List<String> _normalizeInterests(List<String>? list) =>
      (list ?? []).map((e) => e.trim().toLowerCase()).where((e) => e.isNotEmpty).toSet().toList();

}
