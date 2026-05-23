import 'package:flutter_bloc/flutter_bloc.dart';

import '../features/auth/data/auth_bloc/auth_bloc.dart';
import '../features/auth/data/forgot_password_bloc/forgot_password_bloc.dart';
import '../features/invitation/data/bloc/invitation_bloc.dart';
import '../features/note/data/blocs/note_bloc/note_bloc.dart';
import '../features/note/data/blocs/note_detail_bloc/note_detail_bloc.dart';
import '../features/note/data/blocs/report_cubit/report_cubit.dart';
import '../features/note/data/blocs/ringtone_cubit/ringtone_cubit.dart';
import '../features/note/data/blocs/task_member_bloc/task_member_bloc.dart';
import '../features/note/data/cubit/voice_note_cubit.dart';
import '../features/notification/data/cubit/notification_cubit.dart';
import '../features/product/data/cubit/product_cubit.dart';
import '../features/profile/data/bloc/profile_bloc.dart';
import '../features/team/data/blocs/column_cubit/column_cubit.dart';
import '../features/team/data/blocs/column_detail_cubit/column_detail_cubit.dart';
import '../features/team/data/blocs/team_cubit/team_cubit.dart';
import '../features/team/data/blocs/team_detail_cubit/team_detail_cubit.dart';
import '../features/team/data/blocs/team_note_cubit/team_note_cubit.dart';


class CommonBloc {
  static final List<BlocProvider> blocProvider = [
    BlocProvider<AuthBloc>(
      create: (context) => AuthBloc(),
    ),
    BlocProvider<ColumnCubit>(
      create: (context) => ColumnCubit(),
    ),
    BlocProvider<ColumnDetailCubit>(
      create: (context) => ColumnDetailCubit(),
    ),
    BlocProvider<ForgotPasswordBloc>(
      create: (context) => ForgotPasswordBloc(),
    ),
    BlocProvider<InvitationBloc>(
      create: (context) => InvitationBloc(),
    ),
    BlocProvider<NoteBloc>(
      create: (context) => NoteBloc(),
    ),
    BlocProvider<NoteDetailBloc>(
      create: (context) => NoteDetailBloc(),
    ),
    BlocProvider<NotificationCubit>(
      create: (context) => NotificationCubit(),
    ),
    BlocProvider<ProductCubit>(
      create: (context) => ProductCubit(),
    ),
    BlocProvider<ProfileBloc>(
      create: (context) => ProfileBloc(),
    ),
    BlocProvider<RingtoneCubit>(
      create: (context) => RingtoneCubit(),
    ),
    BlocProvider<ReportCubit>(
      create: (context) => ReportCubit(),
    ),
    BlocProvider<TaskMemberBloc>(
      create: (context) => TaskMemberBloc(),
    ),
    BlocProvider<TeamCubit>(
      create: (context) => TeamCubit(),
    ),
    BlocProvider<TeamDetailCubit>(
      create: (context) => TeamDetailCubit(),
    ),
    BlocProvider<TeamNoteCubit>(
      create: (context) => TeamNoteCubit(),
    ),
    BlocProvider<VoiceNoteCubit>(
      create: (context) => VoiceNoteCubit(),
    ),
  ];
}
