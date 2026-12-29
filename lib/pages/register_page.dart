

import 'package:elderecare_app/pages/dashboard_page.dart';
import 'package:elderecare_app/pages/sign_in_page.dart';
import 'package:material_ui/material_ui.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _formKey = GlobalKey<FormState>();

  // 'senior' or 'guardian'
  String selectedRole = 'senior';

  // controllers with demo values
  final TextEditingController nameController =
      TextEditingController(text: 'Dipen Sah');
  final TextEditingController ageController =
      TextEditingController(text: '74');
  final TextEditingController contactController =
      TextEditingController(text: 'Dipensah88@example.com');
  final TextEditingController passwordController =
      TextEditingController(text: 'supersecretpwd');

  final _smallGap = SizedBox(height: 6);
  final _gap = SizedBox(height: 14);

  @override
  void dispose() {
    nameController.dispose();
    ageController.dispose();
    contactController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  // role selection card
  Widget roleCard({
    required String roleKey,
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    final bool isSelected = selectedRole == roleKey;

    return Expanded(
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: () {
          if (roleKey == 'guardian') {
            Navigator.pushReplacementNamed(context, '/guardian-register');
          } else {
            setState(() {
              selectedRole = roleKey;
            });
          }
        },
        child: Container(
          padding: EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: isSelected ? Colors.teal : Colors.blueGrey.shade100,
              width: isSelected ? 2 : 1,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(
                icon,
                color: isSelected ? Colors.teal : Colors.blueGrey,
                size: 22,
              ),
              SizedBox(height: 8),
              Text(
                title,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Color(0xff102A27),
                ),
              ),
              SizedBox(height: 4),
              Text(
                subtitle,
                style: TextStyle(
                  fontSize: 13,
                  color: Colors.blueGrey,
                  height: 1.3,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // field label
  Widget fieldLabel(String label) {
    return Padding(
      padding: EdgeInsets.only(bottom: 6),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: Color(0xff102A27),
        ),
      ),
    );
  }

  Widget accountTab({
    required String label,
    required bool selected,
    VoidCallback? onTap,
  }) {
    return Expanded(
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: Container(
          padding: EdgeInsets.symmetric(vertical: 14, horizontal: 8),
          decoration: BoxDecoration(
            color: selected ? Colors.white : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
            boxShadow: selected
                ? [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.08),
                      blurRadius: 6,
                      offset: Offset(0, 2),
                    ),
                  ]
                : null,
          ),
          alignment: Alignment.center,
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: selected ? Color(0xff102A27) : Colors.blueGrey,
              fontWeight: selected ? FontWeight.bold : FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }

  // submit registration and open dashboard
  void completeRegistration() {
    if (!_formKey.currentState!.validate()) return;

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => const DashboardPage(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffF7FAFA),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // back to welcome / onboarding
              TextButton.icon(
                onPressed: () {
                  Navigator.pushReplacementNamed(context, '/onboarding');
                },
                icon: Icon(Icons.arrow_back, size: 18, color: Colors.blueGrey),
                label: Text(
                  'Back to Welcome Page',
                  style: TextStyle(color: Colors.blueGrey, fontSize: 14),
                ),
              ),

              SizedBox(height: 8),

              // brand header
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.teal,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      Icons.favorite,
                      color: Colors.white,
                      size: 28,
                    ),
                  ),
                  SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'ElderCare',
                        style: TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                          color: Color(0xff102A27),
                        ),
                      ),
                      Text(
                        'Secure Senior Health Portal',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: Colors.teal,
                        ),
                      ),
                    ],
                  ),
                ],
              ),

              SizedBox(height: 18),

              // title & subtitle
              Center(
                child: Column(
                  children: [
                    Text(
                      'Create your ElderCare profile',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Color(0xff102A27),
                      ),
                    ),
                    _smallGap,
                    Text(
                      'Join ElderCare for caring, simplified health coordination.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.blueGrey,
                      ),
                    ),
                  ],
                ),
              ),

              _gap,

              Container(
                padding: EdgeInsets.all(5),
                decoration: BoxDecoration(
                  color: Color(0xffE6EEF6),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Row(
                  children: [
                    accountTab(
                      label: 'Sign In',
                      selected: false,
                      onTap: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const SignInPage(),
                          ),
                        );
                      },
                    ),
                    accountTab(
                      label: 'Register New Account',
                      selected: true,
                    ),
                  ],
                ),
              ),

              _gap,

              // main form card
              Container(
                padding: EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(22),
                ),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'SELECT YOUR ROLE',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 0.8,
                          color: Color(0xff102A27),
                        ),
                      ),

                      SizedBox(height: 10),

                      Row(
                        children: [
                          roleCard(
                            roleKey: 'senior',
                            icon: Icons.person_outline,
                            title: 'Senior Adult',
                            subtitle: 'Simplified view & medication help',
                          ),
                          SizedBox(width: 12),
                          roleCard(
                            roleKey: 'guardian',
                            icon: Icons.shield_outlined,
                            title: 'Family Guardian',
                            subtitle: 'Caring oversight & appointment booking',
                          ),
                        ],
                      ),

                      _gap,

                      fieldLabel('Full Legal Name'),
                      TextFormField(
                        controller: nameController,
                        decoration: InputDecoration(
                          prefixIcon: Icon(Icons.person_outline),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Please enter full name';
                          }
                          return null;
                        },
                      ),

                      _gap,

                      fieldLabel('Age (Years)'),
                      TextFormField(
                        controller: ageController,
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                          prefixIcon: Icon(Icons.cake_outlined),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Please enter age';
                          }
                          return null;
                        },
                      ),

                      _gap,

                      fieldLabel('Email Address or Phone Number'),
                      TextFormField(
                        controller: contactController,
                        decoration: InputDecoration(
                          prefixIcon: Icon(Icons.email_outlined),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Please enter email or phone number';
                          }
                          return null;
                        },
                      ),

                      _gap,

                      fieldLabel('Security Password'),
                      TextFormField(
                        controller: passwordController,
                        obscureText: true,
                        decoration: InputDecoration(
                          prefixIcon: Icon(Icons.lock_outline),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter password';
                          }
                          return null;
                        },
                      ),

                      _gap,

                      // demo status bar
                      Container(
                        padding:
                            EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                        decoration: BoxDecoration(
                          color: Color(0xffF1F5F6),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Demo credentials loaded automatic',
                              style: TextStyle(
                                fontSize: 13,
                                color: Colors.blueGrey,
                              ),
                            ),
                            Text(
                              'Ready',
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                                color: Colors.teal,
                              ),
                            ),
                          ],
                        ),
                      ),

                      SizedBox(height: 16),

                      // submit button
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: completeRegistration,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.teal,
                            foregroundColor: Colors.white,
                            padding: EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                          ),
                          child: Text(
                            'Complete Registration & Open\nDashboard',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),

                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
