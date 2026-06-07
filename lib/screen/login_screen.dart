import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:inter_day12/viewmodel/auth_view_model.dart';

class LoginScreen extends HookConsumerWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context,WidgetRef ref) {
    final emailController = useTextEditingController();
    final passwordController = useTextEditingController();
    final isLoggedIn = useState(false);
    return Scaffold(
      appBar: AppBar(
        title: Text('Login'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          spacing: 15,
          children: [
            TextField(
              controller: emailController,
              decoration: InputDecoration(
                hintText: 'Enter email here',
                border: OutlineInputBorder()
              ),
            ),
            TextField(
              controller: passwordController,
              // obscureText: true,
              decoration: InputDecoration(
                hintText: 'Enter password here',
                border: OutlineInputBorder()
              ),
            ),
            isLoggedIn.value
            ? Center(child: CircularProgressIndicator(),)
            : ElevatedButton(onPressed: (){
              isLoggedIn.value = true;
              try{
                ref
                .read(authViewModelProvider.notifier)
                .login(
                  emailController.text, 
                  passwordController.text
                );
              }catch(e){
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Login error!')));
              }finally{
                isLoggedIn.value = false;
              }
            }, child: Text('Login'))
          ],
        ),
      ),
    );
  }
}