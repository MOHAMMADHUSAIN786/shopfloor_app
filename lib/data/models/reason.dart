class ReasonNode {
  final String code;
  final String label;
  final List<ReasonNode> children;

  ReasonNode({
    required this.code,
    required this.label,
    required this.children,
  });

  factory ReasonNode.fromJson(Map<String, dynamic> json) {
    final rawChildren = json['children'];

    return ReasonNode(
      code: json['code'] as String,
      label: json['label'] as String,
      children: rawChildren == null
          ? []
          : List<ReasonNode>.from(
        rawChildren.map(
              (e) => ReasonNode.fromJson(e as Map<String, dynamic>),
        ),
      ),
    );
  }
}
