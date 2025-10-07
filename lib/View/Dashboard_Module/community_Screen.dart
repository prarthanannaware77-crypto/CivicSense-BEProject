import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:super_x/View/Dashboard_Module/community_details_page.dart';

class CommunityPage extends StatefulWidget {
  const CommunityPage({super.key});

  @override
  State<CommunityPage> createState() => _CommunityPageState();
}

class _CommunityPageState extends State<CommunityPage>
    with SingleTickerProviderStateMixin {
  List<Map<String, dynamic>> posts = [
    {
      "user": "Rahul Sharma",
      "date": "October 7, 2025",
      "description":
          "There is a water leakage near the community park. Needs urgent attention.",
      "imageUrl":
          "https://images.hindustantimes.com/rf/image_size_640x362/HT/p1/2015/06/19/Incoming/Pictures/1360745_Wallpaper2.jpg",
      "likes": 5,
      "comments": 2,
    },
    {
      "user": "Anita Desai",
      "date": "October 6, 2025",
      "description":
          "Street light not working in Sector 5. Kindly fix it at the earliest.",
      "imageUrl":
          "https://images.hindustantimes.com/rf/image_size_640x362/HT/p1/2015/06/19/Incoming/Pictures/1360745_Wallpaper2.jpg",
      "likes": 12,
      "comments": 3,
    },
    {
      "user": "Shivam Kolekar",
      "date": "October 5, 2025",
      "description": "Potholes on the main road need repair.",
      "imageUrl":
          "https://images.hindustantimes.com/rf/image_size_640x362/HT/p1/2015/06/19/Incoming/Pictures/1360745_Wallpaper2.jpg",
      "likes": 8,
      "comments": 1,
    },
  ];

  late AnimationController _controller;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );
    _fadeAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    );
    _controller.forward(); // start the fade animation
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff8fafc),
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.white,
        elevation: 1,
        title: Text(
          "Community Post",
          style: GoogleFonts.poppins(
            color: Colors.black87,
            fontWeight: FontWeight.w600,
            fontSize: 20,
          ),
        ),
        centerTitle: true,
      ),
      body:
          posts.isEmpty
              ? Center(
                child: Lottie.asset(
                  "assets/Lottie_Animation/No Data found.json",
                ),
              )
              : FadeTransition(
                opacity: _fadeAnimation,
                child: ListView.builder(
                  physics: BouncingScrollPhysics(),
                  shrinkWrap: true,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 10,
                  ),
                  itemCount: posts.length,
                  itemBuilder: (context, index) {
                    final post = posts[index];
                    return GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) {
                              return CommunityDetailsPage(issue: post);
                            },
                          ),
                        );
                      },
                      child: Card(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                        elevation: 2,
                        margin: const EdgeInsets.symmetric(vertical: 8),
                        child: Container(
                          height: 350,
                          padding: const EdgeInsets.all(12.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Username + Date
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    post['user'],
                                    style: GoogleFonts.poppins(
                                      fontWeight: FontWeight.w600,
                                      fontSize: 15,
                                    ),
                                  ),
                                  Text(
                                    post['date'],
                                    style: GoogleFonts.poppins(
                                      fontSize: 12,
                                      color: Colors.grey[600],
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8),

                              // Description (max 2 lines)
                              Text(
                                post['description'],
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: GoogleFonts.poppins(
                                  fontSize: 14,
                                  color: Colors.black87,
                                ),
                              ),

                              const SizedBox(height: 10),

                              // Image section
                              if (post['imageUrl'] != null &&
                                  post['imageUrl'] != "")
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(12),
                                  child: Image.network(
                                    post['imageUrl'],
                                    height: 200,
                                    width: double.infinity,
                                    fit: BoxFit.cover,
                                  ),
                                ),

                              const SizedBox(height: 12),

                              // Likes & Comments
                              Row(
                                children: [
                                  Icon(
                                    Icons.thumb_up_outlined,
                                    size: 18,
                                    color: Colors.blueGrey,
                                  ),
                                  const SizedBox(width: 4),
                                  Text("${post['likes']}"),
                                  const SizedBox(width: 20),
                                  Icon(
                                    Icons.comment_outlined,
                                    size: 18,
                                    color: Colors.blueGrey,
                                  ),
                                  const SizedBox(width: 4),
                                  Text("${post['comments']}"),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
    );
  }
}
