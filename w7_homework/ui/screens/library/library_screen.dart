import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// import '../../../data/repositories/songs/song_repository.dart';
// import '../../../model/songs/song.dart';
import '../../states/player_state.dart';
// import '../../states/settings_state.dart';
// import '../../theme/theme.dart';
import '../../../data/repositories/songs/song_repository.dart';

import 'widget/library_content.dart';
import 'view_model/library_view_model.dart';

class LibraryScreen extends StatelessWidget {
  const LibraryScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) {
        final songVM = LibraryViewModel(
          context.read<SongRepository>(),
          context.read<PlayerState>(),
        );
        songVM.init();
        return songVM;
      },
      child: const LibraryViewContent(),
    );
  }
}
