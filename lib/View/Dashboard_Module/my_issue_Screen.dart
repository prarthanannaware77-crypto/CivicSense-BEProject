import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';

class MyIssueTrackingBody extends StatefulWidget {
  const MyIssueTrackingBody({super.key});

  @override
  State<MyIssueTrackingBody> createState() => _MyIssueTrackingBodyState();
}

class _MyIssueTrackingBodyState extends State<MyIssueTrackingBody> {
  List<Map<dynamic, dynamic>> issuelist = [
    {
      "title": "Water leakage in roof",
      "Issue Category": "Maintenance",
      "description":
          "There is a persistent water leakage in the main hall roof whenever it rains.",
      "Date": "October 6, 2025",
      "Location": "Main Hall, Building A",
    },
    // {
    //   "title": "Water leakage in roof",
    //   "Issue Category": "Maintenance",
    //   "description":
    //       "There is a persistent water leakage in the main hall roof whenever it rains.",
    //   "Date": "October 6, 2025",
    //   "Location": "Main Hall, Building A",
    // },
  ];

  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 800), () {
      setState(() {
        isLoading = false;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          'My Issues',
          style: GoogleFonts.roboto(
            color: Colors.black,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body:
          issuelist.isEmpty || isLoading
              ? Center(
                child:
                    isLoading
                        ? Center(child: CircularProgressIndicator())
                        : SizedBox(
                          height: double.infinity,
                          width: double.infinity,
                          child: Lottie.asset(
                            "assets/Lottie_Animation/No Data found.json",
                          ),
                        ),
              )
              : ListView.builder(
                shrinkWrap: true,
                itemCount: issuelist.length,
                itemBuilder: (context, index) {
                  return Container(
                    padding: EdgeInsets.all(16.0),
                    margin: EdgeInsets.all(12.0),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.3),
                          spreadRadius: 2,
                          blurRadius: 5,
                          offset: Offset(0, 3),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Title of Issue",
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        SizedBox(height: 6),
                        Text(issuelist[index]['title']),
                        SizedBox(height: 12),
                        Text(
                          "Issue Category",
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        SizedBox(height: 6),
                        Text(issuelist[index]['Issue Category']),
                        SizedBox(height: 12),
                        Text(
                          "Description",
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        SizedBox(height: 6),
                        Text(issuelist[index]['description']),
                        SizedBox(height: 12),
                        Text(
                          "Date",
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        SizedBox(height: 6),
                        Text(issuelist[index]['Date']),
                        SizedBox(height: 12),
                        Text(
                          "Location",
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        SizedBox(height: 6),
                        Text(issuelist[index]['Location']),
                        SizedBox(height: 12),
                        Text(
                          "Issue Photo",
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        SizedBox(height: 6),
                        Container(
                          height: 150,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.grey),
                            borderRadius: BorderRadius.circular(8),
                            color: Colors.grey[200],
                          ),
                          child: Center(
                            child: Icon(
                              Icons.image,
                              size: 50,
                              color: Colors.grey[400],
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
    );
  }
}
