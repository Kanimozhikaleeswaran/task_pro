import 'dart:math' as math;
import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FlutLab UI Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.light,
        scaffoldBackgroundColor: const Color(0xFFF3F6FB),
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});
  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final frameWidth = math.min(380.0, screenWidth * 0.46);
    final frameHeight = frameWidth * 1.9; // approx phone ratio

    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Wrap(
            spacing: 20,
            runSpacing: 20,
            alignment: WrapAlignment.center,
            children: [
              DeviceFrame(
                  width: frameWidth,
                  height: frameHeight,
                  child: const LeftScreen()),
              DeviceFrame(
                  width: frameWidth,
                  height: frameHeight,
                  child: const RightScreen()),
            ],
          ),
        ),
      ),
    );
  }
}

class DeviceFrame extends StatelessWidget {
  final double width;
  final double height;
  final Widget child;
  const DeviceFrame(
      {required this.width,
      required this.height,
      required this.child,
      super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(34),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 18,
              offset: const Offset(0, 8)),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(34),
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: child,
        ),
      ),
    );
  }
}

/* ---------------- LEFT SCREEN (dashboard) ---------------- */

class LeftScreen extends StatelessWidget {
  const LeftScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // top row: menu + avatar
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Icon(Icons.menu, size: 26, color: Colors.black54),
            CircleAvatar(
              radius: 18,
              backgroundColor: Colors.deepPurple,
              child: const Text('R', style: TextStyle(color: Colors.white)),
            ),
          ],
        ),
        const SizedBox(height: 18),

        // greeting & tasks
        const Text('Good Morning, Rifat!',
            style: TextStyle(fontSize: 14, color: Colors.black54)),
        const SizedBox(height: 6),
        RichText(
          text: const TextSpan(
            style: TextStyle(fontSize: 20, color: Colors.black),
            children: [
              TextSpan(text: 'You have '),
              TextSpan(
                  text: '49 tasks',
                  style: TextStyle(
                      fontWeight: FontWeight.bold, color: Color(0xFF2F3AE5))),
              TextSpan(text: ' this month 👍'),
            ],
          ),
        ),
        const SizedBox(height: 14),

        // search
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            color: const Color(0xFFF6F7FB),
            borderRadius: BorderRadius.circular(12),
          ),
          child: const TextField(
            decoration: InputDecoration(
              icon: Icon(Icons.search, color: Colors.black54),
              hintText: 'Search a task...',
              border: InputBorder.none,
            ),
          ),
        ),
        const SizedBox(height: 16),

        // icons row (To-Do, Progress, Done)
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: const [
            SmallIconChip(
                color: Color(0xFFFFF0F2), icon: Icons.list_alt, label: 'To-Do'),
            SmallIconChip(
                color: Color(0xFFF0F7FF),
                icon: Icons.bar_chart,
                label: 'Progress'),
            SmallIconChip(
                color: Color(0xFFEDFFF7),
                icon: Icons.check_circle,
                label: 'Done'),
          ],
        ),
        // icons row (To-Do, Progress, Done)
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: const [
              SmallIconChip(
                  color: Color(0xFFFFF0F2),
                  icon: Icons.list_alt,
                  label: 'To-Do'),
              SizedBox(width: 12),
              SmallIconChip(
                  color: Color(0xFFF0F7FF),
                  icon: Icons.bar_chart,
                  label: 'Progress'),
              SizedBox(width: 12),
              SmallIconChip(
                  color: Color(0xFFEDFFF7),
                  icon: Icons.check_circle,
                  label: 'Done'),
            ],
          ),
        ),

        const SizedBox(height: 18),

        // Today's Tasks header
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: const [
            Text("Today's Tasks",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            Text('See All', style: TextStyle(color: Colors.blueAccent)),
          ],
        ),
        const SizedBox(height: 12),

        // horizontal list of task cards
        SizedBox(
          height: 160,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: const [
              SizedBox(width: 2),
              TaskCardDemo(
                title: 'Team Meeting',
                subtitle: 'Group discussion for the new product.',
                time: '10:00 AM',
                startColor: Color(0xFF4D8BFF),
                endColor: Color(0xFF6EA8FF),
                progress: 0.48,
              ),
              SizedBox(width: 12),
              TaskCardDemo(
                title: 'UI Design',
                subtitle: 'Make a homepage for the olakart app.',
                time: '11:00 AM',
                startColor: Color(0xFFFF6B7A),
                endColor: Color(0xFFFF8E9E),
                progress: 0.32,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class SmallIconChip extends StatelessWidget {
  final Color color;
  final IconData icon;
  final String label;
  const SmallIconChip(
      {required this.color,
      required this.icon,
      required this.label,
      super.key});
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 56,
          height: 56,
          decoration: BoxDecoration(
              color: color, borderRadius: BorderRadius.circular(14)),
          child: Icon(icon, size: 28, color: Colors.black54),
        ),
        const SizedBox(height: 6),
        Text(label,
            style: const TextStyle(fontSize: 12, color: Colors.black54)),
      ],
    );
  }
}

class TaskCardDemo extends StatelessWidget {
  final String title, subtitle, time;
  final Color startColor, endColor;
  final double progress;
  const TaskCardDemo({
    required this.title,
    required this.subtitle,
    required this.time,
    required this.startColor,
    required this.endColor,
    required this.progress,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 220,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: [startColor, endColor]),
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
              color: startColor.withOpacity(0.18),
              blurRadius: 12,
              offset: const Offset(0, 8))
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 16)),
          const SizedBox(height: 8),
          Text(subtitle,
              style: const TextStyle(color: Colors.white70, fontSize: 13),
              maxLines: 2,
              overflow: TextOverflow.ellipsis),
          const Spacer(),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(time, style: const TextStyle(color: Colors.white70)),
              SizedBox(
                width: 90,
                child: LinearProgressIndicator(
                  value: progress,
                  backgroundColor: Colors.white24,
                  valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                ),
              )
            ],
          )
        ],
      ),
    );
  }
}

/* ---------------- RIGHT SCREEN (timeline) ---------------- */

class RightScreen extends StatelessWidget {
  const RightScreen({super.key});

  final List<Map<String, dynamic>> tasks = const [
    {
      'title': 'Wireframing',
      'time': '12:00 PM',
      'desc': 'Make some ideation from sketch and wireframes',
      'color': 0xFFFFC6D6
    },
    {
      'title': 'UI Design',
      'time': '1:30 PM',
      'desc': 'Visual design from the wireframe',
      'color': 0xFFDDEBFF
    },
    {
      'title': 'Prototyping',
      'time': '3:00 PM',
      'desc': 'Make the interactive prototype',
      'color': 0xFFFFF0D1
    },
    {
      'title': 'Usability Testing',
      'time': '3:45 PM',
      'desc': 'Primary user testing',
      'color': 0xFFE5FFF0
    },
    {
      'title': 'Meeting',
      'time': '4:30 PM',
      'desc': 'Sum up discussion with stakeholders',
      'color': 0xFFFFEAF0
    },
  ];

  @override
  Widget build(BuildContext context) {
    // shallow copy so we can use it
    final List<Map<String, dynamic>> items = tasks;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // header row
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            IconButton(
                onPressed: () {}, icon: const Icon(Icons.arrow_back_ios_new)),
            ElevatedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.add),
              label: const Text('Add Task'),
              style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12))),
            ),
          ],
        ),
        const SizedBox(height: 8),

        // days row
        SizedBox(
          height: 40,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: List.generate(7, (index) {
              final dayLabels = [
                'Mon',
                'Tue',
                'Wed',
                'Thu',
                'Fri',
                'Sat',
                'Sun'
              ];
              final dateLabels = ['11', '12', '13', '14', '15', '16', '17'];
              final selected = index == 3;
              return Padding(
                padding: const EdgeInsets.only(right: 8),
                child: Chip(
                  label: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(dayLabels[index],
                          style: TextStyle(
                              fontSize: 12,
                              color: selected ? Colors.white : Colors.black54)),
                      Text(dateLabels[index],
                          style: TextStyle(
                              fontSize: 11,
                              color: selected ? Colors.white : Colors.black45)),
                    ],
                  ),
                  backgroundColor: selected
                      ? const Color(0xFF4556F6)
                      : const Color(0xFFF6F7FB),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                ),
              );
            }),
          ),
        ),
        const SizedBox(height: 12),

        // timeline area
        Expanded(
          child: SingleChildScrollView(
            child: Column(
              children: List.generate(items.length, (i) {
                final item = items[i];
                final bool isLast = i == items.length - 1;
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // timeline column
                      SizedBox(
                        width: 44,
                        child: Column(
                          children: [
                            // dot
                            Container(
                              width: 14,
                              height: 14,
                              decoration: BoxDecoration(
                                color: const Color(0xFFEBEDF7),
                                borderRadius: BorderRadius.circular(8),
                                border:
                                    Border.all(color: Colors.white, width: 2),
                              ),
                            ),
                            // line (not for last)
                            if (!isLast)
                              Container(
                                width: 2,
                                height: 78,
                                margin: const EdgeInsets.only(top: 6),
                                color: Colors.grey.withOpacity(0.25),
                              ),
                          ],
                        ),
                      ),

                      // card
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Color(item['color']).withOpacity(0.95),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(item['title'],
                                        style: const TextStyle(
                                            fontWeight: FontWeight.bold)),
                                    const SizedBox(height: 6),
                                    Text(item['desc'],
                                        style: const TextStyle(
                                            fontSize: 12,
                                            color: Colors.black54),
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 8),
                              Text(item['time'],
                                  style: const TextStyle(
                                      fontSize: 12, color: Colors.black54)),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              }),
            ),
          ),
        ),
      ],
    );
  }
}
