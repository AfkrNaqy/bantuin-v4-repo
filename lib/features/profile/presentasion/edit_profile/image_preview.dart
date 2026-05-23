import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/constant.dart';
import '../../../../core/widgets/buttons/btn_box.dart';
import '../../../../core/widgets/loading/widget_loading_screen.dart';
import '../../data/bloc/profile_bloc.dart';

class ImagePreview extends StatelessWidget {
  final File image;
  const ImagePreview({super.key, required this.image});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        alignment: Alignment.center,
        margin: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.file(
              image,
              height: MediaQuery.of(context).size.height * 0.71,
              // width: 200,
            ),
            const SizedBox(height: 10),
          ],
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: Container(
        height: 48,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: BlocConsumer<ProfileBloc, ProfileState>(
          builder: (context, state) {
            return state.maybeWhen(
              orElse: () {
                return BtnBox(
                  btnTtext: 'Simpan',
                  btnColor: AppColorPrimary.primary6,
                  textColor: AppColorNeutral.neutral1,
                  onClick: () {
                    context
                        .read<ProfileBloc>()
                        .add(ProfileEvent.onEditImage(image));
                    Navigator.pop(context);
                  },
                );
              },
              loading: () {
                return const WidgetLoadingScreen();
              },
            );
          },
          listener: (context, state) {
            state.maybeWhen(
              orElse: () {},
              success: (userProfile) {
                Navigator.pop(context);
              },
            );
          },
        ),
      ),
    );
  }
}
