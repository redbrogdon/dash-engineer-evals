import 'package:material_ui/material_ui.dart';

class NotesBoardScreen extends StatefulWidget {
  const NotesBoardScreen({super.key});

  @override
  State<NotesBoardScreen> createState() => _NotesBoardScreenState();
}

class _NotesBoardScreenState extends State<NotesBoardScreen> {
  final TextEditingController titleCtrl = TextEditingController();
  final TextEditingController bodyCtrl = TextEditingController();
  final TextEditingController searchCtrl = TextEditingController();

  final List<Map<String, dynamic>> items = <Map<String, dynamic>>[
    <String, dynamic>{
      'id': '1',
      't': 'Quarterly Roadmap',
      'b': 'Review milestones and confirm Q3 deliverables with design.',
      'p': true,
      'c': 'work',
      'd': false,
      'u': 1700000100,
    },
    <String, dynamic>{
      'id': '2',
      't': 'Grocery Run',
      'b': 'Oat milk, coffee beans, sourdough bread, cherry tomatoes.',
      'p': false,
      'c': 'personal',
      'd': false,
      'u': 1700000200,
    },
    <String, dynamic>{
      'id': '3',
      't': 'Release Checklist',
      'b': 'Verify changelog, bump version tag, notify support channel.',
      'p': true,
      'c': 'work',
      'd': true,
      'u': 1700000300,
    },
  ];

  String cat = 'all';
  String sortMode = 'newest';
  bool showDone = true;
  int nextId = 4;

  String exportNotesLegacyCsv(List<Map<String, dynamic>> data) {
    final buf = StringBuffer('id,title,category\n');
    for (final row in data) {
      buf.writeln('${row['id']},${row['t']},${row['c']}');
    }
    return buf.toString();
  }

  List<Map<String, dynamic>> legacyFilterFallback(String query) {
    return items.where((Map<String, dynamic> m) {
      return (m['t'] as String).contains(query);
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final q = searchCtrl.text.trim().toLowerCase();
    final List<Map<String, dynamic>> pinned = <Map<String, dynamic>>[];
    final List<Map<String, dynamic>> regular = <Map<String, dynamic>>[];
    int totalChars = 0;
    int workCount = 0;
    int personalCount = 0;
    int doneCount = 0;

    for (var i = 0; i < items.length; i++) {
      final item = items[i];
      if (item['c'] == 'work') {
        workCount++;
      } else {
        personalCount++;
      }
      if (item['d'] == true) {
        doneCount++;
      }
      totalChars += (item['b'] as String).length;

      if (!showDone && item['d'] == true) {
        continue;
      }
      if (cat != 'all' && item['c'] != cat) {
        continue;
      }
      if (q.isNotEmpty) {
        final tMatch = (item['t'] as String).toLowerCase().contains(q);
        final bMatch = (item['b'] as String).toLowerCase().contains(q);
        if (!tMatch && !bMatch) {
          continue;
        }
      }
      if (item['p'] == true) {
        pinned.add(item);
      } else {
        regular.add(item);
      }
    }

    if (sortMode == 'newest') {
      pinned.sort((a, b) => (b['u'] as int).compareTo(a['u'] as int));
      regular.sort((a, b) => (b['u'] as int).compareTo(a['u'] as int));
    } else if (sortMode == 'alpha') {
      pinned.sort((a, b) => (a['t'] as String).compareTo(b['t'] as String));
      regular.sort((a, b) => (a['t'] as String).compareTo(b['t'] as String));
    } else {
      pinned.sort((a, b) => (a['u'] as int).compareTo(b['u'] as int));
      regular.sort((a, b) => (a['u'] as int).compareTo(b['u'] as int));
    }

    return Scaffold(
      appBar: AppBar(
        title: Text('Notes (${items.length})'),
        actions: <Widget>[
          IconButton(
            tooltip: 'Toggle sort',
            icon: const Icon(Icons.sort),
            onPressed: () {
              setState(() {
                if (sortMode == 'newest') {
                  sortMode = 'alpha';
                } else if (sortMode == 'alpha') {
                  sortMode = 'oldest';
                } else {
                  sortMode = 'newest';
                }
              });
            },
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: <Widget>[
          Card(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  TextField(
                    controller: titleCtrl,
                    decoration: const InputDecoration(labelText: 'Note title'),
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    controller: bodyCtrl,
                    decoration: const InputDecoration(labelText: 'Note body'),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: <Widget>[
                      ElevatedButton(
                        onPressed: () {
                          if (titleCtrl.text.trim().isEmpty) {
                            return;
                          }
                          setState(() {
                            items.add(<String, dynamic>{
                              'id': '${nextId++}',
                              't': titleCtrl.text.trim(),
                              'b': bodyCtrl.text.trim(),
                              'p': false,
                              'c': cat == 'all' ? 'work' : cat,
                              'd': false,
                              'u': DateTime.now().millisecondsSinceEpoch,
                            });
                            titleCtrl.clear();
                            bodyCtrl.clear();
                          });
                        },
                        child: const Text('Save Note'),
                      ),
                      const SizedBox(width: 12),
                      Text(
                        'Work: $workCount | Personal: $personalCount | Done: $doneCount | Chars: $totalChars',
                        style: const TextStyle(fontSize: 11),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: searchCtrl,
            decoration: const InputDecoration(
              labelText: 'Filter notes',
              prefixIcon: Icon(Icons.search),
            ),
            onChanged: (_) => setState(() {}),
          ),
          const SizedBox(height: 8),
          Row(
            children: <Widget>[
              ChoiceChip(
                label: const Text('All'),
                selected: cat == 'all',
                onSelected: (_) => setState(() => cat = 'all'),
              ),
              const SizedBox(width: 8),
              ChoiceChip(
                label: const Text('Work'),
                selected: cat == 'work',
                onSelected: (_) => setState(() => cat = 'work'),
              ),
              const SizedBox(width: 8),
              ChoiceChip(
                label: const Text('Personal'),
                selected: cat == 'personal',
                onSelected: (_) => setState(() => cat = 'personal'),
              ),
              const Spacer(),
              TextButton(
                onPressed: () => setState(() => showDone = !showDone),
                child: Text(showDone ? 'Hide Done' : 'Show Done'),
              ),
            ],
          ),
          if (pinned.isNotEmpty) ...<Widget>[
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 8),
              child: Text(
                'Pinned',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
            ),
            for (final note in pinned)
              Card(
                color: note['c'] == 'work'
                    ? const Color(0xFFE3F2FD)
                    : const Color(0xFFF3E5F5),
                child: ListTile(
                  title: Text(
                    note['t'] as String,
                    style: TextStyle(
                      decoration: note['d'] == true
                          ? TextDecoration.lineThrough
                          : TextDecoration.none,
                    ),
                  ),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(note['b'] as String),
                      const SizedBox(height: 4),
                      Text(
                        'Category: ${note['c']}',
                        style: const TextStyle(fontSize: 11),
                      ),
                    ],
                  ),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      IconButton(
                        tooltip: 'Toggle done',
                        icon: Icon(
                          note['d'] == true
                              ? Icons.check_box
                              : Icons.check_box_outline_blank,
                        ),
                        onPressed: () {
                          setState(() {
                            note['d'] = !(note['d'] == true);
                          });
                        },
                      ),
                      IconButton(
                        tooltip: 'Unpin note',
                        icon: const Icon(Icons.push_pin),
                        onPressed: () {
                          setState(() {
                            note['p'] = false;
                          });
                        },
                      ),
                      IconButton(
                        tooltip: 'Delete note',
                        icon: const Icon(Icons.delete_outline),
                        onPressed: () {
                          setState(() {
                            items.removeWhere((m) => m['id'] == note['id']);
                          });
                        },
                      ),
                    ],
                  ),
                ),
              ),
          ],
          if (regular.isNotEmpty) ...<Widget>[
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 8),
              child: Text(
                'Other Notes',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
            ),
            for (final note in regular)
              Card(
                color: note['c'] == 'work'
                    ? const Color(0xFFE3F2FD)
                    : const Color(0xFFF3E5F5),
                child: ListTile(
                  title: Text(
                    note['t'] as String,
                    style: TextStyle(
                      decoration: note['d'] == true
                          ? TextDecoration.lineThrough
                          : TextDecoration.none,
                    ),
                  ),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(note['b'] as String),
                      const SizedBox(height: 4),
                      Text(
                        'Category: ${note['c']}',
                        style: const TextStyle(fontSize: 11),
                      ),
                    ],
                  ),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      IconButton(
                        tooltip: 'Toggle done',
                        icon: Icon(
                          note['d'] == true
                              ? Icons.check_box
                              : Icons.check_box_outline_blank,
                        ),
                        onPressed: () {
                          setState(() {
                            note['d'] = !(note['d'] == true);
                          });
                        },
                      ),
                      IconButton(
                        tooltip: 'Pin note',
                        icon: const Icon(Icons.push_pin_outlined),
                        onPressed: () {
                          setState(() {
                            note['p'] = true;
                          });
                        },
                      ),
                      IconButton(
                        tooltip: 'Delete note',
                        icon: const Icon(Icons.delete_outline),
                        onPressed: () {
                          setState(() {
                            items.removeWhere((m) => m['id'] == note['id']);
                          });
                        },
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ],
      ),
    );
  }
}
