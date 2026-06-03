import 'package:flutter/material.dart';

void main() {
  runApp(EasyFarmingApp());
}

class EasyFarmingApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Easy Farming',
      theme: ThemeData(primaryColor: Color(0xFF2D6A4F), fontFamily: 'Roboto'),
      home: DashboardScreen(),
    );
  }
}

// ============================================
// DASHBOARD WITH SIDEBAR
// ============================================
class DashboardScreen extends StatefulWidget {
  @override
  _DashboardScreenState createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _selectedIndex = 0;

  // Pages for each nav item
  final List<Widget> _pages = [
    DashboardContent(),
    PostsContent(),
    WarningsContent(),
    ForumContent(),
    UsersContent(),
    BranchesContent(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          // ========== SIDEBAR ==========
          Container(
            width: 250,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color(0xFF1B4332), Color(0xFF2D6A4F)],
              ),
            ),
            child: Column(
              children: [
                // Logo
                Padding(
                  padding: EdgeInsets.all(20),
                  child: Column(
                    children: [
                      Text('🌾', style: TextStyle(fontSize: 40)),
                      SizedBox(height: 5),
                      Text(
                        'Easy Farming',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
                Divider(color: Colors.white24),

                // Nav Items
                _buildNavItem('📊 Dashboard', 0),
                _buildNavItem('📄 Posts', 1),
                _buildNavItem('⚠️ Warnings', 2),
                _buildNavItem('💬 Forum', 3),
                _buildNavItem('👥 Manage Users', 4),
                _buildNavItem('🏢 Branches', 5),

                Spacer(),

                // Logout
                Padding(
                  padding: EdgeInsets.all(15),
                  child: SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.redAccent,
                      ),
                      onPressed: () {},
                      child: Text('🚪 Logout'),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // ========== MAIN CONTENT ==========
          Expanded(child: _pages[_selectedIndex]),
        ],
      ),
    );
  }

  Widget _buildNavItem(String title, int index) {
    bool isSelected = _selectedIndex == index;
    return GestureDetector(
      onTap: () => setState(() => _selectedIndex = index),
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 10, vertical: 3),
        padding: EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isSelected ? Colors.white24 : Colors.transparent,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Text(title, style: TextStyle(color: Colors.white, fontSize: 14)),
      ),
    );
  }
}

// ============================================
// DASHBOARD CONTENT
// ============================================
class DashboardContent extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(30),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Welcome back, Admin! 👋',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1B4332),
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                decoration: BoxDecoration(
                  color: Color(0xFF2D6A4F),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  'SUPER ADMIN',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 30),

          // Stats Cards
          Row(
            children: [
              _buildStatCard('📄', '12', 'Total Posts', Color(0xFF16A34A)),
              _buildStatCard('⚠️', '3', 'Active Warnings', Color(0xFFF97316)),
              _buildStatCard('💬', '28', 'Discussions', Color(0xFF3B82F6)),
              _buildStatCard('👥', '156', 'Farmers', Color(0xFF8B5CF6)),
            ],
          ),
          SizedBox(height: 30),

          // Quick Actions
          Text(
            'Quick Actions',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1B4332),
            ),
          ),
          SizedBox(height: 15),
          Row(
            children: [
              _buildActionCard('📄', 'View Posts'),
              SizedBox(width: 15),
              _buildActionCard('💬', 'Discussion Forum'),
              SizedBox(width: 15),
              _buildActionCard('⚠️', 'View Warnings'),
              SizedBox(width: 15),
              _buildActionCard('📝', 'Report Problem'),
              SizedBox(width: 15),
              _buildActionCard('💡', 'Share Innovation'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard(String icon, String number, String label, Color color) {
    return Expanded(
      child: Container(
        margin: EdgeInsets.only(right: 15),
        padding: EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border(top: BorderSide(color: color, width: 4)),
          boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 5)],
        ),
        child: Column(
          children: [
            Text(icon, style: TextStyle(fontSize: 30)),
            Text(
              number,
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1B4332),
              ),
            ),
            Text(label, style: TextStyle(color: Colors.grey, fontSize: 13)),
          ],
        ),
      ),
    );
  }

  Widget _buildActionCard(String icon, String label) {
    return Expanded(
      child: Container(
        padding: EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Color(0xFF40916C)),
          boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 5)],
        ),
        child: Column(
          children: [
            Text(icon, style: TextStyle(fontSize: 25)),
            SizedBox(height: 5),
            Text(
              label,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 13),
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================
// PLACEHOLDER PAGES
// ============================================
class PostsContent extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(child: Text('📄 Posts Page', style: TextStyle(fontSize: 24)));
  }
}

class WarningsContent extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text('⚠️ Warnings Page', style: TextStyle(fontSize: 24)),
    );
  }
}

class ForumContent extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(child: Text('💬 Forum Page', style: TextStyle(fontSize: 24)));
  }
}

class UsersContent extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text('👥 User Management', style: TextStyle(fontSize: 24)),
    );
  }
}

class BranchesContent extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text('🏢 Branch Management', style: TextStyle(fontSize: 24)),
    );
  }
}
