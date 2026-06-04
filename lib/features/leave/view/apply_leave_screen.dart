import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:zyromate_app/core/utils/validators.dart';
import 'package:zyromate_app/features/leave/model/leave_application_model.dart';
import 'package:zyromate_app/widgets/custom_app_bar.dart';
import 'package:zyromate_app/widgets/custom_snackbar.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/routes/app_routes.dart';
import '../../../core/services/storage_service.dart';
import '../../../widgets/custom_button.dart';
import '../../../widgets/custom_text.dart';
import '../../../widgets/custom_textfield.dart';
import '../viewmodel/leave_viewmodel.dart';

class LeaveApplyScreen extends StatefulWidget {
  const LeaveApplyScreen({super.key});

  @override
  State<LeaveApplyScreen> createState() => _LeaveApplyScreenState();
}

class _LeaveApplyScreenState extends State<LeaveApplyScreen> {
  final _formKey = GlobalKey<FormState>();
  String? selectedLeaveType;
  bool isFullDay = true;
  DateTime? selectedFromDate;
  DateTime? selectedToDate;
  final fromController = TextEditingController();
  final toController = TextEditingController();
  final reasonController = TextEditingController();

  final List<String> leaveTypes = [
    "Casual Leave",
    "Sick Leave",
    "Emergency Leave",
    "Annual Leave",
  ];

  // Date Picker
  Future<void> selectDate(
    BuildContext context,
    TextEditingController controller,
    bool isFromDate,
  ) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2100),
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
      controller.text = DateFormat("dd-MM-yyyy").format(picked);
      setState(() {
        if (isFromDate) {
          selectedFromDate = picked;
        } else {
          selectedToDate = picked;
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<LeaveViewModel>(
      builder: (context, leaveVm, child) => GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: Scaffold(
          backgroundColor: AppColors.background,
          appBar: CustomAppBar(),
          body: leaveVm.isLoading
              ? Center(
                  child: CircularProgressIndicator(color: AppColors.primary),
                )
              : SingleChildScrollView(
                  padding: const EdgeInsets.only(left: 5, right: 5),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(left: 5),
                          child: CustomText(text: 'Apply Leave', fontSize: 25),
                        ),
                        SizedBox(height: 20),
                        // Half-day - Full-day toggle button
                        Container(
                          height: 40,
                          margin: EdgeInsets.only(left: 20, right: 20),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(25),
                            border: Border.all(
                              width: 1,
                              color: AppColors.textGrey.withOpacity(0.6),
                            ),
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      isFullDay = true;
                                    });
                                  },
                                  child: Container(
                                    decoration: BoxDecoration(
                                      boxShadow: [
                                        BoxShadow(
                                          color: AppColors.hintTextGrey
                                              .withOpacity(0.3),
                                          blurRadius: 10,
                                          offset: const Offset(0, 3),
                                        ),
                                      ],
                                      gradient: isFullDay
                                          ? const LinearGradient(
                                              colors: [
                                                Color(0xff0B2D24),
                                                Color(0xff149A4C),
                                              ],
                                            )
                                          : null,
                                      borderRadius: BorderRadius.circular(25),
                                    ),
                                    child: Center(
                                      child: Text(
                                        "Full Day",
                                        style: TextStyle(
                                          color: isFullDay
                                              ? Colors.white
                                              : Colors.black,
                                          fontSize: 14,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              Expanded(
                                child: GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      isFullDay = false;
                                    });
                                  },
                                  child: Container(
                                    decoration: BoxDecoration(
                                      gradient: !isFullDay
                                          ? const LinearGradient(
                                              colors: [
                                                Color(0xff0B2D24),
                                                Color(0xff149A4C),
                                              ],
                                            )
                                          : null,
                                      borderRadius: BorderRadius.circular(25),
                                    ),
                                    child: Center(
                                      child: Text(
                                        "Half Day",
                                        style: TextStyle(
                                          color: !isFullDay
                                              ? Colors.white
                                              : Colors.black,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 10),
                        // Leave application form
                        Card(
                          color: AppColors.white,
                          child: Padding(
                            padding: const EdgeInsets.all(10),
                            child: Column(
                              children: [
                                CustomText(text: "From"),
                                const SizedBox(height: 5),
                                GestureDetector(
                                  onTap: () =>
                                      selectDate(context, fromController, true),
                                  child: customReadOnlyField(
                                    fromController.text.isNotEmpty
                                        ? fromController.text
                                        : 'Select Date',
                                    icon: Icons.calendar_today,
                                    isSelect: fromController.text.isEmpty
                                        ? false
                                        : true,
                                  ),
                                ),
                                const SizedBox(height: 10),
                                CustomText(text: "To"),
                                const SizedBox(height: 5),
                                GestureDetector(
                                  onTap: () =>
                                      selectDate(context, toController, false),
                                  child: customReadOnlyField(
                                    toController.text.isNotEmpty
                                        ? toController.text
                                        : 'Select Date',
                                    icon: Icons.calendar_today,
                                    isSelect: toController.text.isEmpty
                                        ? false
                                        : true,
                                  ),
                                ),
                                const SizedBox(height: 10),
                                CustomText(text: "Reason"),
                                const SizedBox(height: 5),
                                CustomTextField(
                                  controller: reasonController,
                                  hint: "Enter Leave Reason",
                                  maxLines: 3,
                                  validator: (value) =>
                                      Validators.requiredField(value, "Reason"),
                                ),
                                const SizedBox(height: 10),
                                CustomText(text: "Leave Type"),
                                const SizedBox(height: 5),
                                DropdownButtonFormField<String>(
                                  validator: (value) =>
                                      Validators.requiredField(
                                        value,
                                        "Leave Type",
                                      ),
                                  value: selectedLeaveType,
                                  decoration: InputDecoration(
                                    border: OutlineInputBorder(
                                      borderSide: BorderSide(
                                        width: 1,
                                        color: AppColors.hintTextGrey
                                            .withOpacity(0.6),
                                      ),
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    enabledBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(10),
                                      borderSide: BorderSide(
                                        color: AppColors.hintTextGrey
                                            .withOpacity(0.6),
                                        width: 1.2,
                                      ),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(10),
                                      borderSide: const BorderSide(
                                        color: Colors.green,
                                      ),
                                    ),
                                    filled: true,
                                    fillColor: Colors.white,
                                  ),
                                  hint: const Text(
                                    "Select Leave Type",
                                    style: TextStyle(
                                      fontSize: 14,
                                      color: AppColors.hintTextGrey,
                                    ),
                                  ),
                                  items: leaveTypes.map((type) {
                                    return DropdownMenuItem(
                                      value: type,
                                      child: Text(
                                        type,
                                        style: TextStyle(fontSize: 14),
                                      ),
                                    );
                                  }).toList(),
                                  onChanged: (value) {
                                    setState(() {
                                      selectedLeaveType = value;
                                    });
                                  },
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 20),
                        // Buttons
                        CustomButton(
                          text: "Apply",
                          onPressed: () async {
                            if (!_formKey.currentState!.validate()) {
                              return;
                            }
                            if (fromController.text.isEmpty) {
                              showErrorSnackBar(context, "Select From Date");
                              return;
                            }
                            if (toController.text.isEmpty) {
                              showErrorSnackBar(context, "Select To Date");
                              return;
                            }
                            final userId = await LocalStorage.getUserId();
                            if (userId == null) {
                              showErrorSnackBar(context, "User not found");
                              return;
                            }
                            final model = LeaveApplicationModel(
                              leaveMode: isFullDay ? "full_day" : "half_day",
                              leaveType: selectedLeaveType!,
                              startDate: DateFormat(
                                "yyyy-MM-dd",
                              ).format(selectedFromDate!),
                              endDate: DateFormat(
                                "yyyy-MM-dd",
                              ).format(selectedToDate!),
                              reason: reasonController.text,
                              userId: userId,
                            );
                            try {
                              final success = await leaveVm.applyLeave(model);
                              if (success) {
                                fromController.clear();
                                toController.clear();
                                reasonController.clear();
                                setState(() {
                                  selectedLeaveType = null;
                                  isFullDay = true;
                                  selectedFromDate = null;
                                  selectedToDate = null;
                                });
                                if (mounted) {
                                  showSuccessSnackBar(
                                    context,
                                    "Leave added successfully",
                                  );
                                }
                              }
                            } catch (e) {
                              if (mounted) {
                                showErrorSnackBar(context, e.toString());
                              }
                            }
                          },
                          gradientColors: const [
                            Color(0xff0B2D24),
                            Color(0xff149A4C),
                          ],
                        ),
                        const SizedBox(height: 15),
                        CustomButton(
                          text: "Leave List",
                          isBorder: true,
                          backgroundColor: Colors.white,
                          textColor: Colors.black,
                          onPressed: () {
                            leaveVm.getCurrentMonth();
                            Navigator.pushNamed(context, AppRoutes.leaveList);
                          },
                        ),
                        const SizedBox(height: 20),
                      ],
                    ),
                  ),
                ),
        ),
      ),
    );
  }
}
