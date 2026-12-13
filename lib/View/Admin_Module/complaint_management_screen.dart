
import 'package:flutter/material.dart';

class ComplaintManagementScreen extends StatefulWidget {
  const ComplaintManagementScreen({super.key});

  @override
  State<ComplaintManagementScreen> createState() =>
      _ComplaintManagementScreenState();
}

class _ComplaintManagementScreenState
    extends State<ComplaintManagementScreen> {
  String selectedFilter = "All";

  final List<Map<String, String>> complaints = [
    {
      "id": "CMP001",
      "title": "Garbage Overflow",
      "category": "Garbage",
      "location": "Baramati",
      "status": "Pending",
      "date": "12 Dec 2026",
    },
    {
      "id": "CMP002",
      "title": "Road Damage",
      "category": "Road",
      "location": "Pune",
      "status": "In Progress",
      "date": "11 Dec 2026",
    },
    {
      "id": "CMP003",
      "title": "Water Leakage",
      "category": "Water",
      "location": "Hadapsar",
      "status": "Resolved",
      "date": "10 Dec 2026",
    },
    {
      "id": "CMP004",
      "title": "Drainage Problem",
      "category": "Drainage",
      "location": "Wagholi",
      "status": "Pending",
      "date": "09 Dec 2026",
    },
  ];

  List<Map<String, String>> get filteredComplaints {
    if (selectedFilter == "All") {
      return complaints;
    }

    return complaints
        .where((complaint) => complaint["status"] == selectedFilter)
        .toList();
  }

  Color getStatusColor(String status) {
    switch (status) {
      case "Pending":
        return Colors.orange;
      case "In Progress":
        return Colors.blue;
      case "Resolved":
        return Colors.green;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        title: const Text(
          "Complaint Management",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Manage Complaints",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 6),

            const Text(
              "View and manage citizen-reported issues.",
              style: TextStyle(
                color: Colors.grey,
                fontSize: 14,
              ),
            ),

            const SizedBox(height: 20),

            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _buildFilterButton("All"),
                  _buildFilterButton("Pending"),
                  _buildFilterButton("In Progress"),
                  _buildFilterButton("Resolved"),
                ],
              ),
            ),

            const SizedBox(height: 18),

            Expanded(
              child: filteredComplaints.isEmpty
                  ? const Center(
                      child: Text("No complaints found."),
                    )
                  : ListView.builder(
                      itemCount: filteredComplaints.length,
                      itemBuilder: (context, index) {
                        final complaint = filteredComplaints[index];

                        return _buildComplaintCard(complaint);
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFilterButton(String filter) {
    bool isSelected = selectedFilter == filter;

    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: ChoiceChip(
        label: Text(filter),
        selected: isSelected,
        selectedColor: Colors.blue,
        backgroundColor: Colors.white,
        labelStyle: TextStyle(
          color: isSelected ? Colors.white : Colors.black87,
          fontWeight: FontWeight.w500,
        ),
        onSelected: (selected) {
          setState(() {
            selectedFilter = filter;
          });
        },
      ),
    );
  }

  Widget _buildComplaintCard(Map<String, String> complaint) {
    String status = complaint["status"]!;

    return Card(
      color: Colors.white,
      elevation: 1,
      margin: const EdgeInsets.only(bottom: 14),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
      ),
      child: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  complaint["id"]!,
                  style: const TextStyle(
                    color: Colors.grey,
                    fontSize: 12,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: getStatusColor(status).withOpacity(0.12),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    status,
                    style: TextStyle(
                      color: getStatusColor(status),
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            Text(
              complaint["title"]!,
              style: const TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            Row(
              children: [
                const Icon(Icons.category_outlined,
                    size: 16, color: Colors.grey),
                const SizedBox(width: 6),
                Text(
                  complaint["category"]!,
                  style: const TextStyle(color: Colors.grey),
                ),
                const SizedBox(width: 16),
                const Icon(Icons.location_on_outlined,
                    size: 16, color: Colors.grey),
                const SizedBox(width: 4),
                Expanded(
                  child: Text(
                    complaint["location"]!,
                    style: const TextStyle(color: Colors.grey),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 8),

            Row(
              children: [
                const Icon(Icons.calendar_today,
                    size: 14, color: Colors.grey),
                const SizedBox(width: 6),
                Text(
                  complaint["date"]!,
                  style: const TextStyle(
                    fontSize: 12,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),

            const Divider(height: 24),

            Align(
              alignment: Alignment.centerRight,
              child: TextButton.icon(
                onPressed: () {
                  _showComplaintDetails(complaint);
                },
                icon: const Icon(Icons.visibility_outlined, size: 18),
                label: const Text("View Details"),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showComplaintDetails(Map<String, String> complaint) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Complaint Details"),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: complaint.entries.map((entry) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Text("${entry.key}: ${entry.value}"),
              );
            }).toList(),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text("Close"),
            ),
          ],
        );
      },
    );
  }
}
