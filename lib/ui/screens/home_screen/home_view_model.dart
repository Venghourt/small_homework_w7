import 'package:flutter/material.dart';

import '../../../../data/repositories/songs/song_repository.dart';
import '../../../../model/songs/song.dart';
import '../../states/player_state.dart';

class HomeViewModel extends ChangeNotifier {
  final SongRepository songRepository;
  final PlayerState playerState;

  List<Song> _recentSongs = [];
  List<Song> _recommendedSongs = [];

  HomeViewModel({required this.songRepository, required this.playerState});

  void init() {
    List<Song> allSongs = songRepository.fetchSongs();

    _recentSongs = allSongs.take(3).toList();
    _recommendedSongs = allSongs.skip(3).toList();

    playerState.addListener(() {
      notifyListeners();
    });
  }

  List<Song> get recentSongs => _recentSongs;

  List<Song> get recommendedSongs => _recommendedSongs;

  Song? get currentSong => playerState.currentSong;

  void playSong(Song song) {
    playerState.start(song);
  }

  @override
  void dispose() {
    super.dispose();
  }
}
