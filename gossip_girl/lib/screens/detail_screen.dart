import 'package:flutter/material.dart';
import '../models/post.dart';
import '../models/comment.dart';
import '../models/user.dart';
import '../services/api_service.dart';
import '../widgets/gg_widgets.dart';

class DetailScreen extends StatefulWidget {
  final Post post;

  const DetailScreen({super.key, required this.post});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen>
    with SingleTickerProviderStateMixin {
  final ApiService _api = ApiService();
  late Future<List<dynamic>> _detailsFuture;
  late AnimationController _animController;
  late Animation<double> _fadeAnim;

  @override
  void initState() {
    super.initState();
    _animController =
        AnimationController(vsync: this, duration: const Duration(milliseconds: 500));
    _fadeAnim = CurvedAnimation(parent: _animController, curve: Curves.easeIn);
    _animController.forward();

    _detailsFuture = Future.wait([
      _api.getComments(widget.post.id),
      _api.getUser(widget.post.userId),
    ]);
  }

  @override
  void dispose() {
    _animController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: GGColors.background,
      appBar: const GGAppBar(title: 'The Scoop', showBack: true),
      body: FadeTransition(
        opacity: _fadeAnim,
        child: FutureBuilder<List<dynamic>>(
          future: _detailsFuture,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const GGLoading(message: 'Digging up the details...');
            }
            if (snapshot.hasError) {
              return GGError(message: 'Even spies have off days. ${snapshot.error}');
            }

            final comments = snapshot.data![0] as List<Comment>;
            final user = snapshot.data![1] as User;

            return SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildPostHeader(),
                  _buildAuthorCard(user),
                  _buildPostBody(),
                  _buildCommentsSection(comments),
                  const _Footer(),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildPostHeader() {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 20),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: GGColors.gold.withOpacity(0.15)),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Category tag
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: GGColors.crimson.withOpacity(0.15),
              border: Border.all(color: GGColors.crimson.withOpacity(0.4)),
              borderRadius: BorderRadius.circular(2),
            ),
            child: const Text(
              'SPOTTED • EXCLUSIVE',
              style: TextStyle(
                fontFamily: 'Georgia',
                fontSize: 9,
                color: Color(0xFFCC4444),
                letterSpacing: 2,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          const SizedBox(height: 14),
          Text(
            widget.post.title,
            style: const TextStyle(
              fontFamily: 'Georgia',
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: GGColors.cream,
              letterSpacing: 0.3,
              height: 1.3,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Container(
                width: 20,
                height: 0.5,
                color: GGColors.gold.withOpacity(0.5),
              ),
              const SizedBox(width: 8),
              Text(
                'Post #${widget.post.id} — Gossip Girl Network',
                style: GGTextStyles.label,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildAuthorCard(User user) {
    return Container(
      margin: const EdgeInsets.fromLTRB(20, 20, 20, 0),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            GGColors.gold.withOpacity(0.07),
            GGColors.crimson.withOpacity(0.04),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        border: Border.all(color: GGColors.gold.withOpacity(0.2)),
        borderRadius: BorderRadius.circular(3),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.person_outline, color: GGColors.gold, size: 11),
              const SizedBox(width: 6),
              const Text(
                'SOURCE',
                style: TextStyle(
                  fontFamily: 'Georgia',
                  fontSize: 9,
                  color: GGColors.gold,
                  letterSpacing: 2.5,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              GGAvatar(initial: user.name[0], size: 44),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(user.name, style: GGTextStyles.title),
                    const SizedBox(height: 3),
                    Row(
                      children: [
                        const Icon(Icons.alternate_email,
                            size: 11, color: GGColors.muted),
                        const SizedBox(width: 4),
                        Text(user.email,
                            style: GGTextStyles.label.copyWith(fontSize: 10)),
                      ],
                    ),
                    const SizedBox(height: 3),
                    Row(
                      children: [
                        const Icon(Icons.location_on_outlined,
                            size: 11, color: GGColors.muted),
                        const SizedBox(width: 4),
                        Text(user.city,
                            style: GGTextStyles.label.copyWith(
                                color: GGColors.gold.withOpacity(0.7),
                                fontSize: 10)),
                      ],
                    ),
                  ],
                ),
              ),
              // Elite badge
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
                decoration: BoxDecoration(
                  border: Border.all(color: GGColors.gold.withOpacity(0.3)),
                  borderRadius: BorderRadius.circular(2),
                ),
                child: const Text(
                  'ELITE',
                  style: TextStyle(
                    fontFamily: 'Georgia',
                    fontSize: 8,
                    color: GGColors.gold,
                    letterSpacing: 2,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPostBody() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Drop cap style first letter
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 50,
                height: 50,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  border: Border.all(color: GGColors.gold.withOpacity(0.4)),
                  color: GGColors.gold.withOpacity(0.06),
                  borderRadius: BorderRadius.circular(2),
                ),
                child: Text(
                  widget.post.body[0].toUpperCase(),
                  style: const TextStyle(
                    fontFamily: 'Georgia',
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: GGColors.gold,
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Text(
                  widget.post.body,
                  style: GGTextStyles.body.copyWith(fontSize: 15),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCommentsSection(List<Comment> comments) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const GGDivider(),
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
          child: Row(
            children: [
              const Icon(Icons.chat_bubble_outline,
                  size: 14, color: GGColors.gold),
              const SizedBox(width: 10),
              Text(
                'WHISPERS'.toUpperCase(),
                style: const TextStyle(
                  fontFamily: 'Georgia',
                  fontSize: 11,
                  color: GGColors.gold,
                  letterSpacing: 3,
                ),
              ),
              const SizedBox(width: 10),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                decoration: BoxDecoration(
                  color: GGColors.gold.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  '${comments.length}',
                  style: const TextStyle(
                    fontFamily: 'Georgia',
                    color: GGColors.gold,
                    fontSize: 10,
                  ),
                ),
              ),
            ],
          ),
        ),
        ...comments.map((c) => _buildCommentCard(c)),
      ],
    );
  }

  Widget _buildCommentCard(Comment comment) {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 0, 16, 8),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: GGColors.card,
        borderRadius: BorderRadius.circular(3),
        border: Border.all(color: GGColors.border, width: 0.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              GGAvatar(initial: comment.name[0], size: 30),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(comment.name, style: GGTextStyles.title.copyWith(fontSize: 13)),
                    const SizedBox(height: 2),
                    Row(
                      children: [
                        const Icon(Icons.alternate_email,
                            size: 9, color: GGColors.muted),
                        const SizedBox(width: 3),
                        Expanded(
                          child: Text(comment.email,
                              style: GGTextStyles.label.copyWith(fontSize: 9),
                              overflow: TextOverflow.ellipsis),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: GGColors.gold.withOpacity(0.06),
                  border:
                      Border.all(color: GGColors.gold.withOpacity(0.2), width: 0.5),
                  borderRadius: BorderRadius.circular(1),
                ),
                child: const Text(
                  'WITNESS',
                  style: TextStyle(
                    fontFamily: 'Georgia',
                    fontSize: 7,
                    color: GGColors.gold,
                    letterSpacing: 1.5,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.only(left: 10),
            decoration: BoxDecoration(
              border: Border(
                left: BorderSide(color: GGColors.gold.withOpacity(0.25), width: 1.5),
              ),
            ),
            child: Text(comment.body, style: GGTextStyles.body.copyWith(fontSize: 13)),
          ),
        ],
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
      child: const Column(
        children: [
          GGDivider(),
          SizedBox(height: 8),
          Text(
            '"Every empire eventually falls."',
            style: TextStyle(
              fontFamily: 'Georgia',
              color: GGColors.muted,
              fontStyle: FontStyle.italic,
              fontSize: 13,
            ),
          ),
          SizedBox(height: 4),
          Text('XOXO, Gossip Girl', style: GGTextStyles.xoxo),
        ],
      ),
    );
  }
}
