
import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/cat_profile.dart';
import 'id_generator.dart';

class CatService {
  final FirebaseFirestore _firestore =
      FirebaseFirestore.instance;

  Future<CatProfile> createCat(CatProfile profile) async {
    return _firestore.runTransaction((transaction) async {
      final counterRef =
          _firestore.collection('counters').doc('catIds');

      final counterSnapshot =
          await transaction.get(counterRef);

      final lastSequence =
          (counterSnapshot.data()?['lastSequence'] as num?)
                  ?.toInt() ??
              0;

      final nextSequence = lastSequence + 1;

      final catId = IdGenerator.formatCatId(nextSequence);

      final catRef =
          _firestore.collection('cats').doc(catId);

      final existingCat = await transaction.get(catRef);

      if (existingCat.exists) {
        throw StateError('This Cat ID already exists.');
      }

      final newProfile = CatProfile(
        catId: catId,
        catName: profile.catName,
        photoUrl: profile.photoUrl,
        dateOfBirth: profile.dateOfBirth,
        gender: profile.gender,
        ownerName: profile.ownerName,
        username: profile.username,
        profileUrl: profile.profileUrl,
      );

      transaction.set(counterRef, {
        'lastSequence': nextSequence,
      });

      transaction.set(catRef, newProfile.toMap());

      return newProfile;
    });
  }

  Future<CatProfile?> getCatById(String catId) async {
    final snapshot =
        await _firestore.collection('cats').doc(catId).get();

    if (!snapshot.exists || snapshot.data() == null) {
      return null;
    }

    return CatProfile.fromMap(snapshot.data()!);
  }
}
