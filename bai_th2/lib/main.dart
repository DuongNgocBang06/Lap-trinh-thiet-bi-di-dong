import 'package:flutter/material.dart';

void main() => runApp(const Lab2App());

class Lab2App extends StatelessWidget {
  const Lab2App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Bài thực hành 2',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF1E88E5)),
        useMaterial3: true,
      ),
      home: const Lab2ShellPage(),
    );
  }
}

class Lab2ShellPage extends StatefulWidget {
  const Lab2ShellPage({super.key});

  @override
  State<Lab2ShellPage> createState() => _Lab2ShellPageState();
}

class _Lab2ShellPageState extends State<Lab2ShellPage> {
  static const String studentName = 'Dương Ngọc Băng';
  static const String studentEmail = '0024416885@dthu.edu.vn';

  int _navIndex = 0;
  String _selectedMailbox = 'Hộp thư';

  final List<String> _mailboxes = const [
    'Hộp thư',
    'Chính',
    'Mạng xã hội',
    'Khuyến mãi',
  ];

  void _selectMailbox(String name) {
    setState(() {
      _selectedMailbox = name;
      _navIndex = 0;
    });
    Navigator.pop(context);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Đã chọn mục: $name')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      TravelTabsView(mailboxLabel: _selectedMailbox),
      const UserRegistrationFormPage(),
      const CameraTabPage(),
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFEAF4FF),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1E88E5),
        foregroundColor: Colors.white,
        title: Text('$studentName - $_selectedMailbox'),
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            UserAccountsDrawerHeader(
              decoration: const BoxDecoration(color: Color(0xFF1E88E5)),
              accountName: const Text(studentName),
              accountEmail: const Text(studentEmail),
              currentAccountPicture: ClipOval(
                child: Image.asset(
                  'assets/images/avatar.png',
                  fit: BoxFit.cover,
                  errorBuilder: (_, _, _) => const CircleAvatar(
                    backgroundColor: Colors.white,
                    child: Text(
                      'NB',
                      style: TextStyle(
                        color: Color(0xFF1E88E5),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            for (final box in _mailboxes)
              ListTile(
                leading: Icon(_mailboxIcon(box)),
                title: Text(box),
                selected: _selectedMailbox == box,
                onTap: () => _selectMailbox(box),
              ),
          ],
        ),
      ),
      body: IndexedStack(
        index: _navIndex,
        children: pages,
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _navIndex,
        selectedItemColor: const Color(0xFF1E88E5),
        onTap: (index) => setState(() => _navIndex = index),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Trang chủ'),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Tìm kiếm'),
          BottomNavigationBarItem(icon: Icon(Icons.camera_alt), label: 'Chụp ảnh'),
        ],
      ),
    );
  }

  IconData _mailboxIcon(String box) {
    switch (box) {
      case 'Hộp thư':
        return Icons.inbox;
      case 'Chính':
        return Icons.mail;
      case 'Mạng xã hội':
        return Icons.people;
      default:
        return Icons.local_offer;
    }
  }
}

class TravelTabsView extends StatelessWidget {
  final String mailboxLabel;

  const TravelTabsView({super.key, required this.mailboxLabel});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Column(
        children: [
          Container(
            color: Colors.white,
            child: const TabBar(
              labelColor: Color(0xFF1E88E5),
              unselectedLabelColor: Colors.black54,
              indicatorColor: Color(0xFF1E88E5),
              tabs: [
                Tab(icon: Icon(Icons.directions_car), text: 'Xe hơi'),
                Tab(icon: Icon(Icons.train), text: 'Tàu hỏa'),
                Tab(icon: Icon(Icons.directions_bike), text: 'Xe đạp'),
              ],
            ),
          ),
          Expanded(
            child: TabBarView(
              children: [
                _TravelIconPage(
                  icon: Icons.directions_car,
                  title: 'Du lịch Xe hơi ($mailboxLabel)',
                ),
                _TravelIconPage(
                  icon: Icons.train,
                  title: 'Du lịch Tàu hỏa ($mailboxLabel)',
                ),
                _TravelIconPage(
                  icon: Icons.directions_bike,
                  title: 'Du lịch Xe đạp ($mailboxLabel)',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _TravelIconPage extends StatelessWidget {
  final IconData icon;
  final String title;

  const _TravelIconPage({required this.icon, required this.title});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Card(
        margin: const EdgeInsets.all(20),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Padding(
          padding: const EdgeInsets.all(28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 128, color: const Color(0xFF1E88E5)),
              const SizedBox(height: 16),
              Text(
                title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1565C0),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class UserRegistrationFormPage extends StatefulWidget {
  const UserRegistrationFormPage({super.key});

  @override
  State<UserRegistrationFormPage> createState() =>
      _UserRegistrationFormPageState();
}

class _UserRegistrationFormPageState extends State<UserRegistrationFormPage> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _lastNameController = TextEditingController();
  final TextEditingController _firstNameController = TextEditingController();
  final TextEditingController _birthDateController = TextEditingController();

  String _gender = 'Nam';
  double _age = 20;
  DateTime? _selectedDate;

  @override
  void dispose() {
    _lastNameController.dispose();
    _firstNameController.dispose();
    _birthDateController.dispose();
    super.dispose();
  }

  String? _validateMin3Chars(String? value, String fieldName) {
    if ((value?.trim().length ?? 0) <= 3) {
      return '$fieldName phải có nhiều hơn 3 ký tự';
    }
    return null;
  }

  Future<void> _pickBirthDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate ?? DateTime(now.year - 20, now.month, now.day),
      firstDate: DateTime(1920),
      lastDate: now,
    );
    if (picked != null) {
      setState(() {
        _selectedDate = picked;
        _birthDateController.text =
        '${picked.day.toString().padLeft(2, '0')}/${picked.month.toString().padLeft(2, '0')}/${picked.year}';
      });
    }
  }

  void _submit() {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final fullName =
        '${_lastNameController.text.trim()} ${_firstNameController.text.trim()}';
    final gender = _gender;
    final age = _age.round();
    final birthDate = _birthDateController.text.trim();

    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Chúc mừng!'),
        content: Text(
          'Đã lưu thông tin người dùng:\n'
              '• Họ và tên: $fullName\n'
              '• Giới tính: $gender\n'
              '• Độ tuổi: $age\n'
              '• Ngày sinh: $birthDate',
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(ctx).pop();
              _formKey.currentState?.reset();
              _lastNameController.clear();
              _firstNameController.clear();
              _birthDateController.clear();
              setState(() {
                _gender = 'Nam';
                _age = 20;
                _selectedDate = null;
              });
            },
            child: const Text('OK & Xóa form'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text(
                  'Form thu thập thông tin người dùng',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1565C0),
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        controller: _lastNameController,
                        decoration: const InputDecoration(
                          labelText: 'Họ',
                          border: OutlineInputBorder(),
                        ),
                        validator: (v) => _validateMin3Chars(v, 'Họ'),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: TextFormField(
                        controller: _firstNameController,
                        decoration: const InputDecoration(
                          labelText: 'Tên',
                          border: OutlineInputBorder(),
                        ),
                        validator: (v) => _validateMin3Chars(v, 'Tên'),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                const Text(
                  'Giới tính',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
                RadioGroup<String>(
                  groupValue: _gender,
                  onChanged: (value) {
                    if (value != null) setState(() => _gender = value);
                  },
                  child: const Row(
                    children: [
                      Expanded(
                        child: RadioListTile<String>(
                          contentPadding: EdgeInsets.zero,
                          title: Text('Nam'),
                          value: 'Nam',
                        ),
                      ),
                      Expanded(
                        child: RadioListTile<String>(
                          contentPadding: EdgeInsets.zero,
                          title: Text('Nữ'),
                          value: 'Nữ',
                        ),
                      ),
                    ],
                  ),
                ),
                Text('Độ tuổi: ${_age.round()}'),
                Slider(
                  value: _age,
                  min: 0,
                  max: 100,
                  divisions: 100,
                  label: _age.round().toString(),
                  onChanged: (value) => setState(() => _age = value),
                ),
                const SizedBox(height: 8),
                TextFormField(
                  controller: _birthDateController,
                  readOnly: true,
                  decoration: InputDecoration(
                    labelText: 'Ngày sinh',
                    border: const OutlineInputBorder(),
                    suffixIcon: IconButton(
                      icon: const Icon(Icons.calendar_today),
                      onPressed: _pickBirthDate,
                    ),
                  ),
                  onTap: _pickBirthDate,
                  validator: (v) => _validateMin3Chars(v, 'Ngày sinh'),
                ),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: _submit,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF1E88E5),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  child: const Text('Gửi thông tin'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class CameraTabPage extends StatelessWidget {
  const CameraTabPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ClipOval(
            child: Image.asset(
              'assets/images/avatar.png',
              width: 110,
              height: 110,
              fit: BoxFit.cover,
              errorBuilder: (_, _, _) => const CircleAvatar(
                radius: 55,
                backgroundColor: Color(0xFF1E88E5),
                child: Icon(Icons.camera_alt, size: 40, color: Colors.white),
              ),
            ),
          ),
          const SizedBox(height: 14),
          const Text(
            'Màn hình Chụp ảnh (Camera)',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}