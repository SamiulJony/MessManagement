import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:mess_management/firebase_options.dart';

/// Wraps Firebase Auth + Google + Facebook sign-in.
///
/// NOTE: real sign-in requires a configured Firebase project
/// (see lib/firebase_options.dart and android/app/google-services.json).
/// Every method throws on failure so the controller can show a message.
class AuthService {
  static final FirebaseAuth _auth = FirebaseAuth.instance;

  static User? get currentUser => _auth.currentUser;
  static Stream<User?> get authStateChanges => _auth.authStateChanges();

  // ----------------------------- Email / Password -----------------------------
  static Future<User?> signInWithEmail(String email, String password) async {
    final cred = await _auth.signInWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );
    return cred.user;
  }

  static Future<User?> registerWithEmail(String email, String password) async {
    final cred = await _auth.createUserWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );
    return cred.user;
  }

  static Future<void> resetPassword(String email) =>
      _auth.sendPasswordResetEmail(email: email.trim());

  /// Creates a Firebase account for a NEW member WITHOUT disturbing the
  /// currently signed-in manager. Uses a temporary secondary FirebaseApp
  /// so the primary session is untouched. Returns the new user's uid.
  static Future<String?> createMemberAccountKeepingSession(
    String email,
    String password,
  ) async {
    FirebaseApp secondaryApp;
    try {
      secondaryApp = await Firebase.initializeApp(
        name: 'memberCreator',
        options: DefaultFirebaseOptions.currentPlatform,
      );
    } catch (_) {
      // Already exists from a previous call.
      secondaryApp = Firebase.app('memberCreator');
    }
    try {
      final secondaryAuth = FirebaseAuth.instanceFor(app: secondaryApp);
      final cred = await secondaryAuth.createUserWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );
      final uid = cred.user?.uid;
      await secondaryAuth.signOut();
      return uid;
    } finally {
      await secondaryApp.delete();
    }
  }

  // ----------------------------- Google -----------------------------
  static Future<User?> signInWithGoogle() async {
    final GoogleSignInAccount? googleUser = await GoogleSignIn().signIn();
    if (googleUser == null) return null; // user cancelled
    final GoogleSignInAuthentication googleAuth = await googleUser.authentication;
    final credential = GoogleAuthProvider.credential(
      accessToken: googleAuth.accessToken,
      idToken: googleAuth.idToken,
    );
    final cred = await _auth.signInWithCredential(credential);
    return cred.user;
  }

  // ----------------------------- Facebook -----------------------------
  static Future<User?> signInWithFacebook() async {
    final LoginResult result = await FacebookAuth.instance.login();
    if (result.status != LoginStatus.success || result.accessToken == null) {
      return null;
    }
    final credential =
        FacebookAuthProvider.credential(result.accessToken!.tokenString);
    final cred = await _auth.signInWithCredential(credential);
    return cred.user;
  }

  // ----------------------------- Sign out -----------------------------
  static Future<void> signOut() async {
    try {
      await GoogleSignIn().signOut();
    } catch (_) {}
    try {
      await FacebookAuth.instance.logOut();
    } catch (_) {}
    await _auth.signOut();
  }
}
