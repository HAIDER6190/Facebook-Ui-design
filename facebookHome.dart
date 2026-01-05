import 'package:flutter/material.dart';

class FacebookHomeTab extends StatelessWidget {
  const FacebookHomeTab({super.key});

  // Story images
  static const List<String> storyImages = [
     "assets/klopp.jpg",
    "assets/ancelotti.jpg",
    "assets/mourinho.jpg",
    "assets/wenger.jpeg",
    "assets/zidane.jpg",
  ];
  static const List<String> profileImages = [
   "assets/klopp.jpg",
    "assets/ancelotti.jpg",
    "assets/mourinho.jpg",
    "assets/wenger.jpeg",
    "assets/zidane.jpg",
];


  // Story names
  static const List<String> storyNames = [
    "Bajaajle poi",
    "Baashi",
    "AbdiRizak",
    "Khaled",
    "Yarka Saliida",
  ];
  

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          //  What's on your mind
         Padding(
  padding: const EdgeInsets.all(12),
  child: Row(
    children: [
      const CircleAvatar(
        radius: 20,
        backgroundImage: AssetImage("assets/Shanks.jpeg"),
      ),
      const SizedBox(width: 10),
      Expanded(
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          decoration: BoxDecoration(
            color: Colors.grey.shade800,
            borderRadius: BorderRadius.circular(25),
          ),
          child: const Text(
            "What's on your mind?",
            style: TextStyle(color: Colors.grey),
          ),
        ),
      ),
      const SizedBox(width: 10),
      const Icon(Icons.image, color: Colors.green),
    ],
  ),
),


          // Stories  Reels Tabs
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 12),
            child: Row(
              children: [
                Text(
                  "Stories",
                  style: TextStyle(
                    color: Colors.blue,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(width: 135),
                
                Text(
                  "Reels",
                  style: TextStyle(color: Colors.grey),
                ),
                
              ],
            ),
          ),

          const SizedBox(height: 10),

         SizedBox(
  height: 180,
  child: ListView.builder(
    scrollDirection: Axis.horizontal,
    itemCount: storyImages.length + 1, 
    itemBuilder: (context, index) {

      //  FIRST STORY  Create Story
      if (index == 0) {
        return Container(
          width: 110,
          margin: const EdgeInsets.only(left: 12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            image: const DecorationImage(
              image: AssetImage("assets/Shanks.jpeg"), 
              fit: BoxFit.cover,
            ),
          ),
          child: Stack(
            children: [
              // dark overlay
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.transparent,
                      Colors.black.withOpacity(0.7),
                    ],
                  ),
                ),
              ),

              //  Add icon
              Positioned(
                bottom: 40,
                left: 35,
                child: Container(
                  padding: const EdgeInsets.all(6),
                  decoration: const BoxDecoration(
                    color: Colors.blue,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.add,
                    color: Colors.white,
                    size: 20,
                  ),
                ),
              ),

              // Create Story text
              const Positioned(
                bottom: 10,
                left: 0,
                right: 0,
                child: Text(
                  "Create story",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        );
      }

      // NORMAL STORIES
   final storyIndex = index - 1;

return Container(
  width: 110,
  margin: const EdgeInsets.only(left: 12),
  child: Stack(
    children: [

      // Story name and images
      Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          image: DecorationImage(
            image: AssetImage(storyImages[storyIndex]),
            fit: BoxFit.cover,
          ),
        ),
        child: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Colors.black.withOpacity(0.2),
                Colors.black.withOpacity(0.7),
              ],
            ),
          ),
          alignment: Alignment.bottomLeft,
          child: Text(
            storyNames[storyIndex],
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),

      // PROFILE AVATAR 
      Positioned(
        top: 8,
        left: 8,
        child: CircleAvatar(
          radius: 16,
          backgroundColor: Colors.blue, 
          child: CircleAvatar(
            radius: 14,
            backgroundImage: AssetImage(profileImages[storyIndex]),
          ),
        ),
      ),
    ],
  ),
);
    },
  ),
),
          //  Post header
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: const [
                CircleAvatar(radius: 20),
                SizedBox(width: 10),
                Expanded(
                  child: Text(
                    "Ahmed Mohamed · Follow\n2h",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
                Icon(Icons.more_horiz, color: Colors.grey),
              ],
            ),
          ),

          //  Post text
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 12),
            child: Text(
              "This is a basic Facebook home page UI clone",
              style: TextStyle(color: Colors.white),
            ),
          ),

          const SizedBox(height: 10),

          // Post image 
          Container(
            height: 220,
            margin: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              color: Colors.grey.shade700,
              borderRadius: BorderRadius.circular(8),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.asset(
                "assets/win.jpeg", 
                fit: BoxFit.cover,
              ),
            ),
          ),

          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
