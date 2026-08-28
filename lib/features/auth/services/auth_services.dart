import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/services/local_storage_service.dart';
import '../providers/user_role_provider.dart';

class AuthService {
  AuthService({FirebaseAuth? firebaseAuth, this.ref})
    : _firebaseAuth = firebaseAuth ?? FirebaseAuth.instance;

  final FirebaseAuth _firebaseAuth;
  final GoogleSignIn _googleSignIn = GoogleSignIn.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final LocalStorageService _localStorage = LocalStorageService();
  final ProviderRef? ref;

  User? get currentUser => _firebaseAuth.currentUser;

  Stream<User?> get authStateChanges => _firebaseAuth.authStateChanges();

  Future<UserCredential> signInWithEmailAndPassword({
    required String email,
    required String password,
  }) {
    return _firebaseAuth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
  }

  Future<UserCredential> createUserWithEmailAndPassword({
    required String email,
    required String password,
    required String name,
    required String role,
  }) async {
    final credential = await _firebaseAuth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );

    final user = credential.user;

    if (user == null) {
      throw FirebaseAuthException(
        code: 'user-creation-failed',
        message: 'User account could not be created.',
      );
    }

    await _firestore.collection('users').doc(user.uid).set({
      'email': email,
      'name': name,
      'role': role,
      'createdAt': FieldValue.serverTimestamp(),
      'updatedAt': FieldValue.serverTimestamp(),
    });

    return credential;
  }

  Future<void> sendPasswordResetEmail({required String email}) {
    return _firebaseAuth.sendPasswordResetEmail(email: email);
  }

  Future<UserCredential> signInWithGoogle() async {
    await _googleSignIn.initialize();

    final GoogleSignInAccount googleUser = await _googleSignIn.authenticate();

    final GoogleSignInAuthentication googleAuth = googleUser.authentication;

    final credential = GoogleAuthProvider.credential(
      idToken: googleAuth.idToken,
    );

    return _firebaseAuth.signInWithCredential(credential);
  }

  Future<void> createUserProfile({
    required String uid,
    required String email,
    required String name,
    required String role,
  }) async {
    await _firestore.collection('users').doc(uid).set({
      'email': email,
      'name': name,
      'role': role,
      'createdAt': FieldValue.serverTimestamp(),
      'updatedAt': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));
  }

  Future<UserCredential> signInWithCredential(AuthCredential credential) {
    return _firebaseAuth.signInWithCredential(credential);
  }

  Future<String?> getCurrentUserRole() async {
    final user = _firebaseAuth.currentUser;

    if (user == null) {
      return null;
    }

    final document = await _firestore.collection('users').doc(user.uid).get();

    if (!document.exists) {
      return null;
    }

    return document.data()?['role'] as String?;
  }

  Future<void> cacheCurrentUser() async {
    final user = _firebaseAuth.currentUser;

    if (user == null) {
      return;
    }

    final document = await _firestore.collection('users').doc(user.uid).get();

    if (!document.exists) {
      return;
    }

    final data = document.data();

    if (data == null) {
      return;
    }

    final name = data['name'] ?? '';
    final email = data['email'] ?? '';
    final role = data['role'] ?? '';

    await _localStorage.saveUser(name: name, email: email, role: role);

    if (ref != null) {
      ref!.read(userRoleProvider.notifier).state = role;
    }
  }

  Future<void> signOut() async {
    print('SIGN OUT STARTED');

    await _localStorage.clearUser();

    if (ref != null) {
      ref!.read(userRoleProvider.notifier).state = null;
    }

    await _googleSignIn.signOut();

    await _firebaseAuth.signOut();

    print('CURRENT USER AFTER LOGOUT: ${_firebaseAuth.currentUser}');
  }
}
