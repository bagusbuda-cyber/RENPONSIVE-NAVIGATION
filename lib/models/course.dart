// 2415051064 - Made Bagus Buda Ariawan
class Course {
  final int? id;
  final String code;
  final String title;
  final int credits;
  final String status;

  const Course({
    this.id,
    required this.code,
    required this.title,
    required this.credits,
    this.status = 'planned',
  });

  factory Course.fromJson(Map<String, dynamic> json) {
    final parsedId = (json['id'] as num?)?.toInt();
    final fallbackCode = 'MOB${(parsedId ?? 0).toString().padLeft(2, '0')}';

    return Course(
      id: parsedId,
      code: (json['code'] as String?) ?? fallbackCode,
      title: (json['title'] as String?) ?? 'Tanpa Judul',
      credits: (json['credits'] as num?)?.toInt() ?? 3,
      status: (json['status'] as String?) ?? 'planned',
    );
  }

  Map<String, dynamic> toJson() => {
        'code': code,
        'title': title,
        'credits': credits,
        'status': status,
      };
}