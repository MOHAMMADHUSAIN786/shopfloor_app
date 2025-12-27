class Machine {
  final String id;
  final String name;
  final String type;
  final String status;

  Machine(this.id, this.name, this.type, this.status);

  factory Machine.fromMap(Map<String, dynamic> m) =>
      Machine(m['id'], m['name'], m['type'], m['status']);
}
