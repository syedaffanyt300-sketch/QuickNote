
import 'dart:ui';
import 'package:flutter/material.dart';
import '../../services/ai_service.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _noteController = TextEditingController();
  final _aiService = AiService();

  String _result = '';
  bool _busy = false;
  bool _autoAi = false;

  Future<void> _askAi(String action) async {
    final note = _noteController.text.trim();

    if (note.isEmpty) {
      setState(() => _result = 'Pehle note likho, phir AI action choose karo.');
      return;
    }

    setState(() {
      _busy = true;
      _result = '';
    });

    try {
      final answer = await _aiService.processNote(
        note: note,
        action: action,
      );
      if (mounted) setState(() => _result = answer);
    } catch (e) {
      if (mounted) {
        setState(() => _result =
            'AI abhi available nahi hai. Backend URL/config check karo.');
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        body: SafeArea(
          child: Stack(
            children: [
              Positioned(
                top: -100,
                right: -90,
                child: Container(
                  width: 260,
                  height: 260,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Color(0x664D267A),
                        blurRadius: 100,
                        spreadRadius: 35,
                      ),
                    ],
                  ),
                ),
              ),
              ListView(
                padding: const EdgeInsets.fromLTRB(22, 24, 22, 110),
                children: [
                  const Text(
                    'QUICKNOTE',
                    style: TextStyle(
                      color: Color(0xFFC7A6FF),
                      letterSpacing: 3,
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Your thoughts,\none smart space.',
                    style: TextStyle(
                      fontSize: 29,
                      height: 1.15,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 24),
                  _Glass(
                    child: const Row(
                      children: [
                        Icon(Icons.search, color: Color(0xFFAAA5B2)),
                        SizedBox(width: 12),
                        Text(
                          'Search your notes',
                          style: TextStyle(color: Color(0xFFAAA5B2)),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 22),
                  const Text(
                    'QUICK NOTE',
                    style: TextStyle(
                      color: Color(0xFFAAA5B2),
                      letterSpacing: 2,
                      fontSize: 11,
                    ),
                  ),
                  const SizedBox(height: 10),
                  _Glass(
                    child: TextField(
                      controller: _noteController,
                      minLines: 5,
                      maxLines: 10,
                      decoration: const InputDecoration(
                        hintText: 'Write something worth remembering...',
                        border: InputBorder.none,
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),
                  _Glass(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Row(
                          children: [
                            Icon(Icons.auto_awesome,
                                color: Color(0xFFC7A6FF)),
                            SizedBox(width: 9),
                            Text(
                              'QuickNote AI',
                              style: TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'AI is optional. Your note stays on this device unless you choose an AI action.',
                          style: TextStyle(
                            color: Color(0xFFAAA5B2),
                            fontSize: 12,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: [
                            _AiButton(
                              label: 'Summarize',
                              onTap: _busy ? null : () => _askAi('summarize'),
                            ),
                            _AiButton(
                              label: 'Improve writing',
                              onTap: _busy ? null : () => _askAi('improve'),
                            ),
                            _AiButton(
                              label: 'Extract tasks',
                              onTap: _busy ? null : () => _askAi('tasks'),
                            ),
                            _AiButton(
                              label: 'Suggest title',
                              onTap: _busy ? null : () => _askAi('title'),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        SwitchListTile(
                          contentPadding: EdgeInsets.zero,
                          value: _autoAi,
                          onChanged: (v) => setState(() => _autoAi = v),
                          title: const Text('Optional auto suggestions'),
                          subtitle: const Text(
                            'Consent toggle placeholder; no background upload in this starter.',
                          ),
                          activeColor: const Color(0xFFA879E8),
                        ),
                        if (_busy)
                          const Padding(
                            padding: EdgeInsets.symmetric(vertical: 10),
                            child: LinearProgressIndicator(),
                          ),
                        if (_result.isNotEmpty) ...[
                          const Divider(color: Colors.white24),
                          SelectableText(_result),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
              Positioned(
                right: 22,
                bottom: 22,
                child: FloatingActionButton.extended(
                  onPressed: () => setState(() => _result =
                      'Local save/database is the next implementation phase.'),
                  backgroundColor: const Color(0xFFA879E8),
                  icon: const Icon(Icons.save_outlined),
                  label: const Text('Save note'),
                ),
              ),
            ],
          ),
        ),
      );
}

class _AiButton extends StatelessWidget {
  final String label;
  final VoidCallback? onTap;

  const _AiButton({required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) => OutlinedButton(
        onPressed: onTap,
        style: OutlinedButton.styleFrom(
          foregroundColor: const Color(0xFFE7DDF7),
          side: const BorderSide(color: Color(0x66C7A6FF)),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
        child: Text(label),
      );
}

class _Glass extends StatelessWidget {
  final Widget child;

  const _Glass({required this.child});

  @override
  Widget build(BuildContext context) => ClipRRect(
        borderRadius: BorderRadius.circular(22),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.all(17),
            decoration: BoxDecoration(
              color: const Color(0xFF211A2B).withValues(alpha: .62),
              borderRadius: BorderRadius.circular(22),
              border: Border.all(
                color: Colors.white.withValues(alpha: .12),
              ),
            ),
            child: child,
          ),
        ),
      );
}
