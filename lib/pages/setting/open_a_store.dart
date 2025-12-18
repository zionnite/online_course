import 'package:flutter/material.dart';

class OpenAStore extends StatefulWidget {
  const OpenAStore({super.key, required this.userId, required this.full_name});

  final String userId;
  final String full_name;
  @override
  State<OpenAStore> createState() => _OpenAStoreState();
}

class _OpenAStoreState extends State<OpenAStore> {
  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}
