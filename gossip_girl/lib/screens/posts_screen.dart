import 'package:flutter/material.dart';
import '../models/post.dart';
import '../services/api_service.dart';
import '../widgets/gg_widgets.dart';
import 'detail_screen.dart';

// Gossip Girl character nicknames cycling for posts
const List<String> _ggNicknames = [
  'S', 'B', 'N', 'C', 'D', 'J', 'E', 'V', 'S', 'B',
];

const List<String> _ggTeasers = [
  'Spotted on the steps of the Met...',
  'A little birdie told me...',
  'You know you love me...',
  'Upper East Side\'s finest secret...',
  'Darling, it\'s all over town...',
  'Sources close to the elite say...',
  'The truth always comes out, xoxo...',
  'Nothing stays hidden in Manhattan...',
  'Even Serena couldn\'t keep this quiet...',
  'Blair would be devastated...',
];

class PostsScreen extends StatefulWidget {
  const PostsScreen({super.key});

  @override
  State<PostsScreen> createState() => _PostsScreenState();
}

class _PostsScreenState extends State<PostsScreen> {
  final ApiService _api = ApiService();
  late Future<List<Post>> _postsFuture;

  @override
  void initState() {
    super.initState();
    _postsFuture = _api.getPosts();
  }

  void _reload() {
    setState(() {
      _postsFuture = _api.getPosts();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: GGColors.background,
      appBar: const GGAppBar(title: 'The Gossip'),
      body: FutureBuilder<List<Post>>(
        future: _postsFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const GGLoading(message: 'Gathering Upper East Side secrets...');
          }
          if (snapshot.hasError) {
            return GGError(
              message: 'Even Gossip Girl has bad days. ${snapshot.error}',
              onRetry: _reload,
            );
          }

          final posts = snapshot.data!;
          return CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: _buildHeader(),
              ),
              SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, index) => _buildPostCard(posts[index], index),
                  childCount: posts.length,
                ),
              ),
              const SliverToBoxAdapter(
                child: _Footer(),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 3,
                height: 28,
                color: GGColors.gold,
              ),
              const SizedBox(width: 12),
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'SPOTTED',
                    style: TextStyle(
                      fontFamily: 'Georgia',
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: GGColors.cream,
                      letterSpacing: 6,
                    ),
                  ),
                  Text(
                    'Upper East Side Chronicles',
                    style: GGTextStyles.label,
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: GGColors.crimson.withOpacity(0.08),
              border: Border.all(color: GGColors.crimson.withOpacity(0.3)),
              borderRadius: BorderRadius.circular(2),
            ),
            child: Row(
              children: [
                const Icon(Icons.local_fire_department,
                    color: GGColors.gold, size: 16),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'Gossip Girl here, your one and only source into the scandalous lives of Manhattan\'s elite.',
                    style: GGTextStyles.body.copyWith(
                      fontStyle: FontStyle.italic,
                      fontSize: 13,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPostCard(Post post, int index) {
    final initial = _ggNicknames[index % _ggNicknames.length];
    final teaser = _ggTeasers[index % _ggTeasers.length];

    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        PageRouteBuilder(
          pageBuilder: (_, animation, __) => DetailScreen(post: post),
          transitionsBuilder: (_, animation, __, child) {
            return FadeTransition(opacity: animation, child: child);
          },
          transitionDuration: const Duration(milliseconds: 300),
        ),
      ),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
        decoration: BoxDecoration(
          color: GGColors.card,
          borderRadius: BorderRadius.circular(3),
          border: Border.all(color: GGColors.border),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top bar
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(
                border: Border(
                    bottom: BorderSide(
                        color: GGColors.gold.withOpacity(0.15), width: 0.5)),
              ),
              child: Row(
                children: [
                  GGAvatar(initial: initial, size: 34),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(teaser,
                            style: GGTextStyles.label
                                .copyWith(color: GGColors.gold, fontSize: 10)),
                        const SizedBox(height: 1),
                        Text('Anonymous Source — Upper East Side',
                            style: GGTextStyles.label.copyWith(fontSize: 9)),
                      ],
                    ),
                  ),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: GGColors.gold.withOpacity(0.08),
                      border:
                          Border.all(color: GGColors.gold.withOpacity(0.25)),
                      borderRadius: BorderRadius.circular(1),
                    ),
                    child: Text(
                      '#${post.id}',
                      style: const TextStyle(
                        fontFamily: 'Georgia',
                        color: GGColors.gold,
                        fontSize: 10,
                        letterSpacing: 1,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            // Content
            Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    post.title,
                    style: GGTextStyles.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    post.body,
                    style: GGTextStyles.body.copyWith(fontSize: 13),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            // Footer
            Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
              decoration: BoxDecoration(
                border: Border(
                    top: BorderSide(
                        color: GGColors.border.withOpacity(0.6), width: 0.5)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Icon(Icons.chat_bubble_outline,
                          size: 12,
                          color: GGColors.muted.withOpacity(0.7)),
                      const SizedBox(width: 5),
                      Text('Read the scandal',
                          style: GGTextStyles.label.copyWith(fontSize: 10)),
                    ],
                  ),
                  Row(
                    children: [
                      Text('REVEAL  ',
                          style: GGTextStyles.gold.copyWith(fontSize: 10)),
                      const Icon(Icons.arrow_forward_ios,
                          size: 9, color: GGColors.gold),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Footer extends StatelessWidget {
  const _Footer();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 40),
      alignment: Alignment.center,
      child: Column(
        children: [
          const GGDivider(),
          const SizedBox(height: 8),
          Text(
            'You know you love me.',
            style: GGTextStyles.body.copyWith(fontStyle: FontStyle.italic),
          ),
          const SizedBox(height: 4),
          const Text('XOXO, Gossip Girl', style: GGTextStyles.xoxo),
        ],
      ),
    );
  }
}
