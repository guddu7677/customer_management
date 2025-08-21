import 'package:flutter/material.dart';
import '../services/database_helper.dart';

class DatabaseTestWidget extends StatefulWidget {
  const DatabaseTestWidget({Key? key}) : super(key: key);

  @override
  State<DatabaseTestWidget> createState() => _DatabaseTestWidgetState();
}

class _DatabaseTestWidgetState extends State<DatabaseTestWidget> {
  String _testResult = 'Not tested';
  bool _isLoading = false;

  Future<void> _testDatabase() async {
    setState(() {
      _isLoading = true;
      _testResult = 'Testing...';
    });

    try {
      final dbHelper = DatabaseHelper();
      
      // Test 1: Connection
      bool connected = await dbHelper.testConnection();
      if (!connected) {
        setState(() {
          _testResult = 'Database connection failed';
          _isLoading = false;
        });
        return;
      }

      // Test 2: Database info
      await dbHelper.getDatabaseInfo();

      // Test 3: Try to get all customers
      final customers = await dbHelper.getAllCustomers();
      
      setState(() {
        _testResult = 'Database working! Found ${customers.length} customers';
        _isLoading = false;
      });
      
    } catch (e) {
      setState(() {
        _testResult = 'Database error: $e';
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Database Status',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              _testResult,
              style: TextStyle(
                fontSize: 14,
                color: _testResult.startsWith('Database working') 
                    ? Colors.green 
                    : _testResult.contains('error') || _testResult.contains('failed')
                        ? Colors.red 
                        : Colors.orange,
              ),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: _isLoading ? null : _testDatabase,
              child: _isLoading 
                  ? const SizedBox(
                      height: 16,
                      width: 16,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Text('Test Database'),
            ),
          ],
        ),
      ),
    );
  }
}