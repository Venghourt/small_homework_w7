import 'package:flutter/material.dart';

import '../../../states/player_state.dart';
import '../../../../model/songs/song.dart';
import '../../../../data/repositories/songs/song_repository.dart';

class LibraryViewModel extends ChangeNotifier {
  final SongRepository songRepository;
  final PlayerState playerState;

  List<Song> _song = [];

  LibraryViewModel({required this.songRepository, required this.playerState});

  void init() {
    _song = songRepository.fetchSongs();

    playerState.addListener(() {
      notifyListeners();
    });
  }

  List<Song> get song => _song;

  Song? get currentSong {
    return playerState.currentSong;
  }

  void playSong(Song song) {
    playerState.start(song);
  }

  @override
  void dispose() {
    super.dispose();
  }
}
