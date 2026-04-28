import 'package:flutter/material.dart';

class PaywallScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Spacer(),
              Icon(Icons.bolt, color: Colors.orangeAccent, size: 100),
              SizedBox(height: 24),
              Text(
                "SPARK Premium",
                style: TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 16),
              Text(
                "Unlock unlimited interests, dare sending, and voice exchange.",
                style: TextStyle(color: Colors.white70, fontSize: 16),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 48),
              _buildPlanCard("Monthly", "₹79 / month"),
              SizedBox(height: 16),
              _buildPlanCard("Annual (Best Value)", "₹599 / year (~₹50/mo)", isBestValue: true),
              Spacer(),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orangeAccent,
                  padding: EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                ),
                onPressed: () {
                  // Connect to RevenueCat Service
                  Navigator.pop(context);
                },
                child: Text("Upgrade Now", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black)),
              ),
              SizedBox(height: 16),
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: Text("Not Now", style: TextStyle(color: Colors.white54)),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPlanCard(String title, String price, {bool isBestValue = false}) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey[900],
        borderRadius: BorderRadius.circular(16),
        border: isBestValue ? Border.all(color: Colors.orangeAccent, width: 2) : null,
      ),
      padding: EdgeInsets.all(20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
              if (isBestValue)
                Padding(
                  padding: const EdgeInsets.only(top: 4.0),
                  child: Text("Save 37%", style: TextStyle(color: Colors.greenAccent, fontSize: 12)),
                ),
            ],
          ),
          Text(price, style: TextStyle(color: Colors.white70, fontSize: 16)),
        ],
      ),
    );
  }
}
