import 'package:flutter/material.dart';

class CommunityAlertsScreen extends StatelessWidget {
  final String namefromlogin;
  const CommunityAlertsScreen(this.namefromlogin, {super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> alerts = [
      {
        "title": "Fire",
        "time": "5m ago",
        "desc": "Factory Fire Reported",
        "severity": "High Severity",
        "icon": Icons.local_fire_department,
        "gradient": [Color(0xFFF57C00), Color(0xFFFFB74D)],
        "light": Color(0xFFFFF3E0),
      },
      {
        "title": "Theft",
        "time": "25m ago",
        "desc": "Wallet Stolen",
        "severity": "Medium Severity",
        "icon": Icons.security,
        "gradient": [Color(0xFF0D47A1), Color(0xFF42A5F5)],
        "light": Color(0xFFE3F2FD),
      },
      {
        "title": "Firing",
        "time": "1h ago",
        "desc": "Gunshots Heard",
        "severity": "Very High Severity",
        "icon": Icons.warning,
        "gradient": [Color(0xFFB71C1C), Color(0xFFE53935)],
        "light": Color(0xFFFDECEA),
      },
      {
        "title": "Accident",
        "time": "2h ago",
        "desc": "Minor Car Collision",
        "severity": "Low Severity",
        "icon": Icons.car_crash,
        "gradient": [Color(0xFF455A64), Color(0xFF90A4AE)],
        "light": Color(0xFFECEFF1),
      },
    ];

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Row(
          children: [
            Image.asset('assets/images/logo.png', height: 35),
            const Spacer(),
            CircleAvatar(
              radius: 18,
              backgroundColor: const Color(0xFF1565C0),
              child: Text(
                namefromlogin.isNotEmpty
                    ? namefromlogin[0].toUpperCase()
                    : "A",
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            )
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            /// 🔔 ALERTS LIST
            Expanded(
              child: ListView.builder(
                itemCount: alerts.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: AlertCard(alert: alerts[index]),
                  );
                },
              ),
            ),

            /// 🔵 VIEW ALL ALERTS BUTTON
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1565C0),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  "View All Alerts",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// ✅ Reusable Alert Card Widget
class AlertCard extends StatelessWidget {
  final Map<String, dynamic> alert;
  const AlertCard({super.key, required this.alert});

  Color getSeverityColor(String severity) {
    switch (severity) {
      case "Very High Severity":
        return Colors.red;
      case "High Severity":
        return Colors.orange;
      case "Medium Severity":
        return Colors.yellow[800]!;
      case "Low Severity":
        return Colors.green;
      default:
        return Colors.blue;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 4,
            offset: Offset(0, 2),
          )
        ],
      ),
      child: Column(
        children: [
          /// Top gradient
          Container(
            height: 50,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: alert["gradient"],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(12),
                topRight: Radius.circular(12),
              ),
            ),
            child: Row(
              children: [
                Icon(
                  alert["icon"],
                  color: Colors.white,
                  size: 28,
                ),
                const SizedBox(width: 8),
                Text(
                  alert["title"],
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Spacer(),
                Text(
                  alert["time"],
                  style: const TextStyle(color: Colors.white),
                ),
              ],
            ),
          ),

          /// Bottom light section
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: alert["light"],
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(12),
                bottomRight: Radius.circular(12),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  alert["desc"],
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Icon(
                      Icons.circle,
                      color: getSeverityColor(alert["severity"]),
                      size: 14,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      alert["severity"],
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
