class Fortune {
  final String answer;
  final String word;
  final String phrase;
  final String tool;
  final String? image;

  const Fortune({
    required this.answer,
    required this.word,
    required this.phrase,
    required this.tool,
    this.image,
  });

  factory Fortune.fromJson(Map<String, dynamic> json) {
    return Fortune(
      answer: json['answer'] ?? json['verdict'] ?? 'maybe',
      word: json['word'] ?? 'The Unknown',
      phrase: json['phrase'] ?? 'The universe is keeping a secret.',
      tool: json['tool'] ?? 'oracle',
      image: json['image'],
    );
  }
}