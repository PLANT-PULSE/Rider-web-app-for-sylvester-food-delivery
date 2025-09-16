import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'screens/order_details_page.dart';
import 'screens/notifications_page.dart';
import 'screens/profile_screen.dart';

void main() => runApp(const RiderApp());

class RiderApp extends StatelessWidget {
  const RiderApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'RiderApp',
      theme: ThemeData(
        primaryColor: const Color(0xFF3a86ff),
        colorScheme: const ColorScheme.light(
          primary: Color(0xFF3a86ff),
          secondary: Color(0xFFff9e00),
          surface: Colors.white,
          onPrimary: Colors.white,
          onSecondary: Colors.black,
        ),
        scaffoldBackgroundColor: const Color(0xFFf5f5f5),
        cardTheme: const CardThemeData(
          elevation: 4,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(12))),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF3a86ff),
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 15),
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide.none,
          ),
          filled: true,
          fillColor: Colors.white,
          contentPadding: const EdgeInsets.symmetric(vertical: 12, horizontal: 15),
        ),
        bottomNavigationBarTheme: const BottomNavigationBarThemeData(
          selectedItemColor: Color(0xFF3a86ff),
          unselectedItemColor: Colors.grey,
        ),
      ),
      home: const RiderHome(),
    );
  }
}

class RiderHome extends StatefulWidget {
  const RiderHome({super.key});

  @override
  State<RiderHome> createState() => _RiderHomeState();
}

class _RiderHomeState extends State<RiderHome> {
  bool isLoggedIn = false;
  int currentPage = 0; // 0 login, 1 signup
  int mainPage = 0; // 0 dashboard, 1 map, 2 earnings, 3 availability, 4 profile

  @override
  Widget build(BuildContext context) {
    if (!isLoggedIn) {
      return Scaffold(
        body: PageView(
          controller: PageController(initialPage: currentPage),
          onPageChanged: (index) => setState(() => currentPage = index),
          children: [
            LoginPage(onLogin: () => setState(() => isLoggedIn = true)),
            SignupPage(onSignup: () => setState(() => isLoggedIn = true)),
          ],
        ),
      );
    }
    return Scaffold(
      appBar: AppBar(
        title: const Text('RiderApp'),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const NotificationsPage()),
              );
            },
          ),
          IconButton(icon: const Icon(Icons.account_circle), onPressed: () {}),
        ],
      ),
      body: Container(
        constraints: const BoxConstraints(maxWidth: 480),
        margin: const EdgeInsets.symmetric(horizontal: 15),
        child: IndexedStack(
          index: mainPage,
          children: [
            DashboardPage(),
            MapPage(),
            EarningsPage(),
            AvailabilityPage(),
            ProfileScreen(),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: mainPage,
        onTap: (index) => setState(() => mainPage = index),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.speed), label: 'Dashboard'),
          BottomNavigationBarItem(icon: Icon(Icons.location_on), label: 'Navigation'),
          BottomNavigationBarItem(icon: Icon(Icons.attach_money), label: 'Earnings'),
          BottomNavigationBarItem(icon: Icon(Icons.toggle_on), label: 'Availability'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}

class LoginPage extends StatefulWidget {
  final VoidCallback onLogin;
  const LoginPage({super.key, required this.onLogin});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  int selectedVehicle = 0;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          children: [
            const SizedBox(height: 50),
            Image.asset('assets/images/logo.jpg', height: 100),
            const SizedBox(height: 20),
            const Text('Rider Delivery App', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const Text('Deliver food and earn money', style: TextStyle(color: Colors.grey)),
            const SizedBox(height: 40),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(25),
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      const Text('Rider Login', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 20),
                      TextFormField(
                        controller: _emailController,
                        decoration: const InputDecoration(labelText: 'Email or Phone'),
                        validator: (value) => value!.isEmpty ? 'Required' : null,
                      ),
                      const SizedBox(height: 15),
                      TextFormField(
                        controller: _passwordController,
                        decoration: const InputDecoration(labelText: 'Password'),
                        obscureText: true,
                        validator: (value) => value!.isEmpty ? 'Required' : null,
                      ),
                      const SizedBox(height: 20),
                      // Vehicle selector
                      Row(
                        children: [
                          Expanded(
                            child: GestureDetector(
                              onTap: () => setState(() => selectedVehicle = 0),
                              child: Container(
                                padding: const EdgeInsets.all(15),
                                decoration: BoxDecoration(
                                  border: Border.all(color: selectedVehicle == 0 ? Theme.of(context).primaryColor : Colors.grey.shade300),
                                  borderRadius: BorderRadius.circular(12),
                                  color: selectedVehicle == 0 ? Theme.of(context).primaryColor.withOpacity(0.1) : null,
                                ),
                                child: Column(
                                  children: [
                                    Icon(Icons.directions_bike, color: selectedVehicle == 0 ? Theme.of(context).primaryColor : Colors.grey),
                                    const Text('Bike'),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: GestureDetector(
                              onTap: () => setState(() => selectedVehicle = 1),
                              child: Container(
                                padding: const EdgeInsets.all(15),
                                decoration: BoxDecoration(
                                  border: Border.all(color: selectedVehicle == 1 ? Theme.of(context).primaryColor : Colors.grey.shade300),
                                  borderRadius: BorderRadius.circular(12),
                                  color: selectedVehicle == 1 ? Theme.of(context).primaryColor.withOpacity(0.1) : null,
                                ),
                                child: Column(
                                  children: [
                                    Icon(Icons.motorcycle, color: selectedVehicle == 1 ? Theme.of(context).primaryColor : Colors.grey),
                                    const Text('Motorbike'),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: GestureDetector(
                              onTap: () => setState(() => selectedVehicle = 2),
                              child: Container(
                                padding: const EdgeInsets.all(15),
                                decoration: BoxDecoration(
                                  border: Border.all(color: selectedVehicle == 2 ? Theme.of(context).primaryColor : Colors.grey.shade300),
                                  borderRadius: BorderRadius.circular(12),
                                  color: selectedVehicle == 2 ? Theme.of(context).primaryColor.withOpacity(0.1) : null,
                                ),
                                child: Column(
                                  children: [
                                    Icon(Icons.directions_car, color: selectedVehicle == 2 ? Theme.of(context).primaryColor : Colors.grey),
                                    const Text('Car'),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      ElevatedButton(
                        onPressed: () {
                          if (_formKey.currentState!.validate()) {
                            widget.onLogin();
                          }
                        },
                        child: const Text('Login'),
                      ),
                      const SizedBox(height: 10),
                      TextButton(onPressed: () {}, child: const Text('Forgot Password?')),
                      const SizedBox(height: 20),
                      ElevatedButton.icon(
                        onPressed: () {},
                        icon: SvgPicture.asset('assets/images/google.svg', height: 20),
                        label: const Text('Sign in with Google'),
                        style: ElevatedButton.styleFrom(backgroundColor: Colors.white, foregroundColor: Colors.black),
                      ),
                      const SizedBox(height: 10),
                      ElevatedButton.icon(
                        onPressed: () {},
                        icon: SvgPicture.asset('assets/images/facebook.svg', height: 20),
                        label: const Text('Sign in with Facebook'),
                        style: ElevatedButton.styleFrom(backgroundColor: Colors.white, foregroundColor: Colors.black),
                      ),
                      const SizedBox(height: 20),
                      Row(
                        children: [
                          const Text("Don't have an account?"),
                          TextButton(onPressed: () {}, child: const Text('Sign up')),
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
    );
  }
}

class SignupPage extends StatefulWidget {
  final VoidCallback onSignup;
  const SignupPage({super.key, required this.onSignup});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  int selectedVehicle = 0;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          children: [
            const SizedBox(height: 50),
            const Text('Create Rider Account', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const Text('Join our delivery team', style: TextStyle(color: Colors.grey)),
            const SizedBox(height: 40),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(25),
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      TextFormField(
                        controller: _nameController,
                        decoration: const InputDecoration(labelText: 'Full Name'),
                        validator: (value) => value!.isEmpty ? 'Required' : null,
                      ),
                      const SizedBox(height: 15),
                      TextFormField(
                        controller: _emailController,
                        decoration: const InputDecoration(labelText: 'Email Address'),
                        validator: (value) => value!.isEmpty ? 'Required' : null,
                      ),
                      const SizedBox(height: 15),
                      TextFormField(
                        controller: _phoneController,
                        decoration: const InputDecoration(labelText: 'Phone Number'),
                        validator: (value) => value!.isEmpty ? 'Required' : null,
                      ),
                      const SizedBox(height: 15),
                      TextFormField(
                        controller: _passwordController,
                        decoration: const InputDecoration(labelText: 'Password'),
                        obscureText: true,
                        validator: (value) => value!.isEmpty ? 'Required' : null,
                      ),
                      const SizedBox(height: 20),
                      // Vehicle selector
                      Row(
                        children: [
                          Expanded(
                            child: GestureDetector(
                              onTap: () => setState(() => selectedVehicle = 0),
                              child: Container(
                                padding: const EdgeInsets.all(15),
                                decoration: BoxDecoration(
                                  border: Border.all(color: selectedVehicle == 0 ? Theme.of(context).primaryColor : Colors.grey.shade300),
                                  borderRadius: BorderRadius.circular(12),
                                  color: selectedVehicle == 0 ? Theme.of(context).primaryColor.withOpacity(0.1) : null,
                                ),
                                child: Column(
                                  children: [
                                    Icon(Icons.directions_bike, color: selectedVehicle == 0 ? Theme.of(context).primaryColor : Colors.grey),
                                    const Text('Bike'),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: GestureDetector(
                              onTap: () => setState(() => selectedVehicle = 1),
                              child: Container(
                                padding: const EdgeInsets.all(15),
                                decoration: BoxDecoration(
                                  border: Border.all(color: selectedVehicle == 1 ? Theme.of(context).primaryColor : Colors.grey.shade300),
                                  borderRadius: BorderRadius.circular(12),
                                  color: selectedVehicle == 1 ? Theme.of(context).primaryColor.withOpacity(0.1) : null,
                                ),
                                child: Column(
                                  children: [
                                    Icon(Icons.motorcycle, color: selectedVehicle == 1 ? Theme.of(context).primaryColor : Colors.grey),
                                    const Text('Motorbike'),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: GestureDetector(
                              onTap: () => setState(() => selectedVehicle = 2),
                              child: Container(
                                padding: const EdgeInsets.all(15),
                                decoration: BoxDecoration(
                                  border: Border.all(color: selectedVehicle == 2 ? Theme.of(context).primaryColor : Colors.grey.shade300),
                                  borderRadius: BorderRadius.circular(12),
                                  color: selectedVehicle == 2 ? Theme.of(context).primaryColor.withOpacity(0.1) : null,
                                ),
                                child: Column(
                                  children: [
                                    Icon(Icons.directions_car, color: selectedVehicle == 2 ? Theme.of(context).primaryColor : Colors.grey),
                                    const Text('Car'),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                if (_formKey.currentState!.validate()) {
                  widget.onSignup();
                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: const Text('Success'),
                      content: const Text('Account created successfully!'),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.of(context).pop(),
                          child: const Text('OK'),
                        ),
                      ],
                    ),
                  );
                }
              },
              child: const Text('Create Account'),
            ),
                      const SizedBox(height: 20),
                      Row(
                        children: [
                          const Text('Already have an account?'),
                          TextButton(onPressed: () {}, child: const Text('Login')),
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
    );
  }
}

class DashboardPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Rider profile
          Card(
            child: Padding(
              padding: const EdgeInsets.all(15),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 35,
                    backgroundImage: const AssetImage('assets/images/profile.jpg'),
                  ),
                  const SizedBox(width: 15),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Michael Rodriguez', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                        Row(
                          children: [
                            Container(width: 12, height: 12, decoration: const BoxDecoration(color: Colors.green, shape: BoxShape.circle)),
                            const SizedBox(width: 8),
                            const Text('Online', style: TextStyle(color: Colors.grey)),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                    decoration: BoxDecoration(color: Theme.of(context).colorScheme.secondary, borderRadius: BorderRadius.circular(20)),
                    child: const Text('\$128.50', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          const Text('Active Orders', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 15),
          // Order cards
          Card(
            child: Padding(
              padding: const EdgeInsets.all(15),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Order #3245', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(color: Colors.orange, borderRadius: BorderRadius.circular(20)),
                        child: const Text('Pending', style: TextStyle(color: Colors.white, fontSize: 12)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  const Row(children: [Icon(Icons.location_on, size: 16), SizedBox(width: 5), Text('2.3km away')]),
                  const Text('Customer: Sarah Johnson'),
                  const Text('Items: 2x Burger, Fries, Coke'),
                  const SizedBox(height: 15),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('\$8.50', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                      ElevatedButton(onPressed: () {}, child: const Text('Accept Order')),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 15),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(15),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Order #3241', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(color: Colors.blue, borderRadius: BorderRadius.circular(20)),
                        child: const Text('Picked Up', style: TextStyle(color: Colors.white, fontSize: 12)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  const Row(children: [Icon(Icons.location_on, size: 16), SizedBox(width: 5), Text('1.7km to destination')]),
                  const Text('Customer: Robert Chen'),
                  const Text('Items: Pizza, Garlic Bread'),
                  const SizedBox(height: 15),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('\$12.75', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                      ElevatedButton(onPressed: () {}, child: const Text('Complete Delivery')),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class MapPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Navigation', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 20),
          Container(
            height: 200,
            decoration: BoxDecoration(color: Colors.grey.shade300, borderRadius: BorderRadius.circular(12)),
            child: const Center(child: Text('Live Map with Navigation')),
          ),
          const SizedBox(height: 20),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(15),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Delivery Instructions', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),
                  const Text('Head north on Main St for 1.2km, then turn right on Oak Ave'),
                  const Text('Estimated time: 15 minutes'),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(child: ElevatedButton.icon(onPressed: () {}, icon: const Icon(Icons.phone), label: const Text('Call Restaurant'))),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(child: ElevatedButton.icon(onPressed: () {}, icon: const Icon(Icons.phone), label: const Text('Call Customer'))),
            ],
          ),
        ],
      ),
    );
  }
}

class EarningsPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Earnings', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      children: [
                        const Text('Today', style: TextStyle(color: Colors.grey)),
                        const Text('\$68.50', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xFF3a86ff))),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      children: [
                        const Text('This Week', style: TextStyle(color: Colors.grey)),
                        const Text('\$328.75', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xFF3a86ff))),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      children: [
                        const Text('This Month', style: TextStyle(color: Colors.grey)),
                        const Text('\$1,240.00', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xFF3a86ff))),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Completed Orders', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              DropdownButton<String>(
                value: 'This Month',
                items: ['Today', 'This Week', 'This Month'].map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
                onChanged: (value) {},
              ),
            ],
          ),
          const SizedBox(height: 15),
          // Order list
          Card(
            child: Padding(
              padding: const EdgeInsets.all(15),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Order #3238', style: TextStyle(fontWeight: FontWeight.bold)),
                          Text('Today, 12:30 PM', style: TextStyle(color: Colors.grey, fontSize: 12)),
                          Text('Emma Wilson • 3.2 km'),
                        ],
                      ),
                      const Text('\$9.25', style: TextStyle(fontWeight: FontWeight.bold)),
                    ],
                  ),
                ],
              ),
            ),
          ),
          // Add more similar cards
        ],
      ),
    );
  }
}

class AvailabilityPage extends StatefulWidget {
  @override
  State<AvailabilityPage> createState() => _AvailabilityPageState();
}

class _AvailabilityPageState extends State<AvailabilityPage> {
  bool isOnline = true;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Availability', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 30),
          Center(
            child: Column(
              children: [
                Switch(
                  value: isOnline,
                  onChanged: (value) => setState(() => isOnline = value),
                  activeColor: Colors.green,
                ),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(width: 12, height: 12, decoration: BoxDecoration(color: isOnline ? Colors.green : Colors.red, shape: BoxShape.circle)),
                    const SizedBox(width: 8),
                    Text(isOnline ? "You're currently online" : "You're offline", style: const TextStyle(fontWeight: FontWeight.bold)),
                  ],
                ),
                const Text('Receive delivery requests when online', style: TextStyle(color: Colors.grey)),
              ],
            ),
          ),
          const SizedBox(height: 30),
          const Text("Today's Stats", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      children: [
                        const Text('Deliveries', style: TextStyle(color: Colors.grey)),
                        const Text('9', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xFF3a86ff))),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      children: [
                        const Text('Earnings', style: TextStyle(color: Colors.grey)),
                        const Text('\$68.50', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xFF3a86ff))),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      children: [
                        const Text('Avg. Time', style: TextStyle(color: Colors.grey)),
                        const Text('24m', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xFF3a86ff))),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(15),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Schedule', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),
                  const Text('Set your working hours for upcoming days'),
                  const SizedBox(height: 15),
                  ElevatedButton(onPressed: () {},
