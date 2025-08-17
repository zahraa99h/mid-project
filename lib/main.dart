import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FC Barcelona Profile',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        primarySwatch: Colors.blue,
      ),
      home: const FCBarcelona(),
      
    );
  }
}

class FCBarcelona extends StatelessWidget {
  const FCBarcelona({super.key});

  @override
  Widget build(BuildContext context) {

    final List<String> imagePost = [
      'assets/16.png',
      'assets/15.png',
      'assets/17.png',
      'assets/14.png',
      'assets/4.png',
      'assets/12.png',
      'assets/10.png',
      'assets/11.png',
      'assets/13.png',
      'assets/1.png',
      'assets/2.png',
      'assets/20.png',
    ];
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {}),
          title: Row(
            children: const [
              Text('fcbarcelona',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,)),
              SizedBox(width: 8),
              Icon(
                Icons.verified,
                color: Colors.blue,
                size: 16,
              ),
            ],
          ),
          actions: [
            IconButton(
              icon: Icon(Icons.notifications_none, color: Colors.white),
              onPressed: () {}
            ),
            IconButton(
              icon: Icon(Icons.more_vert, color: Colors.white),
              onPressed: () {}
            ),
          ],  
        ),
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 16),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: [
                    Container(
                      width: 100,
                      height: 100,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: const Color.fromARGB(255, 48, 46, 46), width: 4),
                        image: const DecorationImage(
                          image: AssetImage('assets/9.png'),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('FC Barcelona',
                          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              _buildStatColumn('25K', 'posts'),
                              _buildStatColumn('143M', 'followers'),
                              _buildStatColumn('103', 'following'),
                            ]
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 4),
                    Text('🐍 WE BELIEVE IN MAMBA MENTALITY 💙❤️' ,
                    style: TextStyle(fontSize: 15,
                    fontWeight: FontWeight.bold),),
                    SizedBox(height: 4),
                    Text('barca.link/n3X150WvYew',
                    style: TextStyle(color: Colors.blue)),
                  ],
                ),
              ),
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Icon(FontAwesomeIcons.threads, color: Colors.white,),
                    Text(' fcbarcelona   '  , 
                    style: TextStyle(fontWeight: FontWeight.bold),),
                    Icon(FontAwesomeIcons.comment),
                    Text('  FC Barcelona 🔵🔴', style: TextStyle(fontWeight: FontWeight.bold),),
                  ],
                ),
              ),

              const SizedBox(height: 16),
              
              Padding(
                
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: [
                    const Stack(
                    children: [
                      SizedBox(width: 86),
                      CircleAvatar(
                        radius: 20,
                        
                        backgroundImage: AssetImage(
                            'assets/18.png'),
                      ),
                      Positioned(
                        left: 18,
                        child: CircleAvatar(
                          radius: 20,
                          backgroundImage: AssetImage(
                              'assets/19.jpg'),
                        ),
                      ),
                      Positioned(
                        left: 40,
                        child: CircleAvatar(
                        radius: 20,
                        backgroundColor: Colors.white,
                        child: Icon(Icons.person, color: Color.fromARGB(255, 91, 91, 91),),
                      ),)
                    ],
                  ),
                    const SizedBox(width: 16),
                    RichText(
                      text: const TextSpan(
                        style: TextStyle(color: Colors.black),
                        children: [
                          TextSpan(text: 'Followed by ', style: TextStyle(color: Colors.white)),
                          TextSpan(text: 'zhani5670',
                          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),),
                          TextSpan(text: ', ', style: TextStyle(color: Colors.white)),
                          TextSpan(text: 'esraa.anam',
                          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),),
                          TextSpan(text: ' and 31 others', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final buttonWidth = (constraints.maxWidth - 32) / 3 - 8;
                    return Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        SizedBox(
                          width: buttonWidth,
                          child: ElevatedButton(
                            onPressed: () {},
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.grey[800], 
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10.0), 
                              ),
                            ),
                            child: const Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text('Following', style: TextStyle(color: Colors.white),),
                                SizedBox(width: 4,),
                                Icon(Icons.keyboard_arrow_down, size: 16, color: Colors.white,)
                              ],
                            ),
                          ),
                        ),

                        SizedBox(
                          width: buttonWidth,
                          child: ElevatedButton(
                            onPressed: () {},
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.grey[800],
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10.0),
                              ),
                            ),
                            child: const Text('Message', style: TextStyle(color: Colors.white)),
                          ),
                        ),

                        SizedBox(
                          width: buttonWidth,
                          child: ElevatedButton(
                            onPressed: () {},
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.grey[800],
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10.0),
                              ),
                            ),
                            child: const Text('Shop', style: TextStyle(color: Colors.white)),
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),

              const SizedBox(height: 16),
              SizedBox(
                height: 100,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    _buildHighlightStory('🇯🇵🇰🇷ASIAN ...','assets/7.png'),
                    _buildHighlightStory('🐍','assets/5.png'),
                    _buildHighlightStory('🔵🔴NEW KIT','assets/6.png'),
                  ],
                ),
              ),

              const TabBar(
              indicatorColor: Colors.white,
              indicatorSize: TabBarIndicatorSize.tab,
              labelColor: Colors.white,
              unselectedLabelColor: Colors.grey,
              tabs: [
                Tab(icon: Icon(Icons.grid_on)), 
                Tab(icon: Icon(Icons.video_library)), 
                Tab(icon: Icon(Icons.person_pin)), 
              ]),
    
              const SizedBox(height: 16),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  childAspectRatio: 1,
                  mainAxisSpacing: 2,
                  crossAxisSpacing: 2,
                ),
                itemCount: 12, 
                itemBuilder: (context, index) {
                  IconData? icon;
                  if ([2, 4, 6, 7].contains(index)) {
                    icon = Icons.collections; 
                  } 
                  else if ([0, 3, 5, 8].contains(index)) {
                    icon = Icons.video_library; 
                  }
                  return Stack(
                    fit: StackFit.expand, 
                    children: [
                      Image.asset(
                        imagePost[index],
                        fit: BoxFit.cover, 
                      ),
                      if (icon != null)
                      Positioned(
                        top: 8,
                        right: 8,
                        child: Icon(
                          icon,
                          color: Colors.white,
                          size: 24,
                        ),
                      ),
                    ],
                  );
                },
              ),
            ],
          ),
        ),

        bottomNavigationBar: BottomNavigationBar(
          items:  [
            BottomNavigationBarItem(icon: Icon(Icons.home, color: Colors.white,), label: ''),
            BottomNavigationBarItem(icon: Icon(Icons.search, color: Colors.white,), label: ''),
            BottomNavigationBarItem(icon: Icon(Icons.add_box_outlined, color: Colors.white,), label: ''),
            BottomNavigationBarItem(icon: Icon(Icons.video_library, color: Colors.white,), label: ''),
            BottomNavigationBarItem(icon: CircleAvatar(
              radius: 12, 
              backgroundColor: Colors.transparent, 
              child: ClipOval(
                child: Image.asset('assets/21.png', 
                width: 24,
                height: 24,
                fit: BoxFit.cover),
              ),
            ),
            label: ''),
          ],
        ),
      ),
    );
  }

  Widget _buildStatColumn(String value, String label) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          value,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        Text(
          label,
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }

  Widget _buildHighlightStory(String name, String image) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Column(
        children: [
          Container(
            width: 70,
            height: 70,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: const Color.fromARGB(255, 48, 46, 46), width: 3),
              image: DecorationImage(
              image: AssetImage(image), 
              fit: BoxFit.cover, 
            )),
          ),
          const SizedBox(height: 4),
          Text(
            name,
            style: const TextStyle(fontSize: 12, color: Colors.white),
          ),
        ],
      ),
    );
  }
}