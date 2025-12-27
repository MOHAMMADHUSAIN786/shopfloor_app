class AlertEvent {
  final String id;
  final String machineId;
  final String severity;
  final String message;
  final String ts;

  AlertEvent(this.id, this.machineId, this.severity, this.message, this.ts);

  factory AlertEvent.fromJson(Map<String, dynamic> json) {
    return AlertEvent(
      json['id'],
      json['machine_id'],
      json['severity'],
      json['msg'],
      json['ts'],
    );
  }
}
