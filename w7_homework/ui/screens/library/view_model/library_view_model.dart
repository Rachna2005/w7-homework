import 'package:flutter/material.dart';

import '../../../../data/repositories/songs/song_repository.dart';
import '../../../../model/songs/song.dart';
import '../../../states/player_state.dart';

class LibraryViewModel extends ChangeNotifier {
  final SongRepository _repository;
  List<Song> _songs = [];
  bool _isLoading = false;
  final PlayerState _playerState;
  LibraryViewModel(this._repository, this._playerState) {
    _playerState.addListener(notifyListeners);
  }

  SongRepository get repository => _repository;
  List<Song> get songs => _songs;
  bool get isLoading => _isLoading;
  PlayerState get playerState => _playerState;

  Future<void> init() async {
    _isLoading = true;
    notifyListeners();
    _songs = repository.fetchSongs();

    _isLoading = false;
    notifyListeners();
  }

  void startSong(Song song) {
    playerState.start(song);
  }

  void stopSong() {
    playerState.stop();
  }

  bool isPlaying(Song song) {
    return _playerState.currentSong == song;
  }
}
