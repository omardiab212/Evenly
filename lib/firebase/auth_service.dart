import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  final FirebaseAuth firebaseAuth = FirebaseAuth.instance;

  Future<User?> createUserWithEmailAndPassword(
      String email,
      String password,
      String userName)
  async {
  await FirebaseAuth.instance
        .createUserWithEmailAndPassword(
      email: email,
      password: password,
    ).then((credential) async{
      await credential.user?.updateDisplayName(userName) ;
    });
    return firebaseAuth.currentUser ;
  }

  Future<User?> loginAccountWithEmailAndPassword(
      String email,
      String password )
  async {
    await FirebaseAuth.instance.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
    return firebaseAuth.currentUser ;
  }

  Future<User?> sendPasswordResetEmail(
      String email, )
  async {
    await FirebaseAuth.instance.sendPasswordResetEmail(
      email: email,
    );
    return firebaseAuth.currentUser ;
  }
}