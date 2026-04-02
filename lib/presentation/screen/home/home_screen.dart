import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:m_test/network/model/response/user_response_list_entity.dart';
import 'package:m_test/presentation/navigation/nav_pages.dart';
import 'package:m_test/presentation/widgets/element/element_user.dart';

import 'home_bloc.dart';
import 'home_event.dart';
import 'home_state.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late HomeBloc bloc;
  final ScrollController _scrollController = ScrollController();
  List<UserResponseListUsers> newUser = [];

  @override
  void initState() {
    super.initState();

    bloc = HomeBloc()..add(UserListRequested());
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      bloc.add(UserListRequested());
    }
  }

  Future<void> _onRefresh() async {
    bloc.add(UserListRefreshRequested());
  }

  @override
  void dispose() {
    _scrollController.dispose();
    bloc.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: BlocBuilder<HomeBloc, DiscoverState>(
        bloc: bloc,
        builder: (context, state) {
          if (state.userListStatus == DiscoverStatus.loading &&
              state.userList.isEmpty) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state.userListStatus == DiscoverStatus.failure &&
              state.userList.isEmpty) {
            return const Center(child: Text("Failed to load users"));
          }

          return RefreshIndicator(
            onRefresh: _onRefresh,
            child: ListView.builder(
              controller: _scrollController,
              physics: const AlwaysScrollableScrollPhysics(),
              itemCount: state.userList.length + 1,
              itemBuilder: (context, index) {
                if (index < state.userList.length) {
                  var user = state.userList[index];
                  if(newUser.isNotEmpty){
                    var u = newUser.firstWhere(
                          (element) => element.id == user.id,
                    );
                    user = u;
                  }
                  return ElementUser(
                    user: user,
                    onTap: () async {
                      UserResponseListUsers userNew = await Get.toNamed(
                        "${NavPages.userDetail}?user=${user.id}",
                      );

                      setState(() {
                        newUser.add(userNew);
                        context.read<HomeBloc>().add(
                          UserListRefreshRequested(),
                        );
                      });
                    },
                  );
                }

                return state.userListStatus == DiscoverStatus.loading
                    ? const Padding(
                        padding: EdgeInsets.all(16),
                        child: Center(child: CircularProgressIndicator()),
                      )
                    : const SizedBox.shrink();
              },
            ),
          );
        },
      ),
    );
  }
}
