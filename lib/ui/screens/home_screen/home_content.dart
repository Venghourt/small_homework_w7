import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../states/settings_state.dart';
import '../../theme/theme.dart';
import '../../../../model/songs/song.dart';
import 'home_view_model.dart';

class HomeContent extends StatelessWidget {
  const HomeContent({super.key});

  @override
  Widget build(BuildContext context) {
    HomeViewModel viewModel = context.watch<HomeViewModel>();
    AppSettingsState settings = context.read<AppSettingsState>();

    return Container(
      color: settings.theme.backgroundColor,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 16),
          Text("Home", style: AppTextStyles.heading),

          const SizedBox(height: 20),

          Text("Your recent songs"),
          ...viewModel.recentSongs.map((song) {
            return SongTile(
              song: song,
              isPlaying: viewModel.currentSong == song,
              onTap: () => viewModel.playSong(song),
            );
          }),

          const SizedBox(height: 30),

          Text("You might also like"),
          ...viewModel.recommendedSongs.map((song) {
            return SongTile(
              song: song,
              isPlaying: viewModel.currentSong == song,
              onTap: () => viewModel.playSong(song),
            );
          }),
        ],
      ),
    );
  }
}

class SongTile extends StatelessWidget {
  const SongTile({
    super.key,
    required this.song,
    required this.isPlaying,
    required this.onTap,
  });

  final Song song;
  final bool isPlaying;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(song.title),
      trailing: Text(
        isPlaying ? "playing" : "",
        style: const TextStyle(color: Colors.orange),
      ),
      onTap: onTap,
    );
  }
}
