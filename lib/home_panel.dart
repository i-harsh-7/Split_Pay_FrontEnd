import 'package:flutter/material.dart';
import 'panels/profile.dart';

class HomePanel extends StatefulWidget {
  const HomePanel({super.key});

  @override
  _HomePanelState createState() => _HomePanelState();
}

class _HomePanelState extends State<HomePanel> {
  bool isDarkMode = false; // 🔹 Keeps track of theme mode

  // 🌤️ Light Theme
  final ThemeData _lightTheme = ThemeData(
    brightness: Brightness.light,
    primaryColor: const Color(0xFF1ABC9C),
    scaffoldBackgroundColor: const Color(0xFFF9FAFB),
    colorScheme: const ColorScheme.light(
      primary: Color(0xFF1ABC9C),
      secondary: Color(0xFF16A085),
      background: Color(0xFFF9FAFB),
      surface: Colors.white,
      onPrimary: Colors.white,
      onBackground: Color(0xFF1A1A1A),
      onSurface: Color(0xFF1A1A1A),
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.white,
      elevation: 0,
      foregroundColor: Color(0xFF1A1A1A),
      titleTextStyle: TextStyle(
        fontWeight: FontWeight.w600,
        fontSize: 20,
        color: Color(0xFF1A1A1A),
      ),
    ),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: Color(0xFF1ABC9C),
      foregroundColor: Colors.white,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: Color(0xFF1ABC9C),
        foregroundColor: Colors.white,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(12)),
        ),
      ),
    ),
  );

  // 🌑 Dark Theme
  final ThemeData _darkTheme = ThemeData(
    brightness: Brightness.dark,
    primaryColor: const Color(0xFF20C997),
    scaffoldBackgroundColor: const Color(0xFF121212),
    colorScheme: const ColorScheme.dark(
      primary: Color(0xFF20C997),
      secondary: Color(0xFF1ABC9C),
      background: Color(0xFF121212),
      surface: Color(0xFF1E1E1E),
      onPrimary: Colors.black,
      onBackground: Color(0xFFEDEDED),
      onSurface: Color(0xFFEDEDED),
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFF1E1E1E),
      elevation: 0,
      foregroundColor: Color(0xFFEDEDED),
      titleTextStyle: TextStyle(
        fontWeight: FontWeight.w600,
        fontSize: 20,
        color: Color(0xFFEDEDED),
      ),
    ),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: Color(0xFF20C997),
      foregroundColor: Colors.black,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: Color(0xFF20C997),
        foregroundColor: Colors.black,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(12)),
        ),
      ),
    ),
  );

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SplitPay',
      debugShowCheckedModeBanner: false,
      theme: isDarkMode ? _darkTheme : _lightTheme,
      home: MainScreen(
        isDarkMode: isDarkMode,
        onToggleDarkMode: (value) => setState(() => isDarkMode = value),
      ),
    );
  }
}

class MainScreen extends StatefulWidget {
  final Function(bool) onToggleDarkMode;
  final bool isDarkMode;

  const MainScreen({super.key, required this.onToggleDarkMode, required this.isDarkMode});

  @override
  _MainScreenState createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
  final PageController pageController = PageController(initialPage: 0);
  int selectedIndex = 0;

  final Duration pageAnimDuration = const Duration(milliseconds: 400);
  final Curve pageAnimCurve = Curves.easeInOut;

  void onTabTap(int idx) {
    pageController.animateToPage(idx, duration: pageAnimDuration, curve: pageAnimCurve);
    setState(() => selectedIndex = idx);
  }

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  Color itemColor(int idx) => selectedIndex == idx ? Colors.blue : Colors.grey.shade600;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: scaffoldKey,
      drawer: _buildSettingsDrawer(),
      body: SafeArea(
        child: PageView(
          controller: pageController,
          physics: const NeverScrollableScrollPhysics(),
          onPageChanged: (idx) => setState(() => selectedIndex = idx),
          children: [
            HomePage(openDrawer: () => scaffoldKey.currentState?.openDrawer()),
            const GroupsPage(),
            const AddBillPage(),
            const ActivityPage(),
            const ProfilePage(),
          ],
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
        width: selectedIndex == 2 ? 72 : 64,
        height: selectedIndex == 2 ? 72 : 64,
        child: FloatingActionButton(
          onPressed: () => onTabTap(2),
          backgroundColor: selectedIndex == 2 ? Colors.blueAccent : Colors.blue,
          elevation: 6,
          child: const Icon(Icons.add, size: 32),
        ),
      ),
      bottomNavigationBar: BottomAppBar(
        shape: const CircularNotchedRectangle(),
        notchMargin: 8,
        child: Container(
          height: 66,
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Row(
            children: [
              Expanded(child: _buildNavItem(icon: Icons.home, label: 'Home', index: 0)),
              Expanded(child: _buildNavItem(icon: Icons.group, label: 'Groups', index: 1)),
              Expanded(
                child: GestureDetector(
                  behavior: HitTestBehavior.translucent,
                  onTap: () => onTabTap(2),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const SizedBox(height: 10),
                      Text(
                        'Add',
                        style: TextStyle(
                          fontSize: 12,
                          color: itemColor(2),
                          fontWeight: selectedIndex == 2 ? FontWeight.w600 : FontWeight.normal,
                        ),
                      )
                    ],
                  ),
                ),
              ),
              Expanded(child: _buildNavItem(icon: Icons.show_chart, label: 'Activity', index: 3)),
              Expanded(child: _buildNavItem(icon: Icons.person, label: 'Profile', index: 4)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem({required IconData icon, required String label, required int index}) {
    final bool isSelected = selectedIndex == index;
    return InkWell(
      onTap: () => onTabTap(index),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 22, color: isSelected ? Colors.blue : Colors.grey.shade600),
          const SizedBox(height: 4),
          AnimatedDefaultTextStyle(
            duration: const Duration(milliseconds: 250),
            style: TextStyle(
              fontSize: 11.5,
              color: isSelected ? Colors.blue : Colors.grey.shade600,
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
            ),
            child: Text(label),
          ),
        ],
      ),
    );
  }

  Drawer _buildSettingsDrawer() {
    return Drawer(
      child: SafeArea(
        child: Column(
          children: [
            ListTile(
              leading: const Icon(Icons.settings),
              title: const Text('Settings'),
            ),
            const Divider(),
            SwitchListTile(
              value: widget.isDarkMode,
              onChanged: widget.onToggleDarkMode,
              title: const Text('Dark Mode'),
            ),
            ListTile(
              leading: const Icon(Icons.lock),
              title: const Text('Privacy'),
              onTap: () {},
            ),
            const Spacer(),
            ListTile(
              leading: const Icon(Icons.logout),
              title: const Text('Logout'),
              onTap: () {},
            ),
          ],
        ),
      ),
    );
  }
}

/* ========== PAGES ========== */

class HomePage extends StatelessWidget {
  final VoidCallback openDrawer;
  const HomePage({super.key, required this.openDrawer});

  @override
  Widget build(BuildContext context) {
    final double headerHeight = 150;

    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Column(
        children: [
          // Header and greeting card
          SizedBox(
            height: headerHeight,
            width: double.infinity,
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  height: headerHeight * 0.75,
                  decoration: const BoxDecoration(
                    color: Colors.blue,
                    borderRadius: BorderRadius.vertical(bottom: Radius.circular(20)),
                  ),
                ),
                Positioned.fill(
                  child: Align(
                    alignment: Alignment.topCenter,
                    child: Padding(
                      padding: const EdgeInsets.only(top: 18.0),
                      child: const Text(
                        'SplitPay',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 0.3,
                        ),
                      ),
                    ),
                  ),
                ),
                Positioned(
                  left: 10,
                  top: 12,
                  child: IconButton(
                    icon: const Icon(Icons.menu, color: Colors.white),
                    onPressed: openDrawer,
                  ),
                ),
                Positioned(
                  right: 10,
                  top: 12,
                  child: IconButton(
                    icon: const Icon(Icons.notifications_none, color: Colors.white),
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Notifications tapped')),
                      );
                    },
                  ),
                ),
                Positioned(
                  left: 16,
                  right: 16,
                  top: headerHeight * 0.45,
                  child: Card(
                    elevation: 6,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 18),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            "Hi Aryan, ready to split today's bill?",
                            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                          ),
                          const SizedBox(height: 12),
                          Row(
                            children: [
                              ElevatedButton.icon(
                                onPressed: () {
                                  Navigator.of(context).push(
                                    MaterialPageRoute(builder: (_) => const AddBillPage()),
                                  );
                                },
                                icon: const Icon(Icons.add),
                                label: const Text("Add Bill"),
                                style: ElevatedButton.styleFrom(
                                  elevation: 0,
                                  backgroundColor: Colors.blue,
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                                ),
                              ),
                              const SizedBox(width: 10),
                              OutlinedButton(
                                onPressed: () {},
                                style: OutlinedButton.styleFrom(
                                  side: const BorderSide(color: Colors.blue),
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                                ),
                                child: const Text("Create Group"),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 72),

          // ================= Balances Section =================
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 16),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
              boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0, 4))],
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [
                    Text("Your Balances", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    Text("See all", style: TextStyle(color: Colors.blue)),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 18),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF7F9FC),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Column(
                          children: const [
                            Text("You Owe", style: TextStyle(color: Colors.red)),
                            SizedBox(height: 8),
                            Text("₹200", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 18),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF7F9FC),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Column(
                          children: const [
                            Text("You are Owed", style: TextStyle(color: Colors.green)),
                            SizedBox(height: 8),
                            Text("₹200", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),

          // ================= Recent Activity Section =================
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 16),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
              boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0, 4))],
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [
                    Text("Recent Activity", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    Text("See all", style: TextStyle(color: Colors.blue)),
                  ],
                ),
                const SizedBox(height: 12),
                _activityRow(avatarColor: Colors.blueAccent, title: "Harsh uploaded a bill in Friday Dinner", time: "2h"),
                _activityRow(avatarColor: Colors.grey, title: "Deeksha settled ₹500 with you", time: "1d"),
                _activityRow(avatarColor: Colors.green, title: "Kanhaiya added you to Trip Goa", time: "3d"),
              ],
            ),
          ),
          const SizedBox(height: 30),
        ],
      ),
    );
  }

  Widget _activityRow({required Color avatarColor, required String title, required String time}) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: CircleAvatar(backgroundColor: avatarColor, child: const Icon(Icons.person, color: Colors.blue)),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w500)),
      trailing: Text(time, style: const TextStyle(color: Colors.grey, fontSize: 12)),
      dense: true,
    );
  }
}

class GroupsPage extends StatelessWidget {
  const GroupsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text('Groups Page', style: TextStyle(fontSize: 22)),
    );
  }
}

class AddBillPage extends StatelessWidget {
  const AddBillPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add Bill')),
      body: const Center(child: Text('Add Bill Screen', style: TextStyle(fontSize: 20))),
    );
  }
}

class ActivityPage extends StatelessWidget {
  const ActivityPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text('Activity Page', style: TextStyle(fontSize: 22)),
    );
  }
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const ProfileScreen();
  }
}