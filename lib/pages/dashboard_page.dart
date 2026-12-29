import 'package:material_ui/material_ui.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int _selectedIndex = 0;

  static const _sections = [
    'Home',
    'Visits',
    'AI Care',
    'Records',
    'Profile',
    'More',
  ];

  Widget _heading(String title, String subtitle) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: Color(0xff173A36),
              fontSize: 25,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            subtitle,
            style: const TextStyle(color: Color(0xff647875), fontSize: 14),
          ),
        ],
      ),
    );
  }

  Widget _card({required Widget child, EdgeInsets? padding}) {
    return Container(
      width: double.infinity,
      padding: padding ?? const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xffE6EEEC)),
      ),
      child: child,
    );
  }

  Widget _home() {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
      children: [
        Row(
          children: [
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Good morning, Dipendra',
                    style: TextStyle(
                      color: Color(0xff173A36),
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  SizedBox(height: 5),
                  Text(
                    'Here is your care overview for today.',
                    style: TextStyle(color: Color(0xff647875), fontSize: 13),
                  ),
                ],
              ),
            ),
            CircleAvatar(
              radius: 23,
              backgroundColor: const Color(0xffE2F3F0),
              child: IconButton(
                tooltip: 'Notifications',
                onPressed: () => setState(() => _selectedIndex = 5),
                icon: const Icon(
                  Icons.notifications_none_rounded,
                  color: Color(0xff008F83),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),
        _card(
          padding: const EdgeInsets.all(20),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(Icons.favorite_rounded, color: Color(0xff008F83)),
                  SizedBox(width: 8),
                  Text(
                    'TODAY AT A GLANCE',
                    style: TextStyle(
                      color: Color(0xff647875),
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.8,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 14),
              Text(
                'You’re right on track',
                style: TextStyle(
                  color: Color(0xff173A36),
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                ),
              ),
              SizedBox(height: 6),
              Text(
                'Your care plan is looking good. Keep up your daily routine.',
                style: TextStyle(color: Color(0xff647875), height: 1.5),
              ),
            ],
          ),
        ),
        const SizedBox(height: 22),
        const Text(
          'Your care',
          style: TextStyle(
            color: Color(0xff173A36),
            fontSize: 18,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: _metric(
                icon: Icons.medication_outlined,
                label: 'Medicines',
                value: '2 of 3',
                detail: 'Taken today',
                onTap: () => setState(() => _selectedIndex = 3),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _metric(
                icon: Icons.calendar_month_outlined,
                label: 'Next visit',
                value: '10:30 AM',
                detail: 'Today',
                onTap: () => setState(() => _selectedIndex = 1),
              ),
            ),
          ],
        ),
        const SizedBox(height: 22),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Upcoming visit',
              style: TextStyle(
                color: Color(0xff173A36),
                fontSize: 18,
                fontWeight: FontWeight.w700,
              ),
            ),
            TextButton(
              onPressed: () => setState(() => _selectedIndex = 1),
              child: const Text('See all'),
            ),
          ],
        ),
        const SizedBox(height: 8),
        _visitCard(
          provider: 'Dr. Maya Patel',
          specialty: 'General physician',
          time: 'Today, 10:30 AM',
          icon: Icons.medical_services_outlined,
        ),
        const SizedBox(height: 22),
        const Text(
          'Medication reminder',
          style: TextStyle(
            color: Color(0xff173A36),
            fontSize: 18,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 12),
        _card(
          child: Row(
            children: [
              const CircleAvatar(
                backgroundColor: Color(0xffFFF3DF),
                child: Icon(
                  Icons.medication_outlined,
                  color: Color(0xffB7791F),
                ),
              ),
              const SizedBox(width: 12),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Vitamin D',
                      style: TextStyle(
                        color: Color(0xff173A36),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      '1 tablet · After lunch',
                      style: TextStyle(color: Color(0xff647875), fontSize: 12),
                    ),
                  ],
                ),
              ),
              const Text(
                '1:00 PM',
                style: TextStyle(
                  color: Color(0xff647875),
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 18),
        const Center(
          child: Text(
            'Demo information for display purposes',
            style: TextStyle(color: Color(0xff8A9B98), fontSize: 11),
          ),
        ),
      ],
    );
  }

  Widget _metric({
    required IconData icon,
    required String label,
    required String value,
    required String detail,
    required VoidCallback onTap,
  }) {
    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: onTap,
      child: _card(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: const Color(0xff008F83), size: 22),
            const SizedBox(height: 12),
            Text(
              label,
              style: const TextStyle(color: Color(0xff647875), fontSize: 12),
            ),
            const SizedBox(height: 4),
            Text(
              value,
              style: const TextStyle(
                color: Color(0xff173A36),
                fontSize: 17,
                fontWeight: FontWeight.w700,
              ),
            ),
            Text(
              detail,
              style: const TextStyle(color: Color(0xff8A9B98), fontSize: 11),
            ),
          ],
        ),
      ),
    );
  }

  Widget _visitCard({
    required String provider,
    required String specialty,
    required String time,
    required IconData icon,
  }) {
    return _card(
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: const Color(0xffE2F3F0),
            child: Icon(icon, color: const Color(0xff008F83)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  provider,
                  style: const TextStyle(
                    color: Color(0xff173A36),
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  specialty,
                  style: const TextStyle(
                    color: Color(0xff647875),
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          Text(
            time,
            style: const TextStyle(
              color: Color(0xff008F83),
              fontSize: 11,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _visits() {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        _heading('Your visits', 'Appointments and care at home'),
        _visitCard(
          provider: 'Dr. Maya Patel',
          specialty: 'General physician · Video visit',
          time: 'Today, 10:30 AM',
          icon: Icons.videocam_outlined,
        ),
        const SizedBox(height: 12),
        _visitCard(
          provider: 'Nina Brooks, RN',
          specialty: 'Home nurse · Wellness check',
          time: 'Fri, 2:00 PM',
          icon: Icons.home_outlined,
        ),
        const SizedBox(height: 22),
        const Text(
          'Recent visits',
          style: TextStyle(
            color: Color(0xff173A36),
            fontSize: 18,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 12),
        _card(
          child: const ListTile(
            contentPadding: EdgeInsets.zero,
            leading: CircleAvatar(
              backgroundColor: Color(0xffEEF3F2),
              child: Icon(Icons.check_rounded, color: Color(0xff008F83)),
            ),
            title: Text('Dr. Alex Morgan'),
            subtitle: Text('Routine checkup · Dec 12'),
            trailing: Icon(Icons.chevron_right_rounded),
          ),
        ),
      ],
    );
  }

  Widget _aiCare() {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        _heading('AI Care', 'Helpful guidance for your wellbeing'),
        _card(
          padding: const EdgeInsets.all(22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const CircleAvatar(
                radius: 26,
                backgroundColor: Color(0xffE2F3F0),
                child: Icon(Icons.auto_awesome, color: Color(0xff008F83)),
              ),
              const SizedBox(height: 16),
              const Text(
                'How are you feeling today?',
                style: TextStyle(
                  color: Color(0xff173A36),
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Share what is on your mind and get general, supportive guidance.',
                style: TextStyle(color: Color(0xff647875), height: 1.5),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Symptom check is a demo feature.'),
                    ),
                  ),
                  icon: const Icon(Icons.chat_bubble_outline_rounded),
                  label: const Text('Start a symptom check'),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 18),
        _card(
          child: const ListTile(
            contentPadding: EdgeInsets.zero,
            leading: Icon(
              Icons.lightbulb_outline_rounded,
              color: Color(0xffB7791F),
            ),
            title: Text('A gentle reminder'),
            subtitle: Text(
              'A short walk and a glass of water can be a nice way to reset.',
            ),
          ),
        ),
        const SizedBox(height: 18),
        const Text(
          'AI guidance is for general information and is not a substitute for professional medical advice.',
          style: TextStyle(color: Color(0xff8A9B98), fontSize: 12, height: 1.5),
        ),
      ],
    );
  }

  Widget _recordTile({
    required IconData icon,
    required String title,
    required String detail,
    required String status,
  }) {
    return _card(
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: const Color(0xffE2F3F0),
            child: Icon(icon, color: const Color(0xff008F83)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Color(0xff173A36),
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  detail,
                  style: const TextStyle(
                    color: Color(0xff647875),
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          Text(
            status,
            style: const TextStyle(
              color: Color(0xff008F83),
              fontSize: 11,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _records() {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        _heading('Health records', 'Your important care details in one place'),
        _recordTile(
          icon: Icons.monitor_heart_outlined,
          title: 'Blood pressure',
          detail: '118 / 76 mmHg · Dec 18',
          status: 'In range',
        ),
        const SizedBox(height: 12),
        _recordTile(
          icon: Icons.science_outlined,
          title: 'Annual blood work',
          detail: 'Lab report · Dec 10',
          status: 'View',
        ),
        const SizedBox(height: 12),
        _recordTile(
          icon: Icons.vaccines_outlined,
          title: 'Vaccination record',
          detail: 'Flu vaccine · Oct 02',
          status: 'Up to date',
        ),
        const SizedBox(height: 18),
        const Center(
          child: Text(
            'Sample health records for demonstration',
            style: TextStyle(color: Color(0xff8A9B98), fontSize: 11),
          ),
        ),
      ],
    );
  }

  Widget _profile() {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        _heading('Your profile', 'Personal details and care preferences'),
        _card(
          child: Column(
            children: [
              const CircleAvatar(
                radius: 36,
                backgroundColor: Color(0xffE2F3F0),
                child: Icon(
                  Icons.person_outline_rounded,
                  color: Color(0xff008F83),
                  size: 38,
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'Dipendra Sah',
                style: TextStyle(
                  color: Color(0xff173A36),
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 4),
              const Text(
                'Senior member · Demo profile',
                style: TextStyle(color: Color(0xff647875), fontSize: 13),
              ),
              const Divider(height: 28),
              const _ProfileDetail(
                icon: Icons.cake_outlined,
                label: 'Age',
                value: '74 years',
              ),
              const SizedBox(height: 14),
              const _ProfileDetail(
                icon: Icons.email_outlined,
                label: 'Email',
                value: 'dipendra@example.com',
              ),
              const SizedBox(height: 14),
              const _ProfileDetail(
                icon: Icons.shield_outlined,
                label: 'Family guardian',
                value: 'Nripesh Sah',
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _more() {
    final options = [
      (Icons.notifications_none_rounded, 'Notifications'),
      (Icons.emergency_outlined, 'Emergency contacts'),
      (Icons.help_outline_rounded, 'Help and support'),
      (Icons.settings_outlined, 'Settings'),
    ];

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        _heading('More', 'Support and app preferences'),
        for (final (icon, label) in options) ...[
          _card(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
            child: Material(
              color: Colors.transparent,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              clipBehavior: Clip.antiAlias,
              child: ListTile(
                contentPadding: EdgeInsets.zero,
                leading: Icon(icon, color: const Color(0xff008F83)),
                title: Text(label),
                trailing: const Icon(Icons.chevron_right_rounded),
                onTap: () => ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('$label is a demo section.')),
                ),
              ),
            ),
          ),
          const SizedBox(height: 10),
        ],
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final pages = [_home, _visits, _aiCare, _records, _profile, _more];
    final icons = [
      Icons.home_outlined,
      Icons.calendar_today_outlined,
      Icons.auto_awesome_outlined,
      Icons.description_outlined,
      Icons.person_outline_rounded,
      Icons.menu_rounded,
    ];
    final selectedIcons = [
      Icons.home_rounded,
      Icons.calendar_today_rounded,
      Icons.auto_awesome,
      Icons.description_rounded,
      Icons.person_rounded,
      Icons.menu_rounded,
    ];

    return Scaffold(
      body: SafeArea(child: pages[_selectedIndex]()),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) => setState(() => _selectedIndex = index),
        items: List.generate(
          _sections.length,
          (index) => BottomNavigationBarItem(
            icon: Icon(icons[index]),
            activeIcon: Icon(selectedIcons[index]),
            label: _sections[index],
          ),
        ),
      ),
    );
  }
}

class _ProfileDetail extends StatelessWidget {
  const _ProfileDetail({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: const Color(0xff008F83), size: 20),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            label,
            style: const TextStyle(color: Color(0xff647875), fontSize: 13),
          ),
        ),
        Text(
          value,
          style: const TextStyle(
            color: Color(0xff173A36),
            fontSize: 13,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
