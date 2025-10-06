import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:nearbuddy/chat_page.dart';
import 'package:nearbuddy/discover_person_list_page.dart';

import 'app_user.dart';

// --- Grid that shows all users from Firestore ---
class SearchPage extends StatefulWidget {
  const SearchPage({super.key, this.excludeUid, this.similarInterests});

  /// Optionally exclude the current user from the grid.
  final String? excludeUid;

  /// Optional: if provided, only show users who share at least 1 of these interests.
  /// (Case-sensitive unless you also store a normalized field like `interests_norm`.)
  final List<String>? similarInterests;

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  @override
  Widget build(BuildContext context) {
    // Build the base query
    Query<Map<String, dynamic>> q =
    FirebaseFirestore.instance.collection('users');

    // Optional filter for similar interests (uses arrayContainsAny; max 10 values)
    final interests = (widget.similarInterests ?? []);
    if (interests.isNotEmpty) {
      // Prefer a normalized field like 'interests_norm' if you store it.
      q = q.where('interests', arrayContainsAny: interests.take(10).toList());
      // If you have 'interests_norm', use:
      // q = q.where('interests_norm', arrayContainsAny: interests.map((e) => e.toLowerCase()).take(10).toList());
    }

    return StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
      stream: q.snapshots(),
      builder: (context, snap) {
        if (snap.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        if (snap.hasError) {
          return Center(child: Text('Error: ${snap.error}'));
        }

        // Map docs to AppUser, optionally exclude current user, and (if we used arrayContainsAny)
        // keep a final set-intersection guard to avoid case/whitespace mismatches.
        final List<AppUser> users = snap.data!.docs
            .map((d) => AppUser.fromMap(d.data()))
            .where((u) => widget.excludeUid == null || u.uid != widget.excludeUid)
            .where((u) {
          if (interests.isEmpty) return true;
          final a = (u.interests ?? []).map((e) => e.trim()).toSet();
          final b = interests.map((e) => e.trim()).toSet();
          return a.intersection(b).isNotEmpty;
        })
            .toList();

        print('users: $users');

        if (users.isEmpty) {
          return const Center(child: Text('No users to show'));
        }

        return Scaffold(
          body: SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: GridView.custom(
                    padding: const EdgeInsets.all(16),
                    gridDelegate: SliverStairedGridDelegate(
                      crossAxisSpacing: 48,
                      mainAxisSpacing: 24,
                      startCrossAxisDirectionReversed: true,
                      pattern: [
                        StairedGridTile(0.5, 10 / 4),
                        StairedGridTile(0.5, 10 / 4),
                        StairedGridTile(0.5, 10 / 4),
                      ],
                    ),
                    childrenDelegate: SliverChildBuilderDelegate(
                          (context, index) {
                        final u = users[index];
                        return GestureDetector(
                          onTap: () {
                            Navigator.push(context, MaterialPageRoute(builder: (context)=> ChatPage(userName: u.name!)));
                          },
                          child: CircleAvatar(
                            radius: 40,
                            backgroundImage:
                            (u.photoUrl != null && u.photoUrl!.isNotEmpty)
                                ? Image.network(u.photoUrl!,fit: BoxFit.contain,).image
                                : null,
                            child: (u.photoUrl == null || u.photoUrl!.isEmpty)
                                ? Text((u.name ?? '?')
                                .trim()
                                .split(' ')
                                .where((e) => e.isNotEmpty)
                                .map((e) => e[0].toUpperCase())
                                .take(2)
                                .join())
                                : null,
                          ),
                        );
                      },
                      childCount: users.length, // 👈 equals number of users in DB (after filters)
                    ),
                  ),
                ),
                ElevatedButton(
                  onPressed: () {
                  },
                  child: const Text('Discover'),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
