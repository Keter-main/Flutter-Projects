import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import 'package:padhai/viewmodels/mock_test_viewmodel.dart';
import 'package:padhai/views/widgets/markdown_styles.dart';

class MockTestView extends StatefulWidget {
  const MockTestView({super.key});

  @override
  State<MockTestView> createState() => _MockTestViewState();
}

class _MockTestViewState extends State<MockTestView> {
  final MockTestViewModel _viewModel = MockTestViewModel();
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _marksController = TextEditingController(
    text: '100',
  );

  @override
  void dispose() {
    _titleController.dispose();
    _marksController.dispose();
    _viewModel.dispose();
    super.dispose();
  }

  Future<void> _generatePaper() async {
    final error = await _viewModel.generatePaper(
      title: _titleController.text,
      marks: _marksController.text,
    );
    if (error != null && mounted) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(error)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return ListenableBuilder(
      listenable: _viewModel,
      builder: (context, _) {
        final generatedPaper = _viewModel.generatedPaper;

        return Scaffold(
          backgroundColor: theme.scaffoldBackgroundColor,
          appBar: AppBar(
            backgroundColor: theme.scaffoldBackgroundColor,
            elevation: 0,
            leading: IconButton(
              icon: Icon(Icons.arrow_back, color: colorScheme.primary),
              onPressed: () => generatedPaper != null
                  ? _viewModel.clearPaper()
                  : Navigator.pop(context),
            ),
            title: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.teal.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(
                    Icons.assignment,
                    color: Colors.teal,
                    size: 20,
                  ),
                ),
                const SizedBox(width: 10),
                Text(
                  generatedPaper != null ? 'Generated Paper' : 'Mock Test',
                  style: TextStyle(
                    color: colorScheme.primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            actions: generatedPaper != null
                ? [
                    IconButton(
                      icon: Icon(Icons.copy, color: colorScheme.secondary),
                      onPressed: () {
                        Clipboard.setData(ClipboardData(text: generatedPaper));
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Paper copied!'),
                            duration: Duration(seconds: 1),
                          ),
                        );
                      },
                      tooltip: 'Copy Paper',
                    ),
                  ]
                : null,
          ),
          body: generatedPaper != null
              ? _buildPaperView(colorScheme, generatedPaper)
              : _buildForm(colorScheme),
        );
      },
    );
  }

  Widget _buildForm(ColorScheme colorScheme) {
    final availableModules = _viewModel.availableModules;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.teal.withValues(alpha: 0.9), Colors.teal],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              children: [
                const Icon(Icons.quiz, color: Colors.white, size: 32),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'AI Mock Paper Generator',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                      Text(
                        'Create exam-style question papers',
                        style: TextStyle(
                          color: Colors.white.withValues(alpha: 0.85),
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 28),
          _buildLabel('Subject'),
          const SizedBox(height: 10),
          _buildDropdown(
            value: _viewModel.selectedSubject,
            hint: 'Select Subject',
            items: _viewModel.availableSubjects,
            onChanged: _viewModel.selectSubject,
            colorScheme: colorScheme,
          ),
          const SizedBox(height: 20),
          _buildLabel('Modules (Select one or more)'),
          const SizedBox(height: 10),
          if (availableModules.isEmpty)
            Text(
              'Select a subject first',
              style: TextStyle(
                color: colorScheme.onSurface.withValues(alpha: 0.5),
              ),
            )
          else
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: availableModules.map((module) {
                final isSelected = _viewModel.selectedModules.contains(module);
                return FilterChip(
                  label: Text(
                    module,
                    style: TextStyle(
                      fontSize: 12,
                      color: isSelected ? Colors.white : colorScheme.onSurface,
                    ),
                  ),
                  selected: isSelected,
                  selectedColor: colorScheme.primary,
                  checkmarkColor: Colors.white,
                  backgroundColor: colorScheme.surface,
                  side: BorderSide(
                    color: colorScheme.primary.withValues(alpha: 0.3),
                  ),
                  onSelected: (selected) =>
                      _viewModel.toggleModule(module, selected),
                );
              }).toList(),
            ),
          const SizedBox(height: 20),
          _buildLabel('Paper Title'),
          const SizedBox(height: 10),
          _buildTextField(
            _titleController,
            'E.g., End Semester Examination 2024',
            colorScheme,
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildLabel('Total Marks'),
                    const SizedBox(height: 10),
                    _buildTextField(
                      _marksController,
                      '100',
                      colorScheme,
                      isNumber: true,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildLabel('Duration'),
                    const SizedBox(height: 10),
                    _buildDropdown(
                      value: _viewModel.duration,
                      hint: 'Duration',
                      items: const ['1 Hour', '2 Hours', '3 Hours'],
                      onChanged: _viewModel.setDuration,
                      colorScheme: colorScheme,
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 40),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: _viewModel.isGenerating ? null : _generatePaper,
              icon: _viewModel.isGenerating
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.white,
                      ),
                    )
                  : const Icon(Icons.auto_awesome),
              label: Text(
                _viewModel.isGenerating
                    ? 'Generating...'
                    : 'Generate Mock Paper',
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.teal,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPaperView(ColorScheme colorScheme, String paper) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: colorScheme.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: colorScheme.primary.withValues(alpha: 0.15),
          ),
        ),
        child: MarkdownBody(
          data: paper,
          styleSheet: buildLawMarkdownStyleSheet(
            colorScheme,
            paragraphHeight: 1.6,
          ),
        ),
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Text(
      text,
      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
    );
  }

  Widget _buildTextField(
    TextEditingController controller,
    String hint,
    ColorScheme colorScheme, {
    bool isNumber = false,
  }) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: colorScheme.primary.withValues(alpha: 0.25),
          width: 1.5,
        ),
      ),
      child: TextField(
        controller: controller,
        keyboardType: isNumber ? TextInputType.number : TextInputType.text,
        decoration: InputDecoration(
          hintText: hint,
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 14,
          ),
        ),
      ),
    );
  }

  Widget _buildDropdown({
    required String? value,
    required String hint,
    required List<String> items,
    required ValueChanged<String?> onChanged,
    required ColorScheme colorScheme,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: colorScheme.primary.withValues(alpha: 0.25),
          width: 1.5,
        ),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          hint: Text(hint),
          isExpanded: true,
          dropdownColor: colorScheme.surface,
          icon: Icon(Icons.keyboard_arrow_down, color: colorScheme.primary),
          items: items
              .map(
                (s) => DropdownMenuItem(
                  value: s,
                  child: Text(s, overflow: TextOverflow.ellipsis),
                ),
              )
              .toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }
}
