import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:zyromate_app/core/constants/app_colors.dart';
import 'package:zyromate_app/core/routes/app_routes.dart';
import 'package:zyromate_app/core/utils/validators.dart';
import 'package:zyromate_app/features/auth/viewmodel/auth_viewmodel.dart';
import 'package:zyromate_app/widgets/custom_button.dart';
import 'package:zyromate_app/widgets/custom_snackbar.dart';
import 'package:zyromate_app/widgets/custom_textfield.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  bool isPasswordVisible = false;

  final mobileController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Consumer<AuthViewModel>(
        builder: (context, authVm, child) => Scaffold(
          resizeToAvoidBottomInset: true,
          backgroundColor: AppColors.white,
          body: GestureDetector(
            onTap: () => FocusScope.of(context).unfocus(),
            child: Center(
              child: SingleChildScrollView(
                physics: BouncingScrollPhysics(),
                scrollDirection: Axis.vertical,
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset("assets/logo/Group 270.png", height: 70),
                        const SizedBox(height: 30),
                        CustomTextField(
                          controller: mobileController,
                          hint: "Mobile Number",
                          radius: 18,
                          validator: Validators.mobile,
                          keyboardType: TextInputType.number,
                        ),
                        const SizedBox(height: 15),
                        CustomTextField(
                          controller: passwordController,
                          hint: "Password",
                          radius: 18,
                          maxLines: 1,
                          obscureText: !isPasswordVisible,
                          suffixIcon: IconButton(
                            onPressed: () {
                              setState(() {
                                isPasswordVisible = !isPasswordVisible;
                              });
                            },
                            icon: Icon(
                              isPasswordVisible
                                  ? Icons.visibility
                                  : Icons.visibility_off,
                            ),
                          ),
                          validator: Validators.password,
                        ),
                        const SizedBox(height: 25),
                        SizedBox(
                          width: double.infinity,
                          height: 50,
                          child: Container(
                            decoration: BoxDecoration(
                              gradient:
                                  mobileController.text.isNotEmpty &&
                                      passwordController.text.isNotEmpty
                                  ? LinearGradient(
                                      colors: [
                                        Color.fromARGB(255, 18, 47, 34),
                                        Color.fromARGB(255, 20, 154, 76),
                                      ],
                                      begin: Alignment.topLeft,
                                      end: Alignment.bottomRight,
                                    )
                                  : null,
                              color:
                                  mobileController.text.isNotEmpty &&
                                      passwordController.text.isNotEmpty
                                  ? null
                                  : AppColors.hintTextGrey,
                              borderRadius: BorderRadius.circular(25),
                            ),
                            child: Material(
                              color: Colors.transparent,
                              borderRadius: BorderRadius.circular(30),
                              child: InkWell(
                                borderRadius: BorderRadius.circular(30),
                                onTap: () async {
                                  if (!_formKey.currentState!.validate()) {
                                    return;
                                  }
                                  try {
                                    final result = await authVm.login(
                                      mobileController.text.trim(),
                                      passwordController.text.trim(),
                                    );
                                    if (result && context.mounted) {
                                      Navigator.pushReplacementNamed(
                                        context,
                                        AppRoutes.dashboard,
                                      );
                                    }
                                  } catch (e) {
                                    showErrorSnackBar(
                                      context,
                                      e.toString().replaceFirst(
                                        "Exception: ",
                                        "",
                                      ),
                                    );
                                  }
                                },
                                child: Center(
                                  child: Text(
                                    "Login",
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: AppColors.white,
                                      fontSize: 14,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 15),
                        CustomButton(
                          onPressed: () {
                            Navigator.pushNamed(
                              context,
                              AppRoutes.createAccount,
                            );
                          },
                          text: "Create Account",
                          isBorder: true,
                          backgroundColor: AppColors.white,
                          textColor: AppColors.black,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
