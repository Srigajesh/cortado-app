class Cafe {
  const Cafe({
    required this.id,
    required this.name,
    required this.branchLabel,
    required this.address,
    required this.phone,
    required this.image,
    required this.services,
  });

  final String id;

  /// Display name, e.g. "CORTADO - Askar".
  final String name;

  /// Short label for the home header, e.g. "Seef Branch".
  final String branchLabel;
  final String address;
  final String phone;
  final String image;
  final List<String> services;

  bool supports(String service) => services.contains(service);
}
