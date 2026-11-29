
import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/user_profile.dart';
import 'id_generator.dart';

class UserService {
  final FirebaseFirestore _firestore =
      FirebaseFirestore.instance;

  Future<UserProfile> createUser(UserProfile profile) async {
    final username = profile.username.trim();
    final usernameKey = username.toLowerCase();

    if (username.isEmpty) {
      throw ArgumentError('Username cannot be empty.');
    }

    return _firestore.runTransaction((transaction) async {
      final counterRef =
          _firestore.collection('counters').doc('userIds');

      final usernameRef =
          _firestore.collection('usernames').doc(usernameKey);

      final counterSnapshot =
          await transaction.get(counterRef);

      final usernameSnapshot =
          await transaction.get(usernameRef);

      if (usernameSnapshot.exists) {
        throw StateError('This username is already taken.');
      }

      final lastSequence =
          (counterSnapshot.data()?['lastSequence'] as num?)
                  ?.toInt() ??
              0;

      final nextSequence = lastSequence + 1;

      final userId = IdGenerator.formatUserId(nextSequence);

      final userRef =
          _firestore.collection('users').doc(userId);

      final userSnapshot = await transaction.get(userRef);

      if (userSnapshot.exists) {
        throw StateError('This User ID already exists.');
      }

      final userData = profile.toMap();
      userData['userId'] = userId;
      userData['username'] = username;

      transaction.set(counterRef, {
        'lastSequence': nextSequence,
      });

      transaction.set(usernameRef, {
        'userId': userId,
        'username': username,
      });

      transaction.set(userRef, userData);

      return UserProfile.fromMap(userData);
    });
  }

  Future<UserProfile?> getUserByUsername(
    String username,
  ) async {
    final usernameKey = username.trim().toLowerCase();

    if (usernameKey.isEmpty) {
      return null;
    }

    final usernameSnapshot = await _firestore
        .collection('usernames')
        .doc(usernameKey)
        .get();

    if (!usernameSnapshot.exists) {
      return null;
    }

    final userId = usernameSnapshot.data()?['userId'];

    if (userId == null) {
      return null;
    }

    final userSnapshot = await _firestore
        .collection('users')
        .doc(userId.toString())
        .get();

    if (!userSnapshot.exists || userSnapshot.data() == null) {
      return null;
    }

    return UserProfile.fromMap(userSnapshot.data()!);
  }
}
