import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:super_x/View/Dashboard_Module/my_issue_screen_details.dart';

class MyIssueTrackingBody extends StatefulWidget {
  const MyIssueTrackingBody({super.key});

  @override
  State<MyIssueTrackingBody> createState() => _MyIssueTrackingBodyState();
}

class _MyIssueTrackingBodyState extends State<MyIssueTrackingBody>
    with SingleTickerProviderStateMixin {
  List<Map<String, String>> issuelist = [
    {
      "title": "Water Leakage in Roof",
      "Issue Category": "Maintenance",
      "description":
          "There is a persistent water leakage in the main hall roof whenever it rains. Needs urgent attention to prevent further damage.",
      "Date": "October 6, 2025",
      "Location": "Main Hall, Building A",
    },
    {
      "title": "Broken Street Light",
      "Issue Category": "Public Utility",
      "description":
          "Street light near the park is broken for over a week, causing inconvenience and safety concerns at night.",
      "Date": "October 5, 2025",
      "Location": "Sector 5, Road 9",
    },
  ];

  bool isLoading = true;

  late AnimationController _controller;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 800), () {
      setState(() {
        isLoading = false;
      });
    });
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );
    _fadeAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    );

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _fadeAnimation,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          elevation: 2,
          backgroundColor: Colors.white,
          centerTitle: true,
          title: Text(
            'My Issues',
            style: GoogleFonts.poppins(
              color: Colors.black87,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),

        body:
            issuelist.isEmpty
                ? Center(
                  child: Lottie.asset(
                    "assets/Lottie_Animation/No Data found.json",
                  ),
                )
                : FadeTransition(
                  opacity: _fadeAnimation,
                  child: ListView.builder(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 10,
                    ),
                    itemCount: issuelist.length,
                    itemBuilder: (context, index) {
                      final issue = issuelist[index];

                      return Container(
                        margin: const EdgeInsets.symmetric(vertical: 10),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.withOpacity(0.300),
                              blurRadius: 4,
                              spreadRadius: 2,
                              offset: const Offset(0, 4),
                            ),
                          ],
                          border: Border.all(
                            color: Colors.grey.withOpacity(0.1),
                            width: 1,
                          ),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // 🔹 Title
                              Row(
                                children: [
                                  const Icon(
                                    Icons.report_problem,
                                    color: Colors.blueAccent,
                                  ),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: Text(
                                      issue['title'] ?? "",
                                      style: GoogleFonts.poppins(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w600,
                                        color: Colors.black87,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8),

                              _buildLabel(
                                "Category",
                                issue['Issue Category'] ?? "",
                              ),
                              _buildLabel("Location", issue['Location'] ?? ""),
                              const SizedBox(height: 8),
                              Text(
                                issue['description'] ?? "",
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: GoogleFonts.poppins(
                                  color: Colors.black54,
                                  fontSize: 13.5,
                                ),
                              ),
                              const SizedBox(height: 12),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    issue['Date'] ?? "",
                                    style: GoogleFonts.poppins(
                                      fontSize: 12.5,
                                      color: Colors.grey[600],
                                    ),
                                  ),
                                  ElevatedButton(
                                    onPressed: () {
                                      Navigator.push(
                                        context,
                                        PageRouteBuilder(
                                          pageBuilder:
                                              (_, __, ___) =>
                                                  IssueDetailsScreen(
                                                    issueData: issue,
                                                  ),
                                          transitionsBuilder: (
                                            _,
                                            animation,
                                            __,
                                            child,
                                          ) {
                                            return FadeTransition(
                                              opacity: animation,
                                              child: child,
                                            );
                                          },
                                          transitionDuration: const Duration(
                                            milliseconds: 600,
                                          ),
                                        ),
                                      );
                                    },
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.blueAccent,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(25),
                                      ),
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 18,
                                        vertical: 8,
                                      ),
                                    ),
                                    child: Text(
                                      "View Details",
                                      style: GoogleFonts.poppins(
                                        color: Colors.white,
                                        fontSize: 13.5,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
      ),
    );
  }

  Widget _buildLabel(String title, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 2),
      child: RichText(
        text: TextSpan(
          children: [
            TextSpan(
              text: "$title: ",
              style: GoogleFonts.poppins(
                color: Colors.black87,
                fontWeight: FontWeight.w600,
                fontSize: 13.5,
              ),
            ),
            TextSpan(
              text: value,
              style: GoogleFonts.poppins(color: Colors.black54, fontSize: 13.5),
            ),
          ],
        ),
      ),
    );
  }
}
