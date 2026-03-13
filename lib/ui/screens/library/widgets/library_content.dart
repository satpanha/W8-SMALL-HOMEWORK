import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../model/songs/song.dart';
import '../../../theme/theme.dart';
import '../../../widgets/song/song_tile.dart';
import '../view_model/library_view_model.dart';

class LibraryContent extends StatelessWidget {
  const LibraryContent({super.key});

  @override
  Widget build(BuildContext context) {
    // 1- Read the globbal song repository
    LibraryViewModel mv = context.watch<LibraryViewModel>();

    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(height: 16),
          Text("Library", style: AppTextStyles.heading),
          SizedBox(height: 50),

          Expanded(
            child: FutureBuilder<List<Song>>(
              future: mv.songsFuture,
              builder: (context, snapshot) {
                // return ListView.builder(
                //   itemCount: mv.songs.length,
                //   itemBuilder: (context, index) => SongTile(
                //     song: mv.songs[index],
                //     isPlaying: mv.isSongPlaying(mv.songs[index]),
                //     onTap: () {
                //       mv.start(mv.songs[index]);
                //     },
                //   ),
                // );

                if (snapshot.connectionState != ConnectionState.done) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (snapshot.hasError) {
                  return Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'Failed to load songs',
                          style: AppTextStyles.title,
                        ),
                        const SizedBox(height: 12),
                        Text('${snapshot.error}', textAlign: TextAlign.center),
                        const SizedBox(height: 20),
                        ElevatedButton(
                          onPressed: mv.reloadSongs,
                          child: const Text('Retry'),
                        ),
                      ],
                    ),
                  );
                }

                final songs = snapshot.data ?? const <Song>[];

                return ListView.builder(
                  itemCount: songs.length,
                  itemBuilder: (context, index) => SongTile(
                    song: songs[index],
                    isPlaying: mv.isSongPlaying(songs[index]),
                    onTap: () {
                      mv.start(songs[index]);
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
