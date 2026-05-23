import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:speech_to_text/speech_to_text.dart';

import '../../../../core/constants/constant.dart';
import '../../../profile/data/bloc/profile_bloc.dart';
import '../../data/blocs/note_bloc/note_bloc.dart';
import '../../data/cubit/voice_note_cubit.dart';
import '../../data/model/note_model.dart';


class NoteVoiceScreen extends StatefulWidget {
  const NoteVoiceScreen({super.key});

  @override
  State<NoteVoiceScreen> createState() => _NoteVoiceScreenState();
}

class _NoteVoiceScreenState extends State<NoteVoiceScreen> {
  SpeechToText _speechToText = SpeechToText();

  bool _speechEnabled = false;
  String _lastWords = '';
  DateTime voiceEventDate = DateTime.now().add(Duration(hours: 2));
  DateTime voiceReminder = DateTime.now().add(Duration(hours: 1, minutes: 30));

  @override
  void initState() {
    _initSpeech();
    super.initState();
  }

  /// This has to happen only once per app
  void _initSpeech() async {
    _speechEnabled = await _speechToText.initialize();
    setState(() {});
  }

  // Future<String> _getResult() async {
  //   String textResult = '';
  //   await _speechToText.listen(
  //     onResult: (result) {
  //       textResult = result.recognizedWords;
  //       setState(() {
  //         _lastWords = result.recognizedWords;
  //       });
  //     },
  //     listenFor: Duration(seconds: 10),
  //   );
  //   setState(() {});
  //   return textResult;
  // }

  /// Each time to start a speech recognition session
  void _startListening() async {
    // final String result = await _getResult();
    await _speechToText.listen(
      onResult: (result) {
        setState(() {
          _lastWords = result.recognizedWords;
        });
      },
      listenFor: Duration(seconds: 10),
    );
    setState(() {});
  }

  /// Manually stop the active speech recognition session
  /// Note that there are also timeouts that each platform enforces
  /// and the SpeechToText plugin supports setting timeouts on the
  /// listen method.
  void _stopListening() async {
    await _speechToText.stop();
    setState(() {});
  }

  /// This is the callback that the SpeechToText plugin calls when
  /// the platform returns recognized words.
  // void onSpeechResult(SpeechRecognitionResult result) {
  //   setState(() {
  //     _lastWords = result.recognizedWords;
  //   });
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 80,
        title: Text(
          "Buat Catatan",
          style: AppFont.semiBold20,
        ),
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(Icons.arrow_back),
          color: Colors.black,
        ),
      ),
      body: Container(
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height,
        margin: const EdgeInsets.symmetric(vertical: 20, horizontal: 8),
        child: Column(
          children: [
            Text(
              // If listening is active show the recognized words
              _speechToText.isListening
                  ? 'Mulai Merekam...'
                  // If listening isn't active but could be tell the user
                  // how to start it, otherwise indicate that speech
                  // recognition is not yet ready or not supported on
                  // the target device
                  : _speechEnabled
                      ? 'Ketuk "Mulai" untuk memulai merekam'
                      : 'Mohon maaf suara tidak jelas',
              style: AppFont.regular14,
            ),
            const SizedBox(height: 8),
            Container(
              height: 120,
              width: MediaQuery.of(context).size.width * 0.8,
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                border: Border.all(color: AppColorNeutral.neutral3),
                color: AppColorNeutral.neutral2,
                borderRadius: BorderRadius.circular(6),
              ),
              child: Text(_lastWords != "" ? _lastWords : ""),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                BlocConsumer<NoteBloc, NoteState>(
                  listener: (context, state) {
                    state.maybeWhen(
                      orElse: () {},
                      successPost: () {
                        context
                            .read<ProfileBloc>()
                            .add(const ProfileEvent.onNoteReduction());
                        context.read<NoteBloc>().add(const NoteEvent.onFetch());
                      },
                    );
                  },
                  builder: (context, state) {
                    return state.maybeWhen(
                      orElse: () {
                        return BlocConsumer<VoiceNoteCubit, VoiceNoteState>(
                          listener: (context, state) {
                            state.maybeWhen(
                              orElse: () {},
                              successListening: () {
                                if (_lastWords != '') {
                                  final data = NoteModel(
                                    subject: _lastWords,
                                    description: _lastWords,
                                    eventDate: voiceEventDate,
                                    reminder: voiceReminder,
                                    member: [],
                                    ringtoneId: 'ringtone_1',
                                    ringtone: 'Bulletin',
                                    noteType: 'personal',
                                    status: '0%',
                                    userId: '12',
                                  );
                                  context
                                      .read<NoteBloc>()
                                      .add(NoteEvent.onCreateNote(data, []));
                                  context.read<VoiceNoteCubit>().onAddNote();
                                } else {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(
                                          'Maaf hasil rekaman masih kosong'),
                                      backgroundColor: AppColorRed.red6,
                                    ),
                                  );
                                }
                              },
                              success: () {
                                Navigator.pop(context);
                              },
                            );
                          },
                          builder: (context, state) {
                            return state.maybeWhen(
                              orElse: () {
                                return SizedBox(
                                  height: 120,
                                  width: 120,
                                  child: ElevatedButton(
                                    // onLongPress: _speechToText.isNotListening
                                    //     ? () {
                                    //         _startListening();
                                    //         final data = NoteDetailModel(
                                    //           subject: _lastWords,
                                    //           description: _lastWords,
                                    //           eventDate: voiceEventDate,
                                    //           reminder: voiceReminder,
                                    //           member: [],
                                    //           ringtoneId: 'ringtone_1',
                                    //           ringtone: 'Bulletin',
                                    //           noteType: 'personal',
                                    //           status: '0%',
                                    //           userId: '12',
                                    //         );
                                    //         context
                                    //             .read<NoteBloc>()
                                    //             .add(NoteEvent.onCreateNote(data, []));
                                    //       }
                                    //     : _stopListening,
                                    onPressed: _speechToText.isNotListening
                                        ? () async {
                                            _startListening();
                                            context
                                                .read<VoiceNoteCubit>()
                                                .onListening();
                                            await Future.delayed(
                                                const Duration(seconds: 5));
                                            context
                                                .read<VoiceNoteCubit>()
                                                .onFinish();
                                          }
                                        : _stopListening,
                                    style: ButtonStyle(
                                      shape: WidgetStatePropertyAll(
                                          RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(6))),
                                      fixedSize: const WidgetStatePropertyAll(
                                          Size(180, 145)),
                                      backgroundColor:
                                          const WidgetStatePropertyAll(
                                              AppColorPrimary.primary6),
                                      overlayColor:
                                          const WidgetStatePropertyAll(
                                              AppColorPrimary.primary3),
                                    ),
                                    child: Container(
                                      alignment: Alignment.center,
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          const Icon(
                                            Icons.mic,
                                            size: 50,
                                            color: AppColorNeutral.neutral1,
                                          ),
                                          // const SizedBox(height: 24),
                                          Text(
                                            "Mulai",
                                            textAlign: TextAlign.center,
                                            style: AppFont.medium16.copyWith(
                                                color:
                                                    AppColorNeutral.neutral1),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                );
                              },
                              loading: () => const CircularProgressIndicator(),
                            );
                          },
                        );
                      },
                    );
                  },
                ),

                // SizedBox(
                //   height: 120,
                //   width: 120,
                //   child: ElevatedButton(
                //     // onLongPress: _speechToText.isNotListening
                //     //     ? () {
                //     //         _startListening();
                //     //         final data = NoteDetailModel(
                //     //           subject: _lastWords,
                //     //           description: _lastWords,
                //     //           eventDate: voiceEventDate,
                //     //           reminder: voiceReminder,
                //     //           member: [],
                //     //           ringtoneId: 'ringtone_1',
                //     //           ringtone: 'Bulletin',
                //     //           noteType: 'personal',
                //     //           status: '0%',
                //     //           userId: '12',
                //     //         );
                //     //         context
                //     //             .read<NoteBloc>()
                //     //             .add(NoteEvent.onCreateNote(data, []));
                //     //       }
                //     //     : _stopListening,
                //     onPressed: _speechToText.isNotListening
                //         ? _startListening
                //         : _stopListening,
                //     style: ButtonStyle(
                //       shape: WidgetStatePropertyAll(RoundedRectangleBorder(
                //           borderRadius: BorderRadius.circular(6))),
                //       fixedSize: const WidgetStatePropertyAll(Size(180, 145)),
                //       backgroundColor: const WidgetStatePropertyAll(
                //           AppColorPrimary.primary6),
                //       overlayColor: const WidgetStatePropertyAll(
                //           AppColorPrimary.primary3),
                //     ),
                //     child: Container(
                //       alignment: Alignment.center,
                //       child: Column(
                //         mainAxisAlignment: MainAxisAlignment.center,
                //         children: [
                //           const Icon(
                //             Icons.mic,
                //             size: 50,
                //             color: AppColorNeutral.neutral1,
                //           ),
                //           // const SizedBox(height: 24),
                //           Text(
                //             "Mulai",
                //             textAlign: TextAlign.center,
                //             style: AppFont.medium16
                //                 .copyWith(color: AppColorNeutral.neutral1),
                //           ),
                //         ],
                //       ),
                //     ),
                //   ),
                // ),
                // const SizedBox(width: 20),
                // BlocConsumer<NoteBloc, NoteState>(
                //   builder: (context, state) {
                //     return state.maybeWhen(
                //       orElse: () {
                //         return SizedBox(
                //           height: 120,
                //           width: 120,
                //           child: ElevatedButton(
                //             onPressed: () {
                //               // final data = RequestNoteModel(
                //               //   subject: _lastWords,
                //               //   description: loremIpsum(words: 5),
                //               //   eventDate: DateTime.now()
                //               //       .add(const Duration(days: 10))
                //               //       .toString(),
                //               //   reminder: DateTime.now()
                //               //       .add(const Duration(days: 5))
                //               //       .toString(),
                //               //   ringtoneId: 1,
                //               // );
                //               final data = NoteDetailModel(
                //                 subject: _lastWords,
                //                 description: loremIpsum(words: 5),
                //                 eventDate: DateTime.now()
                //                     .add(const Duration(days: 10)),
                //                 reminder:
                //                     DateTime.now().add(const Duration(days: 5)),
                //                 member: [],
                //                 ringtoneId: 'ringtone_1',
                //                 ringtone: 'Bulletin',
                //                 noteType: 'personal',
                //                 status: '0%',
                //                 userId: '12',
                //               );
                //               context
                //                   .read<NoteBloc>()
                //                   .add(NoteEvent.onCreateNote(data, []));
                //             },
                //             style: ButtonStyle(
                //               shape: WidgetStatePropertyAll(
                //                   RoundedRectangleBorder(
                //                       borderRadius: BorderRadius.circular(6))),
                //               // minimumSize: WidgetStatePropertyAll(Size(170, 145)),
                //               fixedSize:
                //                   const WidgetStatePropertyAll(Size(180, 145)),
                //               backgroundColor: const WidgetStatePropertyAll(
                //                   AppColorPrimary.primary6),
                //               overlayColor: const WidgetStatePropertyAll(
                //                   AppColorPrimary.primary3),
                //             ),
                //             child: Container(
                //               alignment: Alignment.center,
                //               child: Column(
                //                 mainAxisAlignment: MainAxisAlignment.center,
                //                 children: [
                //                   const Icon(
                //                     Icons.add,
                //                     size: 50,
                //                     color: AppColorNeutral.neutral1,
                //                   ),
                //                   Text(
                //                     "Buat Catatan",
                //                     textAlign: TextAlign.center,
                //                     style: AppFont.medium16.copyWith(
                //                         color: AppColorNeutral.neutral1),
                //                   ),
                //                 ],
                //               ),
                //             ),
                //           ),
                //         );
                //       },
                //       loading: () {
                //         return const WidgetLoadingScreen();
                //       },
                //     );
                //   },
                //   listener: (context, state) {
                //     state.maybeWhen(
                //       orElse: () {},
                //       successPost: () {
                //         context
                //             .read<ProfileBloc>()
                //             .add(const ProfileEvent.onNoteReduction());
                //         context.read<NoteBloc>().add(const NoteEvent.onFetch());
                //       },
                //       success: (_, user) {
                //         Navigator.pop(context);
                //       },
                //     );
                //   },
                // ),
              ],
            )

            // Row(
            //   mainAxisAlignment: MainAxisAlignment.center,
            //   children: [
            //     Container(
            //       height: 150,
            //       width: 150,
            //       child: ElevatedButton(
            //         onPressed: () {},
            //         child: Text(
            //           "Cek Kegiatan Hari ini",
            //           textAlign: TextAlign.center,
            //           style: TextStyle(),
            //         ),
            //       ),
            //     ),
            //     const SizedBox(
            //       width: 30,
            //     ),

            //   ],
            // ),
          ],
        ),
      ),
    );
  }
}
