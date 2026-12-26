import 'package:path/path.dart' as p;

/// Represents an uploaded study PDF associated with a subject.
class StudyFile {
  final int? id;
  final String subjectCode;
  final String filePath;
  final String summary;
  final DateTime uploadedAt;

  const StudyFile({
    this.id,
    required this.subjectCode,
    required this.filePath,
    required this.summary,
    required this.uploadedAt,
  });

  String get fileName => p.basename(filePath);

  bool get hasSummary => summary.isNotEmpty;

  factory StudyFile.fromMap(Map<String, dynamic> map) {
    return StudyFile(
      id: map['id'] as int?,
      subjectCode: map['subject_code'] as String,
      filePath: map['file_path'] as String,
      summary: (map['summary'] as String?) ?? '',
      uploadedAt: DateTime.parse(map['uploaded_at'] as String),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      if (id != null) 'id': id,
      'subject_code': subjectCode,
      'file_path': filePath,
      'summary': summary,
      'uploaded_at': uploadedAt.toIso8601String(),
    };
  }
}
