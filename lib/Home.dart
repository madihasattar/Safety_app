import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:madproject/Community%20alerts.dart';
import 'package:madproject/report.dart';

class Homepage extends StatelessWidget {
  var namefromlogin;
  var incident=[
    "Theft","Fire","Firing"
  ];

  Homepage(this.namefromlogin);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: AppBar(
        backgroundColor: Colors.white,
        leadingWidth: 30, // 👈 arrow ki width kam
        titleSpacing: 10,  // 👈 title ko left ke qareeb lao
        title: Container(
          height: 40,
          child: Row(
            children: [
              Image.asset(
                'assets/images/logo.png',
                height: 40,
              ),
              SizedBox(width: 10),
              SizedBox(
                width: 210,
                child: SearchBar(
                  hintText: "Search here",
                ),
              ),
              Spacer(),
              CircleAvatar(
                radius: 20,
                backgroundColor: Color(0xFF1565C0),
                child: Text(
                  namefromlogin[0],
                  style: TextStyle(
                    fontSize: 20,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // 🔵 Welcome Card
            Padding(
              padding: const EdgeInsets.all(12),
              child: Container(
                height: 150,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                 color: Color(0xFF1565C0),
                  //color: Color(0xFF0D47A1),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black26,
                      blurRadius: 5,
                      offset: Offset(2, 2),
                    ),
                  ],
                ),
                padding: const EdgeInsets.all(15),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Welcome, $namefromlogin",
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 5),
                    const Text(
                      "Stay secure with your community",
                      style: TextStyle(color: Colors.white70),
                    ),
                    const Spacer(),
                    ElevatedButton(
                      onPressed: () {
                        Navigator.push(context, MaterialPageRoute(builder: (context)=>CommunityAlertsScreen(namefromlogin)));
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: Color(0xFF1565C0),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                      child: const Text("Emergency SOS"),
                    )
                  ],
                ),
              ),
            ),

            // 🔔 Alert + Safety Score Cards
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Row(
                children: [

                  // Alert Card
                  Expanded(
                    child: Container(
                      height: 110,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(18),
                        gradient: const LinearGradient(
                          colors: [
                            Color(0xFFFF6F00),
                            Color(0xFFFFA000),
                          ],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        boxShadow: const [
                          BoxShadow(
                            color: Colors.black26,
                            blurRadius: 4,
                            offset: Offset(2, 2),
                          ),
                        ],
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: const [
                          Icon(Icons.notifications_active,
                              color: Colors.white, size: 30),
                          SizedBox(height: 8),
                          Text(
                            "Alerts",
                            style: TextStyle(color: Colors.white70),
                          ),
                          Text(
                            "5",
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(width: 12),

                  // Safety Score Card
                  Expanded(
                    child: Container(
                      height: 110,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(18),
                        gradient: const LinearGradient(
                          colors: [
                            Color(0xFF2E7D32),
                            Color(0xFF66BB6A),
                          ],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        boxShadow: const [
                          BoxShadow(
                            color: Colors.black26,
                            blurRadius: 4,
                            offset: Offset(2, 2),
                          ),
                        ],
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: const [
                          Icon(Icons.shield,
                              color: Colors.white, size: 30),
                          SizedBox(height: 8),
                          Text(
                            "Safety Score",
                            style: TextStyle(color: Colors.white70),
                          ),
                          Text(
                            "82%",
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // 📰 Recent Incidents
            const Padding(
              padding: EdgeInsets.all(12),
              child: Text(
                "Recent Incidents",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1565C0),
                ),
              ),
            ),

            SizedBox(
              height: 110,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                itemCount: incident.length,
                itemBuilder: (context, index) {

                  // icon logic based on incident type
                  IconData incidentIcon;
                  if (incident[index] == "Fire") {
                    incidentIcon = Icons.local_fire_department;
                  } else if (incident[index] == "Theft") {
                    incidentIcon = Icons.lock;
                  } else {
                    incidentIcon = Icons.warning;
                  }

                  return Container(
                    width: 130,
                    margin: const EdgeInsets.only(right: 10),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      gradient: const LinearGradient(
                        colors: [
                          Color(0xFFB71C1C), // dark
                          Color(0xFFE53935), // light
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      boxShadow: const [
                        BoxShadow(
                          color: Colors.black26,
                          blurRadius: 3,
                          offset: Offset(2, 2),
                        ),
                      ],
                    ),

                    // CARD CONTENT
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          incidentIcon,
                          color: Colors.white,
                          size: 35,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          incident[index],
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  );
                },
              ),

            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
