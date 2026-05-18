import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Gemini AI 연습')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _MenuTile(
            icon: Icons.chat_bubble_outline,
            title: '텍스트 챗봇',
            subtitle: '문장을 보내고 Gemini 답변을 확인합니다.',
            routeName: '/chat',
          ),
          _MenuTile(
            icon: Icons.image_search_outlined,
            title: '이미지 분석',
            subtitle: '사진을 업로드하고 설명을 받아봅니다.',
            routeName: '/image',
          ),
          _MenuTile(
            icon: Icons.question_answer_outlined,
            title: '이미지 Q&A- 아직 미구현',
            subtitle: '사진과 질문을 함께 보내 답변을 받습니다.',
            routeName: '/multimodal',
          ),
        ],
      ),
    );
  }
}

class _MenuTile extends StatelessWidget {
  const _MenuTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.routeName,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final String routeName;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Icon(icon, color: Colors.indigo),
        title: Text(title),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.chevron_right),
        onTap: () => Navigator.pushNamed(context, routeName),
      ),
    );
  }
}