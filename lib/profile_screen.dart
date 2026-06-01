import 'package:flutter/material.dart';
import 'wellness_api_client.dart';

String _friendlyProfileError(Object error) {
  if (error is WellnessApiException) {
    return error.message;
  }

  return 'Could not update profile. Please try again.';
}

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key, required this.userProfile});

  final Map<String, dynamic>? userProfile;

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _isEditing = false;
  bool _isLoading = false;
  late Map<String, dynamic> _currentProfile;
  
  final _nameController = TextEditingController();
  final _studentIdController = TextEditingController();
  final _courseController = TextEditingController();
  final _yearLevelController = TextEditingController();
  final _contactNumberController = TextEditingController();
  final _addressController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _currentProfile = widget.userProfile != null 
        ? Map<String, dynamic>.from(widget.userProfile!) 
        : {};
    _initControllers();
  }

  void _initControllers() {
    _nameController.text = _currentProfile['name']?.toString() ?? '';
    _studentIdController.text = _currentProfile['student_id']?.toString() ?? '';
    _courseController.text = _currentProfile['course']?.toString() ?? '';
    _yearLevelController.text = _currentProfile['year_level']?.toString() ?? '';
    _contactNumberController.text = _currentProfile['contact_number']?.toString() ?? '';
    _addressController.text = _currentProfile['address']?.toString() ?? '';
  }

  void _toggleEdit() {
    if (_isEditing) {
      // Cancel edit, revert changes
      _initControllers();
    }
    setState(() {
      _isEditing = !_isEditing;
    });
  }

  Future<void> _saveProfile() async {
    setState(() {
      _isLoading = true;
    });

    try {
      final apiClient = WellnessApiClient();
      final updatedData = {
        'name': _nameController.text,
        'student_id': _studentIdController.text,
        'course': _courseController.text,
        'year_level': _yearLevelController.text,
        'contact_number': _contactNumberController.text,
        'address': _addressController.text,
      };
      
      final newProfile = await apiClient.updateUserProfile(updatedData);
      
      setState(() {
        _currentProfile = newProfile;
        _isEditing = false;
        _isLoading = false;
      });
      
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Profile updated successfully!')),
        );
      }
    } catch (e) {
      setState(() {
        _isLoading = false;
      });
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(_friendlyProfileError(e))),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Personal Info'),
        backgroundColor: const Color(0xFFF4F0FA),
        elevation: 0,
        scrolledUnderElevation: 0,
        actions: [
          if (!_isLoading)
            IconButton(
              icon: Icon(_isEditing ? Icons.close : Icons.edit),
              onPressed: _toggleEdit,
              tooltip: _isEditing ? 'Cancel' : 'Edit Profile',
            ),
          if (_isEditing && !_isLoading)
            IconButton(
              icon: const Icon(Icons.check, color: Color(0xFF4FAE8A)),
              onPressed: _saveProfile,
              tooltip: 'Save Profile',
            ),
          if (_isLoading)
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0),
              child: Center(
                child: SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(strokeWidth: 2),
                ),
              ),
            ),
        ],
      ),
      backgroundColor: const Color(0xFFF4F0FA),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(22),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.72),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.white.withValues(alpha: 0.92)),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF6A5E8A).withValues(alpha: 0.12),
                    blurRadius: 22,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: Column(
                children: [
                  const CircleAvatar(
                    radius: 40,
                    backgroundColor: Color(0xFF4FAE8A),
                    foregroundColor: Colors.white,
                    child: Icon(Icons.person, size: 40),
                  ),
                  const SizedBox(height: 16),
                  if (_isEditing)
                    TextFormField(
                      controller: _nameController,
                      textAlign: TextAlign.center,
                      decoration: const InputDecoration(
                        labelText: 'Full Name',
                        border: OutlineInputBorder(),
                      ),
                    )
                  else
                    Text(
                      _currentProfile['name'] ?? 'User Name',
                      style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                    ),
                  const SizedBox(height: 4),
                  Text(
                    _currentProfile['email'] ?? 'Not logged in',
                    style: const TextStyle(color: Color(0xFF65756F)),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Personal Details',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 12),
            _buildInfoRow(
              icon: Icons.badge_outlined,
              title: 'Student ID',
              value: _currentProfile['student_id']?.toString() ?? 'Not provided',
              controller: _studentIdController,
            ),
            _buildInfoRow(
              icon: Icons.school_outlined,
              title: 'Course',
              value: _currentProfile['course']?.toString() ?? 'Not provided',
              controller: _courseController,
            ),
            _buildInfoRow(
              icon: Icons.calendar_today_outlined,
              title: 'Year Level',
              value: _currentProfile['year_level']?.toString() ?? 'Not provided',
              controller: _yearLevelController,
            ),
            _buildInfoRow(
              icon: Icons.phone_outlined,
              title: 'Contact Number',
              value: _currentProfile['contact_number']?.toString() ?? 'Not provided',
              controller: _contactNumberController,
              isPhone: true,
            ),
            _buildInfoRow(
              icon: Icons.home_outlined,
              title: 'Address',
              value: _currentProfile['address']?.toString() ?? 'Not provided',
              controller: _addressController,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow({
    required IconData icon,
    required String title,
    required String value,
    required TextEditingController controller,
    bool isPhone = false,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.72),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Icon(icon, color: const Color(0xFF8F78C9)),
          const SizedBox(width: 16),
          Expanded(
            child: _isEditing
                ? TextFormField(
                    controller: controller,
                    keyboardType: isPhone ? TextInputType.phone : TextInputType.text,
                    decoration: InputDecoration(
                      labelText: title,
                      isDense: true,
                      border: const OutlineInputBorder(),
                    ),
                  )
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          color: Color(0xFF65756F),
                          fontSize: 12,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        value,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
          ),
        ],
      ),
    );
  }
}
