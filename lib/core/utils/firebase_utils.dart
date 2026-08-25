import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:evently2/features/models/app_user.dart';
import 'package:evently2/features/models/event.dart';

enum AuthErrorCode {
  wrongCredentials,
  invalidEmail,
  emailInUse,
  weakPassword,
  userDisabled,
  tooManyRequests,
  network,
  notAllowed,
  unknown,
}

class FirebaseUtils {
  FirebaseUtils._();

  static CollectionReference<AppUser> usersCollection() {
    return FirebaseFirestore.instance
        .collection('users')
        .withConverter<AppUser>(
          fromFirestore: (snapshot, _) => AppUser.fromJson(snapshot.data()!),
          toFirestore: (user, _) => user.toJson(),
        );
  }

  static CollectionReference<Event> eventsCollection(String uid) {
    return usersCollection()
        .doc(uid)
        .collection('events')
        .withConverter<Event>(
          fromFirestore: (snapshot, _) => Event.fromJson(snapshot.data()!),
          toFirestore: (event, _) => event.toJson(),
        );
  }

  static FirebaseAuth get _auth => FirebaseAuth.instance;

  static User? get currentUser => _auth.currentUser;

  static String? get currentUid => _auth.currentUser?.uid;

  static Stream<User?> authStateChanges() => _auth.authStateChanges();

  static Future<AppUser> register({
    required String name,
    required String email,
    required String password,
  }) async {
    final credential = await _auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );

    final user = AppUser(id: credential.user!.uid, name: name, email: email);
    await usersCollection().doc(user.id).set(user);
    return user;
  }

  static Future<AppUser?> login({
    required String email,
    required String password,
  }) async {
    final credential = await _auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
    return readUserProfile(credential.user!.uid);
  }

  static Future<AppUser?> readUserProfile(String uid) async {
    final snapshot = await usersCollection().doc(uid).get();
    return snapshot.data();
  }

  static Future<void> logout() => _auth.signOut();

  static Future<void> sendPasswordReset(String email) {
    return _auth.sendPasswordResetEmail(email: email);
  }

  static AuthErrorCode authErrorCode(FirebaseAuthException e) {
    switch (e.code) {
      case 'invalid-credential':
      case 'user-not-found':
      case 'wrong-password':
        return AuthErrorCode.wrongCredentials;
      case 'invalid-email':
        return AuthErrorCode.invalidEmail;
      case 'email-already-in-use':
        return AuthErrorCode.emailInUse;
      case 'weak-password':
        return AuthErrorCode.weakPassword;
      case 'user-disabled':
        return AuthErrorCode.userDisabled;
      case 'too-many-requests':
        return AuthErrorCode.tooManyRequests;
      case 'network-request-failed':
        return AuthErrorCode.network;
      case 'operation-not-allowed':
        return AuthErrorCode.notAllowed;
      default:
        return AuthErrorCode.unknown;
    }
  }

  static Future<void> addEvent(Event event) async {
    final uid = _requireUid();
    final docRef = eventsCollection(uid).doc();
    event.id = docRef.id;
    await docRef.set(event);
  }

  static Future<List<Event>> getEvents() async {
    final uid = _requireUid();
    final querySnapshot = await eventsCollection(uid).orderBy('dateTime').get();
    return querySnapshot.docs.map((doc) => doc.data()).toList();
  }

  static Future<void> updateEvent(Event event) async {
    final uid = _requireUid();
    await eventsCollection(uid).doc(event.id).set(event);
  }

  static Future<void> deleteEvent(String eventId) async {
    final uid = _requireUid();
    await eventsCollection(uid).doc(eventId).delete();
  }

  static Stream<List<Event>> streamEvents() {
    final uid = _requireUid();
    return eventsCollection(uid)
        .orderBy('dateTime')
        .snapshots()
        .map((snapshot) => snapshot.docs.map((doc) => doc.data()).toList());
  }

  static String _requireUid() {
    String? uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) {
      throw StateError(
        'No signed-in user. Sign in before reading or writing events.',
      );
    }
    return uid;
  }
}
