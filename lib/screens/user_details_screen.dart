import 'package:flutter/material.dart';

import '../models/user.dart';

class UserDetailsScreen extends StatelessWidget {
  final User user;

  const UserDetailsScreen({
    super.key,
    required this.user,
  });

  Widget buildInfoCard(
      IconData icon,
      String title,
      String value,
      ) {
    return Card(
      margin: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 8,
      ),
      elevation: 2,
      child: ListTile(
        leading: Icon(
          icon,
          color: Colors.blue,
        ),
        title: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Text(value),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("User Details"),
        centerTitle: true,
      ),
      body: ListView(
        children: [
          const SizedBox(height: 20),

          const CircleAvatar(
            radius: 45,
            child: Icon(
              Icons.person,
              size: 50,
            ),
          ),

          const SizedBox(height: 15),

          Center(
            child: Text(
              user.name,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          const SizedBox(height: 25),

          buildInfoCard(
            Icons.person_outline,
            "Username",
            user.username,
          ),

          buildInfoCard(
            Icons.email,
            "Email",
            user.email,
          ),

          buildInfoCard(
            Icons.phone,
            "Phone",
            user.phone,
          ),

          buildInfoCard(
            Icons.language,
            "Website",
            user.website,
          ),

          buildInfoCard(
            Icons.business,
            "Company",
            user.company.name,
          ),

          buildInfoCard(
            Icons.location_on,
            "Address",
            "${user.address.street}, ${user.address.city}",
          ),
        ],
      ),
    );
  }
}