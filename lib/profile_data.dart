import 'package:english_with_chadan/profile_cubit/profile_cubit_data.dart';
import 'package:english_with_chadan/profile_cubit/profile_cubit_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';

class ProfileData extends StatefulWidget {
  ProfileData({super.key});

  @override
  State<ProfileData> createState() => _ProfileDataState();
}

class _ProfileDataState extends State<ProfileData> {
  final List<Map<String, dynamic>> profileData = [
    {
      "IconData": Icons.person_outline_outlined,
      "tittleString": "Name",
      "subTittleString": "AshuTyagi",
    },
    {
      "IconData": Icons.person_outline_outlined,
      "tittleString": "Name",
      "subTittleString": "AshuTyagi",
    },
    {
      "IconData": Icons.person_outline_outlined,
      "tittleString": "Name",
      "subTittleString": "AshuTyagi",
    },
    {
      "IconData": Icons.person_outline_outlined,
      "tittleString": "Name",
      "subTittleString": "AshuTyagi",
    },
    {
      "IconData": Icons.person_outline_outlined,
      "tittleString": "Name",
      "subTittleString": "AshuTyagi",
    },
  ];

  @override
  void initState() {
    BlocProvider.of<ProfileCubitData>(context).fetchData();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leadingWidth: double.infinity,
        leading: Row(
          children: [
            SizedBox(width: 10),
            InkWell(
              onTap: () {
                Navigator.pop(context);
              },
              child: Icon(Icons.arrow_back),
            ),
            SizedBox(width: 10),
            Text(
              "Profile",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ],
        ),

        toolbarHeight: 60,

        backgroundColor: Colors.yellow,
      ),
      body: BlocBuilder<ProfileCubitData, ProfileCubitState>(
        builder: (context, state) {
          if (state is LoadingProfileState) {
            return Center(child: CircularProgressIndicator(color: Colors.blue));
          }

          if (state is ErrorProfileState) {
            Center(
              child: Text(
                "${state.errorMsg}",
                style: GoogleFonts.inter(fontSize: 17, color: Colors.black),
              ),
            );
          }

          if (state is LoadedProfileState) {
            var data = state.myDataLoaded;
            return Column(
              children: [
                SizedBox(height: 20),
                mListTile(
                  iconData: Icons.person,
                  titleString: "Name",
                  subTittleString: data["UserName"],
                ),


                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Divider(color: Colors.grey,),
                ),
                mListTile(
                  iconData: Icons.email,
                  titleString: "Email",
                  subTittleString: data["email"],
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Divider(color: Colors.grey,),
                ),

                mListTile(
                  iconData: Icons.password,
                  titleString: "Password",
                  subTittleString: data["password"],
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Divider(color: Colors.grey,),
                ),

              ],
            );
          }
          return SizedBox();
        },
      ),
    );
  }

  Widget mListTile({
    required IconData iconData,
    required String titleString,
    required String subTittleString,
  }) {
    return ListTile(
      onTap: () {},
      leading: Icon(iconData),
      title: Text(
        titleString,
        style: GoogleFonts.inter(
          fontSize: 15,
          color: Colors.black,
          fontWeight: FontWeight.w700,
        ),
      ),
      subtitle: Text(
        subTittleString,
        style: GoogleFonts.inter(
          fontSize: 15,
          color: Colors.black,
          fontWeight: FontWeight.normal,
        ),
      ),
    );
  }
}


