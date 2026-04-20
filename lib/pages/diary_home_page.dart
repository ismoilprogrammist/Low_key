import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:lowkey/models/diary_entry.dart';
import 'package:lowkey/pages/screen/diary_entry_editor.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class DiaryHomePage extends StatefulWidget {
  const DiaryHomePage({super.key});

  @override
  State<DiaryHomePage> createState() => _DiaryHomePageState();
}

class _DiaryHomePageState extends State<DiaryHomePage>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;

  List<DiaryEntry> _entries = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    )..forward();

    _loadEntries();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  // Загрузка записей из SharedPreferences
  Future<void> _loadEntries() async {
    setState(() {
      _isLoading = true;
    });

    try {
      final prefs = await SharedPreferences.getInstance();
      final String? entriesJson = prefs.getString('diary_entries');

      if (entriesJson != null) {
        final List<dynamic> decodedList = json.decode(entriesJson);
        final List<DiaryEntry> loadedEntries = decodedList
            .map((item) => DiaryEntry.fromJson(item as Map<String, dynamic>))
            .toList();

        // Сортируем по дате обновления (новые сверху)
        loadedEntries.sort((a, b) => b.updatedAt.compareTo(a.updatedAt));

        setState(() {
          _entries = loadedEntries;
        });
      } else {
        // Если записей нет, добавляем демо-записи
        _addDemoEntries();
      }
    } catch (e) {
      print('Ошибка загрузки записей: $e');
      // Если ошибка, создаем демо-записи
      _addDemoEntries();
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  // Добавление демо-записей
  Future<void> _addDemoEntries() async {
    final demoEntries = [
      DiaryEntry(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        title: 'Моя первая запись',
        content: 'Сегодня был отличный день! 🌟',
        createdAt: DateTime.now().subtract(const Duration(days: 2)),
        updatedAt: DateTime.now().subtract(const Duration(days: 2)),
      ),
      DiaryEntry(
        id: (DateTime.now().millisecondsSinceEpoch + 1).toString(),
        title: 'Вдохновение',
        content: 'Нашел отличную книгу по Flutter разработке!',
        createdAt: DateTime.now().subtract(const Duration(days: 1)),
        updatedAt: DateTime.now().subtract(const Duration(days: 1)),
      ),
    ];

    setState(() {
      _entries = demoEntries;
    });

    // Сохраняем демо-записи
    await _saveEntriesToStorage();
  }

  // Сохранение всех записей в SharedPreferences
  Future<void> _saveEntriesToStorage() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final List<Map<String, dynamic>> entriesMap = _entries
          .map((entry) => entry.toJson())
          .toList();
      final String entriesJson = json.encode(entriesMap);
      await prefs.setString('diary_entries', entriesJson);
    } catch (e) {
      print('Ошибка сохранения записей: $e');
    }
  }

  // Сохранение записи
  Future<void> _saveEntry(DiaryEntry entry) async {
    setState(() {
      final index = _entries.indexWhere((e) => e.id == entry.id);
      if (index != -1) {
        _entries[index] = entry;
      } else {
        _entries.insert(0, entry);
      }

      // Сортируем по дате обновления
      _entries.sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
    });

    // Сохраняем в постоянное хранилище
    await _saveEntriesToStorage();

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            _entries.any(
                  (e) => e.id == entry.id && e.createdAt == entry.createdAt,
                )
                ? 'Запись обновлена'
                : 'Запись создана',
          ),
          behavior: SnackBarBehavior.floating,
          backgroundColor: Colors.green[400],
          duration: const Duration(seconds: 1),
        ),
      );
    }
  }

  // Удаление записи
  Future<void> _deleteEntry(DiaryEntry entry) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text('Удалить запись?'),
        content: Text('Вы уверены, что хотите удалить "${entry.title}"?'),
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
      setState(() {
        _entries.removeWhere((e) => e.id == entry.id);
      });

      // Сохраняем изменения
      await _saveEntriesToStorage();

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Text('Запись удалена'),
            behavior: SnackBarBehavior.floating,
            backgroundColor: Colors.red[400],
            duration: const Duration(seconds: 1),
          ),
        );
      }
    }
  }

  // Открыть редактор заметки
  Future<void> _openEntryEditor({DiaryEntry? entry}) async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => DiaryEntryEditor(
          entry: entry,
          onSave: _saveEntry,
          onDelete: entry != null ? _deleteEntry : null,
        ),
      ),
    );

    if (result == true && mounted) {
      // Обновляем список при возврате
      setState(() {});
    }
  }

  String _formatDate(DateTime date) {
    final now = DateTime.now();
    if (date.year == now.year &&
        date.month == now.month &&
        date.day == now.day) {
      return 'Сегодня';
    } else if (date.year == now.year &&
        date.month == now.month &&
        date.day == now.day - 1) {
      return 'Вчера';
    } else {
      return DateFormat('d MMMM yyyy', 'ru').format(date);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text(
          'Личный дневник',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 28,
            letterSpacing: -0.5,
          ),
        ),
        centerTitle: false,
        backgroundColor: Colors.white,
        elevation: 0,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(height: 1, color: Colors.grey[200]),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: Colors.black87),
            onPressed: () {
              // TODO: Добавить поиск
            },
          ),
        ],
      ),
      body: _isLoading
          ? const Center(
              child: CircularProgressIndicator(color: Color(0xFF9B59B6)),
            )
          : _entries.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.auto_awesome, size: 64, color: Colors.grey[400]),
                  const SizedBox(height: 16),
                  Text(
                    'Нет записей',
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.grey[600],
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Нажмите на кнопку "+" чтобы создать первую запись',
                    style: TextStyle(fontSize: 14, color: Colors.grey[500]),
                  ),
                ],
              ),
            )
          : AnimatedBuilder(
              animation: _animationController,
              builder: (context, child) {
                return ListView.builder(
                  padding: const EdgeInsets.only(top: 8, bottom: 80),
                  itemCount: _entries.length,
                  itemBuilder: (context, index) {
                    final entry = _entries[index];
                    return FadeTransition(
                      opacity: _animationController.drive(
                        Tween<double>(
                          begin: 0,
                          end: 1,
                        ).chain(CurveTween(curve: Curves.easeOut)),
                      ),
                      child: SlideTransition(
                        position: _animationController.drive(
                          Tween<Offset>(
                            begin: const Offset(0, 0.1),
                            end: Offset.zero,
                          ).chain(CurveTween(curve: Curves.easeOutCubic)),
                        ),
                        child: Container(
                          margin: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(16),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.grey.withOpacity(0.05),
                                blurRadius: 10,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: Material(
                            color: Colors.transparent,
                            child: InkWell(
                              onTap: () => _openEntryEditor(entry: entry),
                              borderRadius: BorderRadius.circular(16),
                              child: Padding(
                                padding: const EdgeInsets.all(16),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        Expanded(
                                          child: Text(
                                            entry.title.isEmpty
                                                ? 'Без названия'
                                                : entry.title,
                                            style: const TextStyle(
                                              fontSize: 18,
                                              fontWeight: FontWeight.w600,
                                              letterSpacing: -0.3,
                                            ),
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ),
                                        Container(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 8,
                                            vertical: 4,
                                          ),
                                          decoration: BoxDecoration(
                                            color: Colors.grey[100],
                                            borderRadius: BorderRadius.circular(
                                              8,
                                            ),
                                          ),
                                          child: Text(
                                            _formatDate(entry.updatedAt),
                                            style: TextStyle(
                                              fontSize: 11,
                                              color: Colors.grey[600],
                                            ),
                                          ),
                                        ),
                                        const SizedBox(width: 8),
                                        PopupMenuButton(
                                          shape: RoundedRectangleBorder(
                                            borderRadius:
                                            BorderRadius.circular(12),
                                            side: BorderSide(
                                              color: Colors.grey[200]!,
                                              width: 1,
                                            ),
                                            
                                          ),
                                          color: Colors.white,
                                          elevation: 0,
                                          icon: Icon(
                                            Icons.more_vert,
                                            color: Colors.grey[600],
                                            size: 20,
                                          ),
                                          onSelected: (value) {
                                            if (value == 'delete') {
                                              _deleteEntry(entry);
                                            } else if (value == 'edit') {
                                              _openEntryEditor(entry: entry);
                                            }
                                          },
                                          itemBuilder: (context) => [
                                            const PopupMenuItem(
                                              value: 'edit',
                                              child: Row(
                                                children: [
                                                  Icon(Icons.edit, size: 20),
                                                  SizedBox(width: 12),
                                                  Text('Редактировать'),
                                                ],
                                              ),
                                            ),
                                            const PopupMenuItem(
                                              value: 'delete',
                                              child: Row(
                                                children: [
                                                  Icon(
                                                    Icons.delete_outline,
                                                    size: 20,
                                                    color: Colors.red,
                                                  ),
                                                  SizedBox(width: 12),
                                                  Text(
                                                    'Удалить',
                                                    style: TextStyle(
                                                      color: Colors.red,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 8),
                                    Text(
                                      entry.content,
                                      style: TextStyle(
                                        fontSize: 14,
                                        color: Colors.grey[700],
                                        height: 1.4,
                                      ),
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    const SizedBox(height: 8),
                                    Row(
                                      children: [
                                        Icon(
                                          Icons.edit_note,
                                          size: 14,
                                          color: Colors.grey[400],
                                        ),
                                        const SizedBox(width: 4),
                                        Text(
                                          'Обновлено ${DateFormat('HH:mm').format(entry.updatedAt)}',
                                          style: TextStyle(
                                            fontSize: 11,
                                            color: Colors.grey[400],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _openEntryEditor(),
        backgroundColor: Colors.green.shade400,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
          ),
        
        child:  Icon(LucideIcons.plus, size: 28, color: Colors.white,),
      ),
    );
  }
}

// Страница редактора заметок
