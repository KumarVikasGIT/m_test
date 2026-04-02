import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:m_test/network/model/response/user_response_list_entity.dart';
import 'package:m_test/presentation/widgets/primary_btn.dart';
import 'package:m_test/presentation/widgets/text_field.dart';

import 'profile_bloc.dart';
import 'profile_event.dart';
import 'profile_state.dart';

class ProfileDetailsScreen extends StatefulWidget {
  const ProfileDetailsScreen({super.key, required this.userId});

  final String userId;

  @override
  State<ProfileDetailsScreen> createState() => _ProfileDetailsScreenState();
}

class _ProfileDetailsScreenState extends State<ProfileDetailsScreen> {
  late ProfileBloc bloc;

  final _formKey = GlobalKey<FormState>();
  final _firstNameFocus = FocusNode();
  final _lastNameFocus = FocusNode();

  final _firstNameController = TextEditingController();
  final _lastNameController = TextEditingController();

  @override
  void initState() {
    super.initState();

    bloc = ProfileBloc();

    /// 🔥 Load user
    bloc.add(UserDataRequested(widget.userId));
  }

  @override
  void dispose() {
    _firstNameFocus.dispose();
    _lastNameFocus.dispose();
    _firstNameController.dispose();
    _lastNameController.dispose();
    bloc.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(),
      body: BlocConsumer<ProfileBloc, ProfileState>(
        bloc: bloc,
        listener: (context, state) {
          if (state.userListStatus == ProfileStatus.success) {
            if (state.userData != null) {
              _firstNameController.text =
                  state.userData!.firstName ?? "";
              _lastNameController.text =
                  state.userData!.lastName ?? "";
            }
          }
          if (state.userListStatus == ProfileStatus.updateSuccess) {
            Get.back(result: state.userData);
          }
        },
        builder: (context, state) {
          if (state.userListStatus == ProfileStatus.loading &&
              state.userData == null) {
            return const Center(child: CircularProgressIndicator());
          }

          return Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                /// Profile Image
                SizedBox(
                  height: 80,
                  width: 80,
                  child: CircleAvatar(
                    backgroundImage: NetworkImage(
                      state.userData?.image ?? "",
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                /// Form
                Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      MyTextField(
                        variant: MyTextFieldVariant.plain,
                        focusNode: _firstNameFocus,
                        nextFocusNode: _lastNameFocus,
                        controller: _firstNameController,
                        label: "First Name",
                        validator: (v) {
                          if (v == null || v.isEmpty) {
                            return 'First Name is required';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 16),
                      MyTextField(
                        variant: MyTextFieldVariant.plain,
                        focusNode: _lastNameFocus,
                        controller: _lastNameController,
                        label: "Last Name",
                        validator: (v) {
                          if (v == null || v.isEmpty) {
                            return 'Last Name is required';
                          }
                          return null;
                        },
                      ),
                    ],
                  ),
                ),

                const Spacer(),

                /// Button
                PrimaryButton(
                  label: "Update Profile",
                  isLoading: state.userListStatus == ProfileStatus.loading,
                  onPressed: () async {
                    if (_formKey.currentState!.validate()) {
                      bloc.add(
                        UserDataUpdateRequested(
                          userId: widget.userId,
                          firstName: _firstNameController.text.trim(),
                          lastName: _lastNameController.text.trim(),
                        ),
                      );
                    }
                  },
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}