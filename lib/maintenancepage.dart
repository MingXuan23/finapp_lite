import 'package:flutter/material.dart';

class MaintenancePage extends StatelessWidget {
  const MaintenancePage({super.key});

  @override
  Widget build(BuildContext context) {
    // Determine screen width for responsive design
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 600;

    return Scaffold(
      backgroundColor: Colors.blueGrey[50],
      body: Center(
        child: Container(
          width: isMobile ? screenWidth * 0.9 : 450,
          padding: const EdgeInsets.all(32.0),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16.0),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                spreadRadius: 2,
                blurRadius: 10,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              // Icon - representing maintenance/settings/tools
              const Icon(
                Icons.construction,
                size: 80.0,
                color: Colors.indigo,
              ),
              const SizedBox(height: 24.0),

              // Title
              Text(
                'Under Major Maintenance',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: isMobile ? 24.0 : 28.0,
                  fontWeight: FontWeight.bold,
                  color: Colors.indigo[900],
                ),
              ),
              const SizedBox(height: 16.0),

              // Description
              Text(
                'We are currently performing a major update to bring you new features and improvements. We apologize for the inconvenience.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: isMobile ? 16.0 : 18.0,
                  color: Colors.grey[700],
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 24.0),

              // Expected Downtime Message
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10.0),
                decoration: BoxDecoration(
                  color: Colors.indigo[50],
                  borderRadius: BorderRadius.circular(8.0),
                ),
                child: Text(
                  'Expected to be back online in next year.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: isMobile ? 14.0 : 16.0,
                    fontWeight: FontWeight.w500,
                    color: Colors.indigo,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}