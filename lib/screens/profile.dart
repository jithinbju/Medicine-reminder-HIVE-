import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen(
      {Key? key, required String userName, required String userEmail})
      : super(key: key);

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  String userName = "";
  String userEmail = "";

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  // Load saved user data
  Future<void> _loadUserData() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      userName = prefs.getString("userName") ?? "Guest User";
      userEmail = prefs.getString("userEmail") ?? "guest@example.com";
    });
  }

  // Save updated user name
  Future<void> _saveUserName(String name) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString("userName", name);
    setState(() => userName = name);
  }

  // Save updated email
  Future<void> _saveUserEmail(String email) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString("userEmail", email);
    setState(() => userEmail = email);
  }

  // Logout and clear shared prefs
  Future<void> _logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
    Navigator.pushReplacementNamed(context, "/login");
  }

  // Menu Item Builder
  Widget _buildMenuItem(IconData icon, String title, VoidCallback onTap,
      {Color color = Colors.black}) {
    return ListTile(
      leading: Icon(icon, color: color),
      title: Text(
        title,
        style: TextStyle(color: color),
      ),
      trailing:
          const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
      onTap: onTap,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white, 
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 40),

            
            CircleAvatar(
              radius: 50,
              backgroundColor: Colors.green, // Light green avatar
              child: const Icon(Icons.person, size: 60, color: Colors.white),
            ),
            const SizedBox(height: 12),

            // User Name
            Text(
              userName,
              style: const TextStyle(
                color: Colors.black, // Dark text
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            // Email
            Text(
              userEmail,
              style: const TextStyle(
                color: Colors.grey,
                fontSize: 14,
              ),
            ),
            const SizedBox(height: 30),

            // Menu Options
            Expanded(
              child: ListView(
                children: [
                  _buildMenuItem(Icons.edit, "Edit Profile", () async {
                    final controller =
                        TextEditingController(text: userName);
                    final result = await showDialog<String>(
                      context: context,
                      builder: (ctx) => AlertDialog(
                        title: const Text("Edit Name"),
                        content: TextField(
                          controller: controller,
                          decoration: const InputDecoration(
                              hintText: "Enter your name"),
                        ),
                        actions: [
                          TextButton(
                              onPressed: () => Navigator.pop(ctx, null),
                              child: const Text("Cancel")),
                          ElevatedButton(
                              onPressed: () =>
                                  Navigator.pop(ctx, controller.text),
                              child: const Text("Save")),
                        ],
                      ),
                    );
                    if (result != null && result.isNotEmpty) {
                      _saveUserName(result);
                    }
                  }, color: Colors.black),
                  _buildMenuItem(Icons.notifications, "Notifications", () {},
                      color: Colors.black),
                  _buildMenuItem(Icons.settings, "Settings", () {},
                      color: Colors.black),
                  _buildMenuItem(Icons.help_outline, "Help & Support", () {},
                      color: Colors.black),
                  _buildMenuItem(Icons.logout, "Logout", _logout,
                      color: Colors.red),
                ],
              ),
            ),

            // Version
            const Padding(
              padding: EdgeInsets.only(bottom: 16.0),
              child: Text(
                "Version 1.0.0",
                style: TextStyle(color: Colors.grey),
              ),
            )
          ],
        ),
      ),
    );
  }
}
