import 'package:flutter/material.dart';
import 'group_details_page.dart';

class GroupsPage extends StatelessWidget {
  const GroupsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE8F0FE),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Container(
              width: double.infinity,
              height: 80,
              padding: const EdgeInsets.symmetric(horizontal: 0, vertical: 0),
  
              decoration: const BoxDecoration(
                color: Color(0xFF3A84E0),
                borderRadius: BorderRadius.vertical(bottom: Radius.circular(20)),
              ),
              
              child: // Wrap your widgets in a Row
                Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // 1. Left Widget (Visible)
                  IconButton(
                    icon: const Icon(Icons.menu, color: Colors.white, size: 28),
                    onPressed: () {},
                  ),

                  // 2. Center Widget
                  const Text(
                    'SplitPay',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 26,
                      color: Colors.white,
                      letterSpacing: 0.5,
                    ),
                  ),

                  // 3. Right Widget (Invisible Placeholder for balance)
                  IconButton(
                    icon: const Icon(Icons.menu, color: Colors.transparent, size: 28),
                    // Set onPressed to null to disable the button
                    onPressed: null, 
                  ),
                ],
              )
            ),
            
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Top Card
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Manage all your groups in one place.',
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w500,
                            color: Colors.black,
                          ),
                        ),
                        const SizedBox(height: 20),
                        Row(
                          children: [
                            ElevatedButton.icon(
                              onPressed: () {},
                              icon: const Icon(Icons.add, size: 18),
                              label: const Text(
                                'Create Group',
                                style: TextStyle(fontSize: 15),
                              ),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFF1970DA),
                                foregroundColor: Colors.white,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 20,
                                  vertical: 12,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                elevation: 0,
                              ),
                            ),
                            const SizedBox(width: 16),
                            TextButton(
                              onPressed: () {},
                              style: TextButton.styleFrom(
                                foregroundColor: const Color(0xFF3A84E0),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 20,
                                  vertical: 12,
                                ),
                              ),
                              child: const Text(
                                'Join via Code',
                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 28),
                  // Your Groups Title
                  const Text(
                    'Your Groups',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 16),
                  // Group Cards
                  GroupCard(
                    groupName: "Friday Dinner",
                    members: 5,
                    description: "Dinner at Olive",
                    statusText: "You owe ₹200",
                    statusColor: const Color(0xFFD32F2F),
                    avatar1Color: const Color(0xFF3A84E0),
                    avatar2Color: const Color(0xFF78909C),
                    avatar1Icon: Icons.person,
                    avatar2Icon: Icons.person,
                  ),
                  const SizedBox(height: 12),
                  GroupCard(
                    groupName: "Trip to Goa",
                    members: 4,
                    description: "Trip to Goa",
                    statusText: "You are owed ₹300",
                    statusColor: const Color(0xFF388E3C),
                    avatar1Color: const Color(0xFFE91E63),
                    avatar2Color: const Color(0xFF3A84E0),
                    avatar1Icon: Icons.person,
                    avatar2Icon: Icons.person,
                  ),
                  const SizedBox(height: 12),
                  GroupCard(
                    groupName: "Cab Share",
                    members: 3,
                    description: "Cab Share",
                    statusText: "Settled",
                    statusColor: const Color(0xFF757575),
                    avatar1Color: const Color(0xFF3A84E0),
                    avatar2Color: const Color(0xFF78909C),
                    avatar1Icon: Icons.directions_car,
                    avatar2Icon: Icons.directions_car,
                  ),
                  const SizedBox(height: 80),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class GroupCard extends StatelessWidget {
  final String groupName;
  final int members;
  final String description;
  final String statusText;
  final Color statusColor;
  final Color avatar1Color;
  final Color avatar2Color;
  final IconData avatar1Icon;
  final IconData avatar2Icon;

  const GroupCard({
    super.key,
    required this.groupName,
    required this.members,
    required this.description,
    required this.statusText,
    required this.statusColor,
    required this.avatar1Color,
    required this.avatar2Color,
    required this.avatar1Icon,
    required this.avatar2Icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => GroupDetailsPage(
                  groupName: groupName,
                  memberCount: members,
                  description: description,
                ),
              ),
            );
          },
          borderRadius: BorderRadius.circular(16),
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Row(
              children: [
                // Avatar Stack
                SizedBox(
                  width: 60,
                  height: 40,
                  child: Stack(
                    children: [
                      Positioned(
                        left: 0,
                        child: Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: avatar1Color,
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.white, width: 2),
                          ),
                          child: Icon(
                            avatar1Icon,
                            color: Colors.white,
                            size: 22,
                          ),
                        ),
                      ),
                      Positioned(
                        left: 20,
                        child: Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: avatar2Color,
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.white, width: 2),
                          ),
                          child: Icon(
                            avatar2Icon,
                            color: Colors.white,
                            size: 22,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 16),
                // Content
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        groupName,
                        style: const TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w600,
                          color: Colors.black,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '$members members',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey[600],
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ],
                  ),
                ),
                // Status Text
                Text(
                  statusText,
                  style: TextStyle(
                    fontSize: 14,
                    color: statusColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
