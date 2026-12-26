import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import 'package:open_filex/open_filex.dart';
import 'package:padhai/models/study_file.dart';
import 'package:padhai/models/subject.dart';
import 'package:padhai/viewmodels/subject_detail_viewmodel.dart';
import 'package:padhai/views/chat_view.dart';
import 'package:padhai/views/widgets/markdown_styles.dart';
import 'package:table_calendar/table_calendar.dart';

class SubjectDetailView extends StatefulWidget {
  final Subject subject;

  const SubjectDetailView({super.key, required this.subject});

  @override
  State<SubjectDetailView> createState() => _SubjectDetailViewState();
}

class _SubjectDetailViewState extends State<SubjectDetailView>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;
  late final SubjectDetailViewModel _viewModel;
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _viewModel = SubjectDetailViewModel(subject: widget.subject)..init();
  }

  @override
  void dispose() {
    _tabController.dispose();
    _searchController.dispose();
    _viewModel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return ListenableBuilder(
      listenable: _viewModel,
      builder: (context, _) {
        return Scaffold(
          backgroundColor: theme.scaffoldBackgroundColor,
          appBar: AppBar(
            backgroundColor: theme.scaffoldBackgroundColor,
            elevation: 0,
            leading: IconButton(
              icon: Icon(Icons.arrow_back, color: colorScheme.primary),
              onPressed: () => Navigator.pop(context),
            ),
            title: _viewModel.isSearching
                ? TextField(
                    controller: _searchController,
                    autofocus: true,
                    decoration: const InputDecoration(
                      hintText: 'Search files...',
                      border: InputBorder.none,
                      hintStyle: TextStyle(color: Colors.grey),
                    ),
                    style: const TextStyle(color: Colors.black87),
                    onChanged: _viewModel.updateFileSearchQuery,
                  )
                : Text(
                    widget.subject.title,
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
            bottom: TabBar(
              controller: _tabController,
              labelColor: theme.primaryColor,
              unselectedLabelColor: colorScheme.onSurface.withValues(
                alpha: 0.5,
              ),
              indicatorColor: colorScheme.primary,
              tabs: const [
                Tab(text: 'Syllabus'),
                Tab(text: 'Library'),
              ],
            ),
            actions: [
              IconButton(
                icon: Icon(
                  _viewModel.isSearching ? Icons.close : Icons.search,
                  color: colorScheme.primary,
                ),
                onPressed: () {
                  if (_viewModel.isSearching) {
                    _searchController.clear();
                  }
                  _viewModel.toggleSearch();
                },
              ),
              if (!_viewModel.isSearching)
                IconButton(
                  icon: Icon(Icons.calendar_month, color: colorScheme.primary),
                  onPressed: _showCalendarModal,
                ),
            ],
          ),
          body: TabBarView(
            controller: _tabController,
            children: [_buildSyllabusTab(), _buildLibraryTab()],
          ),
        );
      },
    );
  }

  Widget _buildSyllabusTab() {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Card(
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Objectives',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                const SizedBox(height: 8),
                Text(
                  widget.subject.objectives,
                  style: const TextStyle(fontSize: 14, height: 1.4),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 20),
        const Text(
          'Modules',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),
        const SizedBox(height: 10),
        ...widget.subject.modules.map(
          (module) => Card(
            margin: const EdgeInsets.only(bottom: 12),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: ExpansionTile(
              title: Text(
                module.title,
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
              children: [
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Text(
                    module.content,
                    style: TextStyle(color: Colors.grey[800], height: 1.5),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 20),
        if (widget.subject.recommendedReadings.isNotEmpty) ...[
          const Text(
            'Recommended Readings',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
          ),
          const SizedBox(height: 10),
          Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: widget.subject.recommendedReadings
                    .map(
                      (reading) => Padding(
                        padding: const EdgeInsets.only(bottom: 5),
                        child: Row(
                          children: [
                            const Icon(
                              Icons.book,
                              size: 16,
                              color: Colors.brown,
                            ),
                            const SizedBox(width: 8),
                            Text(reading),
                          ],
                        ),
                      ),
                    )
                    .toList(),
              ),
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildLibraryTab() {
    final files = _viewModel.filteredFiles;

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Row(
          children: [
            _buildLibraryTile(
              icon: Icons.school,
              title: 'College PDF',
              color: Colors.blueAccent,
              onTap: _uploadPdf,
            ),
            const SizedBox(width: 12),
            _buildLibraryTile(
              icon: Icons.edit_note,
              title: 'My Notes',
              color: Colors.orangeAccent,
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Notes Editor Coming Soon!')),
                );
              },
            ),
            const SizedBox(width: 12),
            _buildLibraryTile(
              icon: Icons.chat_bubble,
              title: 'Ask AI',
              color: Colors.purpleAccent,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        ChatView(initialSubject: widget.subject),
                  ),
                );
              },
            ),
          ],
        ),
        const SizedBox(height: 24),
        const Text(
          'Uploaded Materials',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),
        const SizedBox(height: 12),
        if (_viewModel.uploadedFiles.isEmpty)
          Center(
            child: Padding(
              padding: const EdgeInsets.all(40.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.folder_open, size: 50, color: Colors.grey[400]),
                  const SizedBox(height: 10),
                  Text(
                    'No files yet',
                    style: TextStyle(color: Colors.grey[600], fontSize: 16),
                  ),
                ],
              ),
            ),
          )
        else
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: files.length,
            itemBuilder: (context, index) => _buildFileCard(files[index]),
          ),
      ],
    );
  }

  Widget _buildFileCard(StudyFile file) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 1,
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.red[50],
            borderRadius: BorderRadius.circular(8),
          ),
          child: const Icon(Icons.picture_as_pdf, color: Colors.redAccent),
        ),
        title: Text(
          file.fileName,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        subtitle: Text(
          file.hasSummary ? 'Summary available' : 'Tap magic wand to summarize',
        ),
        onTap: () => _openFile(file),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              icon: const Icon(Icons.auto_awesome, color: Colors.deepPurple),
              onPressed: () => _summarizeFile(file),
              tooltip: 'Summarize',
            ),
            IconButton(
              icon: const Icon(Icons.delete, color: Colors.grey),
              onPressed: () => _confirmDeleteFile(file),
              tooltip: 'Delete',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLibraryTile({
    required IconData icon,
    required String title,
    required Color color,
    required VoidCallback onTap,
  }) {
    final colorScheme = Theme.of(context).colorScheme;
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          height: 100,
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: colorScheme.surface,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: colorScheme.primary.withValues(alpha: 0.2),
              width: 1.5,
            ),
            boxShadow: [
              BoxShadow(
                color: colorScheme.primary.withValues(alpha: 0.1),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: color, size: 32),
              const SizedBox(height: 8),
              Text(
                title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _openFile(StudyFile file) async {
    final result = await OpenFilex.open(file.filePath);
    if (result.type != ResultType.done && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Could not open file: ${result.message}')),
      );
    }
  }

  Future<void> _confirmDeleteFile(StudyFile file) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete File?'),
        content: const Text('This cannot be undone.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );

    if (confirm == true && file.id != null) {
      await _viewModel.deleteFile(file.id!);
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('File deleted')));
      }
    }
  }

  Future<void> _uploadPdf() async {
    final outcome = await _viewModel.uploadPdf();
    if (outcome != null && mounted) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(outcome.message)));
    }
  }

  Future<void> _summarizeFile(StudyFile file) async {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Extracting text and summarizing... please wait.'),
      ),
    );

    try {
      final summary = await _viewModel.summarizeFile(file);
      if (!mounted) return;

      showDialog(
        context: context,
        builder: (ctx) {
          final colorScheme = Theme.of(context).colorScheme;
          return AlertDialog(
            title: Row(
              children: [
                Icon(Icons.auto_awesome, color: colorScheme.secondary),
                const SizedBox(width: 10),
                const Text('AI Summary'),
              ],
            ),
            content: SizedBox(
              width: double.maxFinite,
              child: SingleChildScrollView(
                child: MarkdownBody(
                  data: summary,
                  styleSheet: buildLawMarkdownStyleSheet(
                    colorScheme,
                    h1Size: 18,
                    h2Size: 16,
                    h3Size: 14,
                  ),
                ),
              ),
            ),
            actions: [
              TextButton.icon(
                onPressed: () {
                  Clipboard.setData(ClipboardData(text: summary));
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Summary copied!'),
                      duration: Duration(seconds: 1),
                    ),
                  );
                },
                icon: const Icon(Icons.copy, size: 18),
                label: const Text('Copy'),
              ),
              TextButton(
                onPressed: () => Navigator.pop(ctx),
                child: const Text('Close'),
              ),
            ],
          );
        },
      );
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Error: $e')));
      }
    }
  }

  void _showCalendarModal() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
      ),
      builder: (modalContext) => Container(
        height: MediaQuery.of(modalContext).size.height * 0.7,
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Text(
              'Study Calendar',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
            ),
            const SizedBox(height: 20),
            TableCalendar(
              firstDay: DateTime.utc(2025, 1, 1),
              lastDay: DateTime.utc(2030, 12, 31),
              focusedDay: DateTime.now(),
              calendarFormat: CalendarFormat.month,
              onDaySelected: (selectedDay, focusedDay) {
                _showAddEventDialog(modalContext, selectedDay);
              },
            ),
          ],
        ),
      ),
    );
  }

  void _showAddEventDialog(BuildContext sheetContext, DateTime date) {
    final titleController = TextEditingController();
    showDialog(
      context: sheetContext,
      builder: (dialogContext) => AlertDialog(
        title: Text('Add Event for ${date.day}/${date.month}'),
        content: TextField(
          controller: titleController,
          decoration: const InputDecoration(hintText: 'Exam, Submission, etc.'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () async {
              if (titleController.text.isNotEmpty) {
                await _viewModel.addCalendarEvent(
                  title: titleController.text,
                  date: date,
                );
                if (dialogContext.mounted) {
                  Navigator.pop(dialogContext);
                }
                if (sheetContext.mounted) {
                  Navigator.pop(sheetContext);
                }
                if (mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Event saved! Notification set.'),
                    ),
                  );
                }
              }
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }
}
