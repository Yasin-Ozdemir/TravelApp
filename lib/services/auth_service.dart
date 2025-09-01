
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

class AuthService {
late GoogleSignIn _googleSignIn;
  final _auth = FirebaseAuth.instance;
  FirebaseAuth get firebaseAuth => _auth;

  AuthService({required GoogleSignIn googleSignIn}){
    _googleSignIn = googleSignIn;
  }

 Future<void> loginWithGoogle() async  {
   
      final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();
      if (googleUser == null) {
        return;
      }

      final GoogleSignInAuthentication googleAuth = await googleUser.authentication;

      final AuthCredential credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      await _auth.signInWithCredential(credential);

      
    } 

  Future<void> checkUserExist(User user) async {
    final doc = FirebaseFirestore.instance.collection('users').doc(user.uid);
    final userSnapshot = await doc.get();
    
    if (!userSnapshot.exists) {
      await doc.set({
        'uid': user.uid,
        'email': user.email,
        'fullName': user.displayName,
        'createdAt': user.metadata.creationTime,
        'lastSignInAt': user.metadata.lastSignInTime
      });
    } else {
      await doc.update({
        'lastSignInAt': user.metadata.lastSignInTime
      });
    }
  }

  Future<void> signOut() async {
    await _auth.signOut();
    await _googleSignIn.signOut();
  }

  }
 
