import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'GRC App',
      home: HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  final List<Map<String, dynamic>> navItems = [
    {
      "title": "CCS",
      "image":
      "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS2X31ziiW4cV79jGgeNFdhoofitkZv7QLMvw&s",
      "colors": [Colors.blueAccent, Colors.lightBlueAccent],
    },
    {
      "title": "COA",
      "image":
      "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTNBhxnLT27HweK3w4arV5tcf_fzczioyOkUQ&s",
      "colors": [Colors.green, Colors.lightGreenAccent],
    },
    {
      "title": "EDUC",
      "image":
      "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSHeq3Yh_djl83UzGilMTuGsHfyprPR2jM6Aw&s",
      "colors": [Colors.pinkAccent, Colors.pink.shade100],
    },
    {
      "title": "CBAE",
      "image":
      "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQtJw_A6dXJQYUk2ToY57XgEs7RvqS6GocRAw&s",
      "colors": [Colors.orange, Colors.deepOrangeAccent],
    },
    {
      "title": "OSA",
      "image":
      "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ8Eu3tDjXT_lggWSMTZ4z6RMxgCMRQFXh0HA&s",
      "colors": [Colors.purple, Colors.deepPurpleAccent],
    },
    {
      "title": "Library",
      "image":
      "https://static.vecteezy.com/system/resources/thumbnails/020/402/234/small_2x/library-book-reading-abstract-icon-or-emblem-vector.jpg",
      "colors": [Colors.teal, Colors.cyan],
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: Text("Global Reciprocal Colleges"),
        centerTitle: true,
        backgroundColor: Colors.redAccent,
      ),
      body: Column(
        children: [
          SizedBox(height: 20),
          Center(
            child: Container(
              width: 700,
              height: 250,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 10)],
                image: DecorationImage(
                  image: NetworkImage(
                      "https://i.servimg.com/u/f38/19/06/23/83/fasdf10.jpg"),
                  fit: BoxFit.contain,
                ),
              ),
            ),
          ),
          SizedBox(height: 20),
          Expanded(
            child: GridView.builder(
              padding: EdgeInsets.all(20),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 20,
                mainAxisSpacing: 20,
                childAspectRatio: 1,
              ),
              itemCount: navItems.length,
              itemBuilder: (context, index) {
                var item = navItems[index];
                return _buildNavCard(
                  context,
                  item["title"],
                  item["image"],
                  item["colors"],
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNavCard(
      BuildContext context, String title, String imageUrl, List<Color> colors) {
    return GestureDetector(
      onTap: () {
        if (title == "Library") {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => LibraryPage(colors)),
          );
        } else {
          Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) => GenericPage(title, imageUrl, colors)),
          );
        }
      },
      child: Card(
        elevation: 5,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            gradient: LinearGradient(
              colors: colors,
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.network(imageUrl, height: 60, fit: BoxFit.contain),
              SizedBox(height: 10),
              Text(
                title,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class GenericPage extends StatelessWidget {
  final String title;
  final String imageUrl;
  final List<Color> colors;

  GenericPage(this.title, this.imageUrl, this.colors);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: colors,
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.network(imageUrl, height: 120),
              SizedBox(height: 20),
              Text(
                "Welcome to $title!",
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  shadows: [Shadow(color: Colors.black45, blurRadius: 5)],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}


class LibraryPage extends StatelessWidget {
  final List<Color> colors;
  LibraryPage(this.colors);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Library"),
        backgroundColor: Colors.teal,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: colors,
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SingleChildScrollView(
          padding: EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Image.network(
                  "https://static.vecteezy.com/system/resources/thumbnails/020/402/234/small_2x/library-book-reading-abstract-icon-or-emblem-vector.jpg",
                  height: 120,
                  fit: BoxFit.contain,
                ),
              ),
              SizedBox(height: 20),
              Center(
                child: Text(
                  "Welcome to Library!",
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    shadows: [Shadow(color: Colors.black45, blurRadius: 5)],
                  ),
                ),
              ),
              SizedBox(height: 30),
              _buildSectionHeader("OVERVIEW"),
              _buildSectionText(
                  "MISSION\n\nThe GRC library is committed to provide academic library resources and services through bibliographic support. The GRC Library create supportive and productive teaching-learning environments that foster lifelong learning."),
              SizedBox(height: 20),
              _buildSectionHeader("VISION"),
              _buildSectionText(
                  "The College Library exists to provide access to information and to preserve knowledge and culture. Since learning can be obtained from traditional sources and modern technology, it is our aim that the college library shall be able to perform its role effectively to cope with the demands of the new community of users as well as meet the challenges posed by digital technology and other available computer and information systems."),
              SizedBox(height: 20),
              _buildSectionHeader("OBJECTIVES"),
              _buildSectionText(
                  "The College Library recognizes its role as a vital source of information and research in the academe. The organization of all materials and resources, the facilities provided and selection, training, and management of the staff, are all geared toward the fulfillment of the library in the college.\n\nThe general objective of the College Library System is to gather and organize as adequate collection of library materials—print and non-print, book and non-book, in support of the college’s educational programs."),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String header) {
    return Padding(
      padding: EdgeInsets.only(bottom: 8.0),
      child: Text(
        header,
        style: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: Colors.black,
          shadows: [Shadow(color: Colors.black54, blurRadius: 4)],
        ),
      ),
    );
  }

  Widget _buildSectionText(String text) {
    return Text(
      text,
      style: TextStyle(
        fontSize: 16,
        height: 1.5,
        color: Colors.white,
        shadows: [Shadow(color: Colors.black54, blurRadius: 2)],
      ),
      textAlign: TextAlign.justify,
    );
  }
}
