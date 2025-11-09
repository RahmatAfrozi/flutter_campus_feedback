class FeedbackItem {
  final String id;
  final String name;
  final String nim;
  final String faculty;
  final List<String> facilities;
  final int satisfaction; // nilai 1-5
  final String feedbackType; // "Apresiasi", "Saran", "Keluhan"
  final String message;
  final bool agreed;

  const FeedbackItem({
    required this.id,
    required this.name,
    required this.nim,
    required this.faculty,
    required this.facilities,
    required this.satisfaction,
    required this.feedbackType,
    required this.message,
    required this.agreed,
  });

  // Tambahan opsional untuk debugging atau logging
  @override
  String toString() {
    return 'FeedbackItem(id: $id, name: $name, type: $feedbackType, satisfaction: $satisfaction)';
  }

  // Tambahan opsional untuk copy data dengan perubahan kecil
  FeedbackItem copyWith({
    String? id,
    String? name,
    String? nim,
    String? faculty,
    List<String>? facilities,
    int? satisfaction,
    String? feedbackType,
    String? message,
    bool? agreed,
  }) {
    return FeedbackItem(
      id: id ?? this.id,
      name: name ?? this.name,
      nim: nim ?? this.nim,
      faculty: faculty ?? this.faculty,
      facilities: facilities ?? this.facilities,
      satisfaction: satisfaction ?? this.satisfaction,
      feedbackType: feedbackType ?? this.feedbackType,
      message: message ?? this.message,
      agreed: agreed ?? this.agreed,
    );
  }
}
