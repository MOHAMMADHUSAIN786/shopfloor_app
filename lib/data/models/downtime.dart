class DowntimeEvent {
  final String id;
  final String machineId;
  final String start;
  final String? end;
  final String parent;
  final String child;
  final String sync;

  DowntimeEvent({
    required this.id,
    required this.machineId,
    required this.start,
    this.end,
    required this.parent,
    required this.child,
    required this.sync,
  });
}
