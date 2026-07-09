import '../models/user.dart';

List<User> sortAndFilterUsers(List<User> users) {
  final filteredUsers =
      users.where((user) => user.website.trim().isNotEmpty).toList();

  filteredUsers.sort(
    (a, b) => a.company.name.compareTo(b.company.name),
  );

  return filteredUsers;
}