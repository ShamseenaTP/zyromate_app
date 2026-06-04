import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:zyromate_app/core/constants/app_colors.dart';
import 'package:zyromate_app/core/utils/validators.dart';
import 'package:zyromate_app/features/auth/model/register_model.dart';
import 'package:zyromate_app/features/auth/viewmodel/auth_viewmodel.dart';
import 'package:zyromate_app/widgets/custom_app_bar.dart';
import 'package:zyromate_app/widgets/custom_snackbar.dart';
import 'package:zyromate_app/widgets/custom_text.dart';

import '../../../../widgets/custom_button.dart';
import '../../../../widgets/custom_textfield.dart';

class CreateAccountScreen extends StatefulWidget {
  const CreateAccountScreen({super.key});

  @override
  State<CreateAccountScreen> createState() => _CreateAccountScreenState();
}

class _CreateAccountScreenState extends State<CreateAccountScreen> {
  final _formKey = GlobalKey<FormState>();
  bool isPasswordVisible = false;

  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final emailController = TextEditingController();
  final addressController = TextEditingController();
  final dobController = TextEditingController();
  final mobileController = TextEditingController();
  final locationController = TextEditingController();
  final dojController = TextEditingController();
  final passwordController = TextEditingController();

  // Date Picker
  Future<void> selectDate(
    BuildContext context,
    TextEditingController controller,
  ) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1950),
      lastDate: DateTime.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: Color.fromARGB(255, 20, 154, 76),
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) {
      String formattedDate = DateFormat('dd-MM-yyyy').format(picked);
      setState(() {
        controller.text = formattedDate;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: Scaffold(
          appBar: CustomAppBar(title: "Create Account"),
          backgroundColor: AppColors.background,
          body: Consumer<AuthViewModel>(
            builder: (context, authVm, child) => authVm.isLoading
                ? Center(
                    child: CircularProgressIndicator(color: AppColors.primary),
                  )
                : Padding(
                    padding: const EdgeInsets.only(left: 5, right: 5),
                    child: Form(
                      key: _formKey,
                      child: SingleChildScrollView(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Card(
                              color: AppColors.white,
                              child: Padding(
                                padding: const EdgeInsets.all(10.0),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    CustomText(text: "First Name"),
                                    const SizedBox(height: 5),
                                    CustomTextField(
                                      controller: firstNameController,
                                      hint: "First Name",
                                      validator: (value) =>
                                          Validators.requiredField(
                                            value,
                                            'First Name',
                                          ),
                                    ),
                                    const SizedBox(height: 15),
                                    CustomText(text: "Last Name"),
                                    const SizedBox(height: 5),
                                    CustomTextField(
                                      controller: lastNameController,
                                      hint: "Last Name",
                                      validator: (value) =>
                                          Validators.requiredField(
                                            value,
                                            'Last Name',
                                          ),
                                    ),
                                    const SizedBox(height: 15),
                                    CustomText(text: "Email"),
                                    const SizedBox(height: 5),
                                    CustomTextField(
                                      controller: emailController,
                                      hint: "Email",
                                      validator: Validators.email,
                                    ),
                                    const SizedBox(height: 15),
                                    CustomText(text: "Address"),
                                    const SizedBox(height: 5),
                                    CustomTextField(
                                      controller: addressController,
                                      hint: "Address",
                                      maxLines: 5,
                                      validator: (value) =>
                                          Validators.requiredField(
                                            value,
                                            'Address',
                                          ),
                                    ),
                                    const SizedBox(height: 15),
                                    CustomText(text: "DOB"),
                                    const SizedBox(height: 5),
                                    GestureDetector(
                                      onTap: () =>
                                          selectDate(context, dobController),
                                      child: customReadOnlyField(
                                        dobController.text.isNotEmpty
                                            ? dobController.text
                                            : 'Select Date',
                                        icon: Icons.calendar_today,
                                        isSelect: dobController.text.isEmpty
                                            ? false
                                            : true,
                                      ),
                                    ),
                                    const SizedBox(height: 15),
                                    CustomText(text: "Location"),
                                    const SizedBox(height: 5),
                                    CustomTextField(
                                      controller: locationController,
                                      hint: "Location",
                                      validator: (value) =>
                                          Validators.requiredField(
                                            value,
                                            'Location',
                                          ),
                                    ),
                                    const SizedBox(height: 15),
                                    CustomText(text: "Mobile Number"),
                                    const SizedBox(height: 5),
                                    CustomTextField(
                                      controller: mobileController,
                                      hint: "Mobile Number",
                                      keyboardType: TextInputType.phone,
                                      validator: Validators.mobile,
                                    ),
                                    const SizedBox(height: 15),
                                    CustomText(text: "DOJ"),
                                    const SizedBox(height: 5),
                                    GestureDetector(
                                      onTap: () =>
                                          selectDate(context, dojController),
                                      child: customReadOnlyField(
                                        dojController.text.isNotEmpty
                                            ? dojController.text
                                            : 'Select Date',
                                        icon: Icons.calendar_today,
                                        isSelect: dojController.text.isEmpty
                                            ? false
                                            : true,
                                      ),
                                    ),
                                    const SizedBox(height: 15),
                                    CustomText(text: "Password"),
                                    const SizedBox(height: 5),
                                    CustomTextField(
                                      controller: passwordController,
                                      hint: "Password",
                                      maxLines: 1,
                                      obscureText: !isPasswordVisible,
                                      suffixIcon: IconButton(
                                        onPressed: () {
                                          setState(() {
                                            isPasswordVisible =
                                                !isPasswordVisible;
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
                                  ],
                                ),
                              ),
                            ),
                            const SizedBox(height: 20),
                            CustomButton(
                              text: "Save",
                              onPressed: () async {
                                if (!_formKey.currentState!.validate()) {
                                  return;
                                }
                                if (dobController.text.isEmpty) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text("Please select DOB"),
                                    ),
                                  );
                                  return;
                                }
                                if (dojController.text.isEmpty) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text("Please select DOJ"),
                                    ),
                                  );
                                  return;
                                }
                                final model = RegisterModel(
                                  firstName: firstNameController.text,
                                  lastName: lastNameController.text,
                                  email: emailController.text,
                                  password: passwordController.text,
                                  address: addressController.text,
                                  dob: dobController.text,
                                  mobileNumber: mobileController.text,
                                  doj: dojController.text,
                                  location: locationController.text,
                                );
                                try {
                                  final success = await authVm.register(model);
                                  if (success) {
                                    if (context.mounted) {
                                      showSuccessSnackBar(
                                        context,
                                        "Account Created Successfully",
                                      );
                                    }
                                    Navigator.pop(context);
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
                              gradientColors: [
                                Color.fromARGB(255, 18, 47, 34),
                                Color.fromARGB(255, 20, 154, 76),
                              ],
                            ),
                            const SizedBox(height: 30),
                          ],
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
