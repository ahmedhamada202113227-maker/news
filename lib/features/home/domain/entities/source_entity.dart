class SourceEntity {
  final String? sourceId;
  final String? sourceName;

  SourceEntity({ this.sourceId,  this.sourceName});

  factory SourceEntity.fromJson(Map<String, dynamic> json) {
    return SourceEntity(
      sourceId: json['id'],
      sourceName: json['name'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': sourceId,
      'name': sourceName,
    };
  }
}
