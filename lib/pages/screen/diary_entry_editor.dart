import 'package:flutter/material.dart';
import 'package:lowkey/models/diary_entry.dart';
import 'package:lucide_icons/lucide_icons.dart';

class DiaryEntryEditor extends StatefulWidget {
  final DiaryEntry? entry;
  final Function(DiaryEntry) onSave;
  final Function(DiaryEntry)? onDelete;

  const DiaryEntryEditor({
    super.key,
    this.entry,
    required this.onSave,
    this.onDelete,
  });

  @override
  State<DiaryEntryEditor> createState() => _DiaryEntryEditorState();
}

class _DiaryEntryEditorState extends State<DiaryEntryEditor> {
  late TextEditingController _titleController;
  late TextEditingController _contentController;
  late FocusNode _focusNode;
  bool _isSaving = false;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.entry?.title ?? '');
    _contentController = TextEditingController(
      text: widget.entry?.content ?? '',
    );
    _focusNode = FocusNode();

    // Автоматически фокусируемся на содержании, если это новая запись
    if (widget.entry == null) {
      Future.delayed(const Duration(milliseconds: 300), () {
        _focusNode.requestFocus();
      });
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _contentController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (_isSaving) return;

    setState(() => _isSaving = true);

    final now = DateTime.now();
    final entry = DiaryEntry(
      id: widget.entry?.id ?? now.millisecondsSinceEpoch.toString(),
      title: _titleController.text.trim().isEmpty
          ? 'Новая запись'
          : _titleController.text.trim(),
      content: _contentController.text.trim().isEmpty
          ? '...'
          : _contentController.text.trim(),
      createdAt: widget.entry?.createdAt ?? now,
      updatedAt: now,
    );

    await widget.onSave(entry);

    if (mounted) {
      Navigator.pop(context, true);
    }
  }

  Future<void> _delete() async {
    if (widget.onDelete == null || widget.entry == null) return;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text('Удалить запись?'),
        content: Text(
          'Вы уверены, что хотите удалить "${widget.entry!.title}"?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Отмена'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: const Text('Удалить'),
          ),
        ],
      ),
    );

    if (confirmed == true && mounted) {
      await widget.onDelete!(widget.entry!);
      if (mounted) {
        Navigator.pop(context, true);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: Text(
          widget.entry == null ? 'Новая запись' : 'Редактирование',
          style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 20),
        ),
        centerTitle: false,
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          if (widget.entry != null)
            IconButton(
              icon: const Icon(Icons.delete_outline, color: Colors.red),
              onPressed: _delete,
            ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(height: 1, color: Colors.grey[200]),
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              controller: _titleController,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w600,
                letterSpacing: -0.5,
              ),
              decoration: InputDecoration(
                hintText: 'Заголовок',
                hintStyle: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w600,
                  color: Colors.grey[300],
                  letterSpacing: -0.5,
                ),
                border: InputBorder.none,
                contentPadding: EdgeInsets.zero,
              ),
            ),
          ),
          Container(height: 1, color: Colors.grey[200]),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: TextField(
                controller: _contentController,
                focusNode: _focusNode,
                maxLines: null,
                expands: true,
                textAlignVertical: TextAlignVertical.top,
                style: const TextStyle(fontSize: 16, height: 1.5),
                decoration: InputDecoration(
                  hintText: 'Напишите что-нибудь...',
                  hintStyle: TextStyle(color: Colors.grey[400], fontSize: 16),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.zero,
                ),
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _isSaving ? null : _save,
        backgroundColor: Colors.green.shade400,
        elevation: 0,
        icon: _isSaving
            ? const SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: Colors.white,
                ),
              )
            : const Icon(LucideIcons.save, size: 20, color: Colors.white),
        label: Text(widget.entry == null ? 'Создать' : 'Сохранить', style: TextStyle(color: Colors.white),),
      ),
    );
  }
}
