import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:template/cubits/user_cubit.dart';
import 'package:template/cubits/user_state.dart';
import 'package:template/screens/login_page.dart';
import 'package:template/screens/tabs.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: BlocBuilder<UserCubit, UserState>(
            builder: (context, state) {
              if (state is UserLoading) {
                return const CircularProgressIndicator();
              } else if (state is UserLoggedIn) {
                // Pass the user to Tabs (or any page) via constructor
                return Tabs();
              } else if (state is UserError) {
                return Text(
                  'Error: ${state.message}',
                  style: const TextStyle(fontSize: 24, color: Colors.red),
                );
              } else if (state is UserInitial || state is UserLoggedOut) {
                return const LoginPage();
              }
              return const SizedBox.shrink();
            },
          ),
        ),
      ),
    );
  }
}
