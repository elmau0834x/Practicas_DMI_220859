import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

import 'package:random_play/domain/entities/entities.dart';
import 'package:random_play/presentation/providers/providers.dart';
import 'package:random_play/presentation/providers/settings/settings_provider.dart';
import 'package:url_launcher/url_launcher.dart';

final videosFromMovieProvider =
    FutureProvider.family<List<Video>, int>((ref, int movieId) {
  final settings = ref.watch(settingsProvider);
  final movieRepository = ref.watch(movieRepositoryProvider);
  return movieRepository.getYoutubeVideosById(
    movieId,
    language: settings.language.apiCode,
    isTv: settings.isTv,
  );
});

class VideosFromMovie extends ConsumerWidget {
  final int movieId;

  const VideosFromMovie({super.key, required this.movieId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final moviesFromVideo = ref.watch(videosFromMovieProvider(movieId));
    final strings = ref.watch(settingsProvider).strings;

    return moviesFromVideo.when(
      data: (videos) => _VideosList(videos: videos, title: strings.trailer),
      error: (_, __) => const SizedBox.shrink(),
      loading: () => const Center(child: CircularProgressIndicator(strokeWidth: 2)),
    );
  }
}

class _VideosList extends StatefulWidget {
  final List<Video> videos;
  final String title;

  const _VideosList({required this.videos, required this.title});

  @override
  State<_VideosList> createState() => _VideosListState();
}

class _VideosListState extends State<_VideosList> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    if (widget.videos.isEmpty) {
      return const SizedBox.shrink();
    }

    final currentVideo = widget.videos[selectedIndex];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Text(
            widget.title,
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
        ),
        const SizedBox(height: 8),
        _YoutubeVideoPlayer(
          key: ValueKey(currentVideo.youtubeKey),
          youtubeId: currentVideo.youtubeKey,
          name: currentVideo.name,
        ),
        if (widget.videos.length > 1)
          SizedBox(
            height: 44,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              scrollDirection: Axis.horizontal,
              itemCount: widget.videos.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final isSelected = index == selectedIndex;
                return ChoiceChip(
                  label: Text(
                    widget.videos[index].name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  selected: isSelected,
                  onSelected: (_) => setState(() => selectedIndex = index),
                );
              },
            ),
          ),
      ],
    );
  }
}

class _YoutubeVideoPlayer extends StatefulWidget {
  final String youtubeId;
  final String name;

  const _YoutubeVideoPlayer({
    super.key,
    required this.youtubeId,
    required this.name,
  });

  @override
  State<_YoutubeVideoPlayer> createState() => _YoutubeVideoPlayerState();
}

class _YoutubeVideoPlayerState extends State<_YoutubeVideoPlayer> {
  late YoutubePlayerController _controller;

  @override
  void initState() {
    super.initState();
    _controller = YoutubePlayerController(
      initialVideoId: widget.youtubeId,
      flags: const YoutubePlayerFlags(
        hideThumbnail: true,
        showLiveFullscreenButton: false,
        mute: false,
        autoPlay: false,
        disableDragSeek: true,
        loop: false,
        isLive: false,
        forceHD: false,
        enableCaption: false,
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(widget.name),
          const SizedBox(height: 6),
          YoutubePlayer(controller: _controller),
          const SizedBox(height: 6),
          Align(
            alignment: Alignment.centerRight,
            child: TextButton.icon(
              onPressed: () async {
                final uri = Uri.parse(
                  'https://www.youtube.com/watch?v=${widget.youtubeId}',
                );
                await launchUrl(uri, mode: LaunchMode.externalApplication);
              },
              icon: const Icon(Icons.open_in_new_rounded, size: 18),
              label: const Text('YouTube'),
            ),
          ),
        ],
      ),
    );
  }
}