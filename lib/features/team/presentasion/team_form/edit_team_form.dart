import 'dart:io';

import 'package:bantuin_app_v4/features/team/data/blocs/team_detail_cubit/team_detail_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:dotted_border/dotted_border.dart';

import '../../../../core/constants/constant.dart';
import '../../../../core/widgets/buttons/btn_box.dart';
import '../../data/models/team_model.dart';

class EditTeamForm extends StatefulWidget {
  final TeamModel teamModel;
  const EditTeamForm({super.key, required this.teamModel});

  @override
  State<EditTeamForm> createState() => _EditTeamFormState();
}

class _EditTeamFormState extends State<EditTeamForm> {
  final teamController = TextEditingController();
  String imageUrl = '';
  File? _image;
  String? _errorMessage;
  final picker = ImagePicker();

  Future<void> _getImage() async {
    final pickedFile = await picker.pickImage(
      source: ImageSource.gallery,
      maxHeight: 1080,
      maxWidth: 1080,
      imageQuality: 70,
    );

    setState(() {
      if (pickedFile != null) {
        _image = File(pickedFile.path);
      }
    });
  }

  @override
  void initState() {
    // TODO: implement initState
    imageUrl = widget.teamModel.img;
    teamController.text = widget.teamModel.name;
    super.initState();
  }

  void _validate(String value) {
    setState(() {
      if (value.isEmpty) {
        _errorMessage = 'Field ini tidak boleh kosong';
      } else {
        _errorMessage = null; // Valid
      }
    });
  }

  // Field nama tim
  TextFormField compNameField() {
    return TextFormField(
      controller: teamController,
      decoration: InputDecoration(
        filled: true,
        hintText: 'Tulis Nama Tim',
        hintStyle: AppFont.medium14.copyWith(color: AppColorNeutral.neutral5),
        fillColor: AppColorNeutral.neutral1,
        focusedBorder: const OutlineInputBorder(
          borderSide: BorderSide(color: AppColorPrimary.primary6),
        ),
        enabledBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: AppColorNeutral.neutral2),
          borderRadius: BorderRadius.circular(3),
        ),
        disabledBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: AppColorNeutral.neutral2),
          borderRadius: BorderRadius.circular(3),
        ),
        errorText: _errorMessage,
        errorBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: AppColorRed.red6),
          borderRadius: BorderRadius.circular(3),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: AppColorRed.red6),
          borderRadius: BorderRadius.circular(3),
        ),
      ),
      onChanged: _validate,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(Icons.arrow_back),
          color: Colors.black,
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Container(
        margin: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Ubah Informasi Tim', style: AppFont.semiBold20),
            const SizedBox(height: 20),
            SizedBox(
              child: DottedBorder(
                options: RoundedRectDottedBorderOptions(
                  dashPattern: const [4, 5],
                  radius: const Radius.circular(8),
                  padding: const EdgeInsets.only(bottom: 18, top: 18),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _image == null
                        ? imageUrl != ''
                              ? SizedBox(
                                  height: 120,
                                  width: 80,
                                  child: Image.network(imageUrl),
                                )
                              : const SizedBox(
                                  height: 120,
                                  width: 80,
                                  child: Icon(Icons.image_outlined, size: 50),
                                )
                        : SizedBox(
                            height: 120,
                            width: 80,
                            child: Image.file(_image!),
                          ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 110.0),
                      child: BtnBox(
                        btnTtext: 'Pilih gambar',
                        btnColor: AppColorPrimary.primary6,
                        textColor: AppColorNeutral.neutral1,
                        onClick: () {
                          _getImage();
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16.0),
            Text('Nama tim', style: AppFont.semiBold16),
            const SizedBox(height: 10),
            compNameField(),
            const SizedBox(height: 16.0),
            BtnBox(
              btnTtext: 'Simpan',
              btnColor: AppColorPrimary.primary6,
              textColor: AppColorNeutral.neutral1,
              onClick: () {
                if (teamController.text != '') {
                  context.read<TeamDetailCubit>().editTim(
                    widget.teamModel.teamId!,
                    teamController.text,
                    _image,
                  );
                  Navigator.pop(context);
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Nama Tim tidak boleh kosong'),
                      backgroundColor: AppColorRed.red6,
                    ),
                  );
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
