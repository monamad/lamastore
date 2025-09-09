import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lamastore/core/widgets/custom_text_field.dart';
import 'package:lamastore/features/Auth/logic/cubit/auth_cubit.dart';

class AuthForm extends StatelessWidget {
  final bool isLogin;
  const AuthForm({super.key, required this.isLogin});

  @override
  Widget build(BuildContext context) {
    return Form(
      key: context.read<AuthCubit>().formKey,
      child: Column(
        children: [
          (!isLogin)
              ? CustomTextField(
                  validator: Validators.defaultNameValidator,
                  labelText: 'Username',
                  hintText: 'Enter your username',
                  prefixIcon: Icons.person_outline,
                  controller: context.read<AuthCubit>().usernameController,
                )
              : SizedBox(),
          const SizedBox(height: 20),
          CustomTextField(
            validator: Validators.emailValidator,
            labelText: 'Email',
            hintText: 'Enter your email',
            prefixIcon: Icons.email_outlined,
            controller: context.read<AuthCubit>().emailController,
          ),
          SizedBox(height: 20),
          CustomTextField(
            validator: Validators.defaultPasswordValidator,
            labelText: 'Password',
            hintText: 'Enter your password',
            prefixIcon: Icons.lock_outline,
            isPassword: true,
            controller: context.read<AuthCubit>().passwordController,
          ),
          SizedBox(height: 30),
        ],
      ),
    );
  }
}
