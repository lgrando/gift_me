import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_ui_auth/firebase_ui_auth.dart';
import 'package:firebase_ui_oauth_google/firebase_ui_oauth_google.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gift_me/firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(ProviderScope(child: const MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Gift me',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.black),
      ),
      home: SignInScreen(
        providers: [
          GoogleProvider(
            clientId:
            '1040852137081-0pocqeqjdbnkjvpvck8585cr8edtm1j6.apps.googleusercontent.com',
          ),
        ],
        actions: [
          AuthStateChangeAction<SignedIn>((context, state) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('Olá, ${state.user?.displayName}')),
            );
          }),
          AuthStateChangeAction<UserCreated>((context, state) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('Olá novato!')),
            );
          }),
          AuthStateChangeAction<AuthFailed>((context, state) {
            print('=-=-=-=-= ${state.exception.toString()}');
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('Que burro, nem logar sabe!')),
            );
          }),
        ],
      ),
    );
  }
}
