enum UserRole {
  climber('andinista', 'Andinista'),
  rescuer('rescatista', 'Rescatista');

  const UserRole(this.id, this.label);

  final String id;
  final String label;
}
