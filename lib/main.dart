import 'dart:async';

import 'package:flutter/material.dart';

import 'wellness_api_client.dart';
import 'auth_screens.dart';
import 'profile_screen.dart';

void main() {
  runApp(const CampusWellnessApp());
}

const _clinicGreen = Color(0xFF4FAE8A);
const _clinicGreenDark = Color(0xFF3D6F60);
const _softPurple = Color(0xFF8F78C9);
const _ink = Color(0xFF24312D);
const _mutedInk = Color(0xFF65756F);

const _visitTypes = [
  VisitTypeOption(
    icon: Icons.medical_services_outlined,
    label: 'General checkup',
    detail: 'Vitals, consultation, and referral support',
  ),
  VisitTypeOption(
    icon: Icons.psychology_alt_outlined,
    label: 'Stress consultation',
    detail: 'Burnout, anxiety, or academic pressure support',
  ),
  VisitTypeOption(
    icon: Icons.healing_outlined,
    label: 'First aid follow-up',
    detail: 'Wound care, medication guidance, and monitoring',
  ),
];

const _clinicSlots = [
  ClinicSlot(time: '9:00 AM', detail: 'Quick triage', seatsLeft: 3),
  ClinicSlot(time: '10:30 AM', detail: 'Clinic consultation', seatsLeft: 2),
  ClinicSlot(time: '2:00 PM', detail: 'Wellness check-in', seatsLeft: 4),
];

const _emergencyContacts = [
  EmergencyContact(
    icon: Icons.local_phone_rounded,
    title: 'Campus Clinic',
    detail: 'Call for urgent triage and appointment support.',
    contact: '0912 345 6789',
  ),
  EmergencyContact(
    icon: Icons.emergency_share_rounded,
    title: 'Campus Security',
    detail: 'For immediate safety concerns inside campus.',
    contact: 'Local 117',
  ),
  EmergencyContact(
    icon: Icons.favorite_rounded,
    title: 'Mental Health Support',
    detail: 'Request guidance for burnout, anxiety, or crisis support.',
    contact: 'Guidance Office',
  ),
];

const _wellnessTasks = [
  WellnessTask(
    id: 'water',
    icon: Icons.water_drop_outlined,
    title: 'Drink water',
    detail: 'Hydrate before the next class block',
  ),
  WellnessTask(
    id: 'meal',
    icon: Icons.restaurant_outlined,
    title: 'Eat a meal',
    detail: 'Keep energy steady through the day',
  ),
  WellnessTask(
    id: 'movement',
    icon: Icons.directions_walk_outlined,
    title: 'Move for 10 minutes',
    detail: 'Stretch, walk, or reset posture',
  ),
  WellnessTask(
    id: 'pause',
    icon: Icons.self_improvement_outlined,
    title: 'Take a study break',
    detail: 'Pause your screen and breathe',
  ),
];

const _wellnessResources = [
  WellnessResource(
    icon: Icons.nights_stay_outlined,
    title: 'Sleep reset',
    detail: 'Aim for a consistent sleep window before heavy class days.',
  ),
  WellnessResource(
    icon: Icons.psychology_outlined,
    title: 'Academic pressure',
    detail: 'Split deadlines into smaller tasks and ask for support early.',
  ),
  WellnessResource(
    icon: Icons.local_cafe_outlined,
    title: 'Caffeine balance',
    detail: 'Pair caffeine with water and avoid late-day overload.',
  ),
];

const _incidentTypes = [
  IncidentTypeOption(
    icon: Icons.medical_information_outlined,
    label: 'Medical concern',
  ),
  IncidentTypeOption(
    icon: Icons.warning_amber_rounded,
    label: 'Safety concern',
  ),
  IncidentTypeOption(
    icon: Icons.favorite_border_rounded,
    label: 'Mental health concern',
  ),
];

class CampusWellnessApp extends StatelessWidget {
  const CampusWellnessApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'SLSU Wellness Hub',
      theme: ThemeData(
        brightness: Brightness.light,
        scaffoldBackgroundColor: const Color(0xFFF4F0FA),
        colorScheme: ColorScheme.fromSeed(
          seedColor: _clinicGreen,
          brightness: Brightness.light,
        ),
        textTheme: ThemeData.light().textTheme.apply(
          bodyColor: _ink,
          displayColor: const Color(0xFF1A2622),
        ),
        useMaterial3: true,
      ),
      home: const LoginScreen(),
    );
  }
}

class VisitTypeOption {
  const VisitTypeOption({
    required this.icon,
    required this.label,
    required this.detail,
  });

  final IconData icon;
  final String label;
  final String detail;
}

class ClinicSlot {
  const ClinicSlot({
    required this.time,
    required this.detail,
    required this.seatsLeft,
  });

  final String time;
  final String detail;
  final int seatsLeft;
}

class EmergencyContact {
  const EmergencyContact({
    required this.icon,
    required this.title,
    required this.detail,
    required this.contact,
  });

  final IconData icon;
  final String title;
  final String detail;
  final String contact;
}

class WellnessTask {
  const WellnessTask({
    required this.id,
    required this.icon,
    required this.title,
    required this.detail,
  });

  final String id;
  final IconData icon;
  final String title;
  final String detail;
}

class WellnessResource {
  const WellnessResource({
    required this.icon,
    required this.title,
    required this.detail,
  });

  final IconData icon;
  final String title;
  final String detail;
}

class IncidentTypeOption {
  const IncidentTypeOption({
    required this.icon,
    required this.label,
  });

  final IconData icon;
  final String label;
}

class StressCheckIn {
  const StressCheckIn({
    required this.level,
    required this.loggedAt,
  });

  final int level;
  final DateTime loggedAt;
}

class ClinicAppointment {
  const ClinicAppointment({
    required this.visitType,
    required this.slot,
    required this.concern,
    required this.stressLevel,
    required this.requestedAt,
    this.status = 'pending',
    this.clinicNote,
  });

  factory ClinicAppointment.fromJson(Map<String, dynamic> json) {
    final visitLabel = json['visit_type'] as String? ?? '';
    final slotTime = json['slot_time'] as String? ?? '';
    
    final visitType = _visitTypes.firstWhere(
      (v) => v.label == visitLabel, 
      orElse: () => _visitTypes.first,
    );
    
    final slot = _clinicSlots.firstWhere(
      (s) => s.time == slotTime,
      orElse: () => ClinicSlot(time: slotTime, detail: json['slot_detail'] as String? ?? '', seatsLeft: 0),
    );

    return ClinicAppointment(
      visitType: visitType,
      slot: slot,
      concern: json['concern'] as String? ?? '',
      stressLevel: json['stress_level'] as int? ?? 0,
      requestedAt: DateTime.tryParse(json['created_at'] as String? ?? '') ?? DateTime.now(),
      status: json['status'] as String? ?? 'pending',
      clinicNote: json['clinic_note'] as String?,
    );
  }

  final VisitTypeOption visitType;
  final ClinicSlot slot;
  final String concern;
  final int stressLevel;
  final DateTime requestedAt;
  final String status;
  final String? clinicNote;
}

class EmergencyReport {
  const EmergencyReport({
    required this.type,
    required this.urgency,
    required this.loggedAt,
  });

  final IncidentTypeOption type;
  final int urgency;
  final DateTime loggedAt;
}

class WellnessShell extends StatefulWidget {
  const WellnessShell({super.key});

  @override
  State<WellnessShell> createState() => _WellnessShellState();
}

class _WellnessShellState extends State<WellnessShell> {
  int _selectedIndex = 0;
  double _stressLevel = 3;
  VisitTypeOption _selectedVisitType = _visitTypes.first;
  ClinicSlot _selectedSlot = _clinicSlots[1];
  String _appointmentConcern = '';
  IncidentTypeOption _selectedIncidentType = _incidentTypes.first;
  double _incidentUrgency = 2;
  int _breathingSessions = 0;
  final WellnessApiClient _apiClient = WellnessApiClient();
  final Set<String> _completedTaskIds = {};
  final List<StressCheckIn> _stressCheckIns = [];
  final List<ClinicAppointment> _appointments = [];
  final List<EmergencyReport> _emergencyReports = [];
  Map<String, dynamic>? _userProfile;

  @override
  void initState() {
    super.initState();
    _fetchProfile();
    _fetchAppointments();
  }

  Future<void> _fetchProfile() async {
    try {
      final profile = await _apiClient.fetchUserProfile();
      if (mounted) setState(() => _userProfile = profile);
    } catch (_) {
      // Ignored
    }
  }

  Future<void> _fetchAppointments() async {
    try {
      final items = await _apiClient.fetchAppointments();
      if (mounted) {
        setState(() {
          _appointments.clear();
          _appointments.addAll(items.map(ClinicAppointment.fromJson));
        });
      }
    } catch (_) {
      // Ignored
    }
  }

  void _logout() {
    _apiClient.logout();
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => const LoginScreen()),
    );
  }

  void _setStressLevel(double value) {
    setState(() => _stressLevel = value);
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          behavior: SnackBarBehavior.floating,
        ),
      );
  }

  void _navigateTo(int index) {
    setState(() => _selectedIndex = index);
  }

  void _saveStressCheckIn() {
    final level = _stressLevel.round();
    setState(() {
      _stressCheckIns.insert(
        0,
        StressCheckIn(level: level, loggedAt: DateTime.now()),
      );
    });
    unawaited(
      _apiClient
          .createStressCheckIn(
            stressLevel: level,
            note: HomeDashboard.stressMessage(level),
          )
          .catchError((_) {}),
    );
    _showMessage('Stress check-in saved at level $level.');
  }

  void _runBurnoutCheck() {
    final level = _stressLevel.round();
    final recommendation = switch (level) {
      <= 2 => 'You are in a steady range. Keep your current rhythm.',
      3 => 'Moderate stress noted. Add a short break before your next class.',
      _ => 'High stress noted. A clinic or guidance check-in is recommended.',
    };

    _showMessage(recommendation);
  }

  void _requestAppointment() {
    final appointment = ClinicAppointment(
      visitType: _selectedVisitType,
      slot: _selectedSlot,
      concern: _appointmentConcern.trim(),
      stressLevel: _stressLevel.round(),
      requestedAt: DateTime.now(),
    );

    setState(() {
      _appointments.insert(0, appointment);
      _appointmentConcern = '';
    });
    unawaited(
      _apiClient
          .createAppointment(
            visitType: appointment.visitType.label,
            slotTime: appointment.slot.time,
            slotDetail: appointment.slot.detail,
            stressLevel: appointment.stressLevel,
            concern: appointment.concern,
          )
          .catchError((_) {}),
    );
    _showMessage('${_selectedVisitType.label} requested for ${_selectedSlot.time}.');
  }

  void _cancelAppointment(ClinicAppointment appointment) {
    setState(() => _appointments.remove(appointment));
    _showMessage('${appointment.visitType.label} request canceled.');
  }

  void _contactEmergency(EmergencyContact contact) {
    _showMessage('${contact.title}: ${contact.contact}');
  }

  void _setIncidentType(IncidentTypeOption type) {
    setState(() => _selectedIncidentType = type);
  }

  void _setIncidentUrgency(double value) {
    setState(() => _incidentUrgency = value);
  }

  void _logEmergencyReport() {
    final urgency = _incidentUrgency.round();

    setState(() {
      _emergencyReports.insert(
        0,
        EmergencyReport(
          type: _selectedIncidentType,
          urgency: urgency,
          loggedAt: DateTime.now(),
        ),
      );
    });
    unawaited(
      _apiClient
          .createEmergencyReport(
            incidentType: _selectedIncidentType.label,
            urgency: urgency,
          )
          .catchError((_) {}),
    );
    _showMessage('${_selectedIncidentType.label} logged with urgency $urgency.');
  }

  void _toggleWellnessTask(WellnessTask task, bool isComplete) {
    setState(() {
      if (isComplete) {
        _completedTaskIds.add(task.id);
      } else {
        _completedTaskIds.remove(task.id);
      }
    });
  }

  void _completeBreathingReset() {
    setState(() => _breathingSessions += 1);
    _showMessage('Breathing reset completed.');
  }

  void _useWellnessResource(WellnessResource resource) {
    _showMessage('${resource.title}: ${resource.detail}');
  }
  @override
  Widget build(BuildContext context) {
    final pages = [
      HomeDashboard(
        userProfile: _userProfile,
        stressLevel: _stressLevel,
        latestCheckIn: _stressCheckIns.isEmpty ? null : _stressCheckIns.first,
        checkInCount: _stressCheckIns.length,
        onStressChanged: _setStressLevel,
        onSaveStress: _saveStressCheckIn,
        onBookVisit: () => _navigateTo(1),
        onEmergencyContacts: () => _navigateTo(2),
        onToolkit: () => _navigateTo(3),
        onBurnoutCheck: _runBurnoutCheck,
        onLogout: _logout,
        onViewProfile: () {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (_) => ProfileScreen(userProfile: _userProfile),
            ),
          );
        },
      ),
      AppointmentsScreen(
        selectedVisitType: _selectedVisitType,
        selectedSlot: _selectedSlot,
        concern: _appointmentConcern,
        appointments: _appointments,
        onVisitTypeSelected: (visitType) {
          setState(() => _selectedVisitType = visitType);
        },
        onSlotSelected: (slot) {
          setState(() => _selectedSlot = slot);
        },
        onConcernChanged: (concern) {
          setState(() => _appointmentConcern = concern);
        },
        onRequestAppointment: _requestAppointment,
        onCancelAppointment: _cancelAppointment,
        onRefresh: _fetchAppointments,
      ),
      EmergencyScreen(
        contacts: _emergencyContacts,
        selectedIncidentType: _selectedIncidentType,
        incidentUrgency: _incidentUrgency,
        reports: _emergencyReports,
        onContactPressed: _contactEmergency,
        onIncidentTypeSelected: _setIncidentType,
        onIncidentUrgencyChanged: _setIncidentUrgency,
        onLogIncident: _logEmergencyReport,
      ),
      ToolkitScreen(
        completedTaskIds: _completedTaskIds,
        breathingSessions: _breathingSessions,
        onTaskChanged: _toggleWellnessTask,
        onCompleteBreathingReset: _completeBreathingReset,
        onUseResource: _useWellnessResource,
      ),
    ];

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFFF2ECFA), Color(0xFFEAF7F0), Color(0xFFFFFFFF)],
          ),
        ),
        child: SafeArea(
          child: pages[_selectedIndex],
        ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: _navigateTo,
        backgroundColor: Colors.white.withValues(alpha: 0.82),
        indicatorColor: const Color(0xFFDFF3E9),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.space_dashboard_outlined),
            selectedIcon: Icon(Icons.space_dashboard_rounded),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.event_available_outlined),
            selectedIcon: Icon(Icons.event_available_rounded),
            label: 'Appointments',
          ),
          NavigationDestination(
            icon: Icon(Icons.health_and_safety_outlined),
            selectedIcon: Icon(Icons.health_and_safety_rounded),
            label: 'Emergency',
          ),
          NavigationDestination(
            icon: Icon(Icons.spa_outlined),
            selectedIcon: Icon(Icons.spa_rounded),
            label: 'Toolkit',
          ),
        ],
      ),
    );
  }
}

class HomeDashboard extends StatelessWidget {
  const HomeDashboard({
    super.key,
    required this.userProfile,
    required this.stressLevel,
    required this.latestCheckIn,
    required this.checkInCount,
    required this.onStressChanged,
    required this.onSaveStress,
    required this.onBookVisit,
    required this.onEmergencyContacts,
    required this.onToolkit,
    required this.onBurnoutCheck,
    required this.onLogout,
    required this.onViewProfile,
  });

  final Map<String, dynamic>? userProfile;
  final double stressLevel;
  final StressCheckIn? latestCheckIn;
  final int checkInCount;
  final ValueChanged<double> onStressChanged;
  final VoidCallback onSaveStress;
  final VoidCallback onBookVisit;
  final VoidCallback onEmergencyContacts;
  final VoidCallback onToolkit;
  final VoidCallback onBurnoutCheck;
  final VoidCallback onLogout;
  final VoidCallback onViewProfile;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Expanded(
                child: _PageHeader(
                  title: 'SLSU Wellness Hub',
                  subtitle: 'Clinic access and daily wellbeing support',
                ),
              ),
              PopupMenuButton(
                icon: const CircleAvatar(
                  backgroundColor: _clinicGreen,
                  foregroundColor: Colors.white,
                  child: Icon(Icons.person),
                ),
                itemBuilder: (context) => <PopupMenuEntry<dynamic>>[
                  PopupMenuItem(
                    enabled: false,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(userProfile?['name'] ?? 'Guest', style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.black)),
                        Text(userProfile?['email'] ?? 'Not logged in', style: const TextStyle(fontSize: 12, color: Colors.grey)),
                        ],
                      ),
                    ),
                    const PopupMenuDivider(),
                    PopupMenuItem(
                      onTap: onViewProfile,
                      child: const Text('View Profile'),
                    ),
                    PopupMenuItem(
                      onTap: onLogout,
                      child: const Text('Log out'),
                    ),
                  ],
                ),
            ],
          ),
          const SizedBox(height: 20),
          _GlassPanel(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'How are you today?',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Log your stress level so the clinic can understand campus wellbeing trends.',
                  style: TextStyle(color: _mutedInk, height: 1.45),
                ),
                const SizedBox(height: 18),
                Row(
                  children: [
                    const Icon(
                      Icons.sentiment_satisfied_alt_rounded,
                      color: _clinicGreen,
                    ),
                    Expanded(
                      child: Slider(
                        value: stressLevel,
                        min: 1,
                        max: 5,
                        divisions: 4,
                        label: stressLevel.round().toString(),
                        activeColor: _clinicGreen,
                        onChanged: onStressChanged,
                      ),
                    ),
                    const Icon(
                      Icons.sentiment_very_dissatisfied_rounded,
                      color: _softPurple,
                    ),
                  ],
                ),
                Text(
                  HomeDashboard.stressMessage(stressLevel.round()),
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    color: _clinicGreenDark,
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: _StatusPill(
                        icon: Icons.history_rounded,
                        label: latestCheckIn == null
                            ? 'No check-ins yet'
                            : 'Last saved: level ${latestCheckIn!.level}',
                      ),
                    ),
                    const SizedBox(width: 10),
                    Flexible(
                      child: _StatusPill(
                        icon: Icons.insights_rounded,
                        label: '$checkInCount logged',
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    onPressed: onSaveStress,
                    icon: const Icon(Icons.save_rounded),
                    label: const Text('Save Check-in'),
                    style: FilledButton.styleFrom(
                      backgroundColor: _clinicGreen,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              _QuickAction(
                icon: Icons.calendar_month_rounded,
                title: 'Book clinic visit',
                subtitle: 'Reserve a quick triage slot',
                onTap: onBookVisit,
              ),
              _QuickAction(
                icon: Icons.phone_in_talk_rounded,
                title: 'Emergency contacts',
                subtitle: 'Reach help quickly',
                onTap: onEmergencyContacts,
              ),
              _QuickAction(
                icon: Icons.self_improvement_rounded,
                title: 'Burnout check',
                subtitle: 'Track academic stress',
                onTap: onBurnoutCheck,
              ),
              _QuickAction(
                icon: Icons.spa_rounded,
                title: 'Wellness toolkit',
                subtitle: 'Daily care tasks and resources',
                onTap: onToolkit,
              ),
            ],
          ),
          const SizedBox(height: 16),
          const _GlassPanel(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.local_hospital_rounded, color: _clinicGreen, size: 30),
                SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Today at the campus clinic',
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
                      ),
                      SizedBox(height: 8),
                      Text(
                        'Available for consultation, basic first aid, wellness guidance, and referrals.',
                        style: TextStyle(color: _mutedInk, height: 1.45),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  static String stressMessage(int level) {
    if (level <= 2) return 'You seem steady today. Keep your rhythm gentle.';
    if (level == 3) {
      return 'Moderate stress logged. Take short pauses between classes.';
    }
    return 'High stress logged. Consider booking support or talking to the clinic.';
  }
}

class AppointmentsScreen extends StatelessWidget {
  const AppointmentsScreen({
    super.key,
    required this.selectedVisitType,
    required this.selectedSlot,
    required this.concern,
    required this.appointments,
    required this.onVisitTypeSelected,
    required this.onSlotSelected,
    required this.onConcernChanged,
    required this.onRequestAppointment,
    required this.onCancelAppointment,
    required this.onRefresh,
  });

  final VisitTypeOption selectedVisitType;
  final ClinicSlot selectedSlot;
  final String concern;
  final List<ClinicAppointment> appointments;
  final ValueChanged<VisitTypeOption> onVisitTypeSelected;
  final ValueChanged<ClinicSlot> onSlotSelected;
  final ValueChanged<String> onConcernChanged;
  final VoidCallback onRequestAppointment;
  final ValueChanged<ClinicAppointment> onCancelAppointment;
  final RefreshCallback onRefresh;

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: onRefresh,
      color: _clinicGreen,
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.all(22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const _PageHeader(
            title: 'Appointments',
            subtitle: 'Choose a clinic slot that fits your class schedule',
          ),
          const SizedBox(height: 20),
          _GlassPanel(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Visit type',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 14),
                for (final visitType in _visitTypes)
                  _ChoicePill(
                    icon: visitType.icon,
                    label: visitType.label,
                    detail: visitType.detail,
                    isSelected: identical(visitType, selectedVisitType),
                    onTap: () => onVisitTypeSelected(visitType),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          _GlassPanel(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Available slots',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 12),
                for (final slot in _clinicSlots)
                  _SlotTile(
                    slot: slot,
                    isSelected: identical(slot, selectedSlot),
                    onTap: () => onSlotSelected(slot),
                  ),
                const SizedBox(height: 16),
                TextFormField(
                  key: ValueKey('appointment-concern-${appointments.length}'),
                  initialValue: concern,
                  minLines: 2,
                  maxLines: 3,
                  onChanged: onConcernChanged,
                  decoration: InputDecoration(
                    labelText: 'Concern notes',
                    hintText: 'Fever, headache, stress, follow-up, or other concern',
                    prefixIcon: const Icon(Icons.notes_rounded),
                    filled: true,
                    fillColor: const Color(0xFFF7F4FC),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                _AppointmentSummary(
                  visitType: selectedVisitType,
                  slot: selectedSlot,
                  concern: concern,
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    onPressed: onRequestAppointment,
                    icon: const Icon(Icons.check_circle_rounded),
                    label: const Text('Request Appointment'),
                    style: FilledButton.styleFrom(
                      backgroundColor: _clinicGreen,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          _RecentAppointments(
            appointments: appointments,
            onCancelAppointment: onCancelAppointment,
          ),
        ],
      ),
    ),
    );
  }
}

class EmergencyScreen extends StatelessWidget {
  const EmergencyScreen({
    super.key,
    required this.contacts,
    required this.selectedIncidentType,
    required this.incidentUrgency,
    required this.reports,
    required this.onContactPressed,
    required this.onIncidentTypeSelected,
    required this.onIncidentUrgencyChanged,
    required this.onLogIncident,
  });

  final List<EmergencyContact> contacts;
  final IncidentTypeOption selectedIncidentType;
  final double incidentUrgency;
  final List<EmergencyReport> reports;
  final ValueChanged<EmergencyContact> onContactPressed;
  final ValueChanged<IncidentTypeOption> onIncidentTypeSelected;
  final ValueChanged<double> onIncidentUrgencyChanged;
  final VoidCallback onLogIncident;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const _PageHeader(
            title: 'About & Emergency',
            subtitle: 'Fast access to campus health information',
          ),
          const SizedBox(height: 20),
          for (final contact in contacts) ...[
            _EmergencyCard(
              contact: contact,
              onPressed: () => onContactPressed(contact),
            ),
            const SizedBox(height: 12),
          ],
          _IncidentLogPanel(
            selectedType: selectedIncidentType,
            urgency: incidentUrgency,
            reports: reports,
            onTypeSelected: onIncidentTypeSelected,
            onUrgencyChanged: onIncidentUrgencyChanged,
            onLogIncident: onLogIncident,
          ),
          const SizedBox(height: 16),
          const _GlassPanel(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Campus wellness support',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
                ),
                SizedBox(height: 8),
                Text(
                  'This prototype centralizes clinic booking, emergency contacts, and stress tracking to help streamline student wellness support at SLSU.',
                  style: TextStyle(color: _mutedInk, height: 1.5),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class ToolkitScreen extends StatelessWidget {
  const ToolkitScreen({
    super.key,
    required this.completedTaskIds,
    required this.breathingSessions,
    required this.onTaskChanged,
    required this.onCompleteBreathingReset,
    required this.onUseResource,
  });

  final Set<String> completedTaskIds;
  final int breathingSessions;
  final void Function(WellnessTask task, bool isComplete) onTaskChanged;
  final VoidCallback onCompleteBreathingReset;
  final ValueChanged<WellnessResource> onUseResource;

  @override
  Widget build(BuildContext context) {
    final completedCount = completedTaskIds.length;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const _PageHeader(
            title: 'Wellness Toolkit',
            subtitle: 'Daily care tasks and quick support resources',
          ),
          const SizedBox(height: 20),
          _GlassPanel(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Expanded(
                      child: Text(
                        'Daily care checklist',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                    Flexible(
                      child: _StatusPill(
                        icon: Icons.task_alt_rounded,
                        label: '$completedCount/${_wellnessTasks.length}',
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                for (final task in _wellnessTasks)
                  _WellnessTaskTile(
                    task: task,
                    isComplete: completedTaskIds.contains(task.id),
                    onChanged: (value) => onTaskChanged(task, value),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          _GlassPanel(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Row(
                  children: [
                    Icon(Icons.air_rounded, color: _softPurple),
                    SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'Breathing reset',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                const Text(
                  'Inhale for 4, hold for 4, exhale for 6. Repeat three times.',
                  style: TextStyle(color: _mutedInk, height: 1.45),
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    Expanded(
                      child: _StatusPill(
                        icon: Icons.repeat_rounded,
                        label: '$breathingSessions sessions completed',
                      ),
                    ),
                    const SizedBox(width: 10),
                    FilledButton.icon(
                      onPressed: onCompleteBreathingReset,
                      icon: const Icon(Icons.check_rounded),
                      label: const Text('Complete'),
                      style: FilledButton.styleFrom(
                        backgroundColor: _clinicGreen,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          _GlassPanel(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Resource cards',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 12),
                for (final resource in _wellnessResources)
                  _ResourceTile(
                    resource: resource,
                    onPressed: () => onUseResource(resource),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}


class _PageHeader extends StatelessWidget {
  const _PageHeader({required this.title, required this.subtitle});

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: const Color(0xFFE4F4ED),
            borderRadius: BorderRadius.circular(8),
          ),
          child: const Icon(Icons.spa_rounded, color: _clinicGreen),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(fontSize: 26, fontWeight: FontWeight.w900),
              ),
              const SizedBox(height: 2),
              Text(subtitle, style: const TextStyle(color: _mutedInk)),
            ],
          ),
        ),
      ],
    );
  }
}

class _GlassPanel extends StatelessWidget {
  const _GlassPanel({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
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
      child: child,
    );
  }
}

class _QuickAction extends StatelessWidget {
  const _QuickAction({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 220,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(8),
          onTap: onTap,
          child: _GlassPanel(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(icon, color: _softPurple, size: 30),
                const SizedBox(height: 14),
                Text(title, style: const TextStyle(fontWeight: FontWeight.w800)),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: const TextStyle(color: _mutedInk, height: 1.35),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _StatusPill extends StatelessWidget {
  const _StatusPill({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: const Color(0xFFEAF7F0),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: _clinicGreen, size: 18),
          const SizedBox(width: 8),
          Flexible(
            child: Text(
              label,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontWeight: FontWeight.w700),
            ),
          ),
        ],
      ),
    );
  }
}

class _WellnessTaskTile extends StatelessWidget {
  const _WellnessTaskTile({
    required this.task,
    required this.isComplete,
    required this.onChanged,
  });

  final WellnessTask task;
  final bool isComplete;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: isComplete ? const Color(0xFFEAF7F0) : const Color(0xFFF7F4FC),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: isComplete ? _clinicGreen : const Color(0xFFE5DDF4),
        ),
      ),
      child: CheckboxListTile(
        value: isComplete,
        onChanged: (value) => onChanged(value ?? false),
        activeColor: _clinicGreen,
        controlAffinity: ListTileControlAffinity.trailing,
        secondary: Icon(
          task.icon,
          color: isComplete ? _clinicGreen : _softPurple,
        ),
        title: Text(
          task.title,
          style: const TextStyle(fontWeight: FontWeight.w800),
        ),
        subtitle: Text(
          task.detail,
          style: const TextStyle(color: _mutedInk, height: 1.35),
        ),
      ),
    );
  }
}

class _ResourceTile extends StatelessWidget {
  const _ResourceTile({
    required this.resource,
    required this.onPressed,
  });

  final WellnessResource resource;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFF7F4FC),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFFE5DDF4)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(resource.icon, color: _softPurple),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  resource.title,
                  style: const TextStyle(fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 4),
                Text(
                  resource.detail,
                  style: const TextStyle(color: _mutedInk, height: 1.35),
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          IconButton(
            onPressed: onPressed,
            tooltip: 'Use resource',
            icon: const Icon(Icons.open_in_new_rounded),
            color: _clinicGreenDark,
          ),
        ],
      ),
    );
  }
}

class _ChoicePill extends StatelessWidget {
  const _ChoicePill({
    required this.icon,
    required this.label,
    required this.detail,
    required this.isSelected,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final String detail;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Material(
        color: isSelected ? const Color(0xFFEAF7F0) : const Color(0xFFF7F4FC),
        borderRadius: BorderRadius.circular(8),
        child: InkWell(
          borderRadius: BorderRadius.circular(8),
          onTap: onTap,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: isSelected ? _clinicGreen : const Color(0xFFE5DDF4),
              ),
            ),
            child: Row(
              children: [
                Icon(icon, color: isSelected ? _clinicGreen : _softPurple),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        label,
                        style: const TextStyle(fontWeight: FontWeight.w800),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        detail,
                        style: const TextStyle(color: _mutedInk, height: 1.3),
                      ),
                    ],
                  ),
                ),
                Icon(
                  isSelected
                      ? Icons.radio_button_checked_rounded
                      : Icons.radio_button_off_rounded,
                  color: isSelected ? _clinicGreen : _mutedInk,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SlotTile extends StatelessWidget {
  const _SlotTile({
    required this.slot,
    required this.isSelected,
    required this.onTap,
  });

  final ClinicSlot slot;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Material(
        color: isSelected ? const Color(0xFFEAF7F0) : const Color(0xFFF7F4FC),
        borderRadius: BorderRadius.circular(8),
        child: InkWell(
          borderRadius: BorderRadius.circular(8),
          onTap: onTap,
          child: Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: isSelected ? _clinicGreen : const Color(0xFFE5DDF4),
              ),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.schedule_rounded,
                  color: isSelected ? _clinicGreen : _softPurple,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        slot.time,
                        style: const TextStyle(fontWeight: FontWeight.w800),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        slot.detail,
                        style: const TextStyle(color: _mutedInk),
                      ),
                    ],
                  ),
                ),
                Text(
                  '${slot.seatsLeft} left',
                  style: const TextStyle(
                    color: _clinicGreenDark,
                    fontWeight: FontWeight.w800,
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

class _AppointmentSummary extends StatelessWidget {
  const _AppointmentSummary({
    required this.visitType,
    required this.slot,
    required this.concern,
  });

  final VisitTypeOption visitType;
  final ClinicSlot slot;
  final String concern;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFEAF7F0),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.assignment_turned_in_rounded, color: _clinicGreen),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${visitType.label} at ${slot.time} for ${slot.detail.toLowerCase()}',
                  style: const TextStyle(
                    color: _clinicGreenDark,
                    fontWeight: FontWeight.w800,
                    height: 1.35,
                  ),
                ),
                if (concern.trim().isNotEmpty) ...[
                  const SizedBox(height: 4),
                  Text(
                    concern.trim(),
                    style: const TextStyle(color: _mutedInk, height: 1.35),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _RecentAppointments extends StatelessWidget {
  const _RecentAppointments({
    required this.appointments,
    required this.onCancelAppointment,
  });

  final List<ClinicAppointment> appointments;
  final ValueChanged<ClinicAppointment> onCancelAppointment;

  @override
  Widget build(BuildContext context) {
    if (appointments.isEmpty) {
      return const _GlassPanel(
        child: Row(
          children: [
            Icon(Icons.event_note_rounded, color: _softPurple),
            SizedBox(width: 12),
            Expanded(
              child: Text(
                'No appointment requests yet.',
                style: TextStyle(color: _mutedInk, fontWeight: FontWeight.w700),
              ),
            ),
          ],
        ),
      );
    }

    return _GlassPanel(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Recent requests',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 12),
          for (final appointment in appointments.take(3))
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(Icons.check_circle_rounded, color: _clinicGreen),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${appointment.visitType.label} - ${appointment.slot.time}',
                          style: const TextStyle(fontWeight: FontWeight.w800),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          '${appointment.status.toUpperCase()} - ${_formatDateTime(appointment.requestedAt)}',
                          style: TextStyle(
                            color: appointment.status == 'pending' ? Colors.orange : (appointment.status == 'confirmed' ? _clinicGreen : _mutedInk),
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                          ),
                        ),
                        if (appointment.concern.isNotEmpty) ...[
                          const SizedBox(height: 4),
                          Text(
                            appointment.concern,
                            style: const TextStyle(color: _mutedInk),
                          ),
                        ],
                        if (appointment.clinicNote != null && appointment.clinicNote!.trim().isNotEmpty) ...[
                          const SizedBox(height: 8),
                          Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: const Color(0xFFF7F4FC),
                              borderRadius: BorderRadius.circular(6),
                              border: Border.all(color: const Color(0xFFE5DDF4)),
                            ),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Icon(Icons.info_outline_rounded, color: _softPurple, size: 18),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    'Admin Note: ${appointment.clinicNote}',
                                    style: const TextStyle(color: _mutedInk, height: 1.35, fontSize: 13, fontWeight: FontWeight.w500),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                        const SizedBox(height: 8),
                        if (appointment.status == 'pending')
                          OutlinedButton.icon(
                            onPressed: () => onCancelAppointment(appointment),
                            icon: const Icon(Icons.close_rounded),
                            label: const Text('Cancel Request'),
                            style: OutlinedButton.styleFrom(
                              foregroundColor: _clinicGreenDark,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class _IncidentLogPanel extends StatelessWidget {
  const _IncidentLogPanel({
    required this.selectedType,
    required this.urgency,
    required this.reports,
    required this.onTypeSelected,
    required this.onUrgencyChanged,
    required this.onLogIncident,
  });

  final IncidentTypeOption selectedType;
  final double urgency;
  final List<EmergencyReport> reports;
  final ValueChanged<IncidentTypeOption> onTypeSelected;
  final ValueChanged<double> onUrgencyChanged;
  final VoidCallback onLogIncident;

  @override
  Widget build(BuildContext context) {
    return _GlassPanel(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Incident log',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              for (final type in _incidentTypes)
                _IncidentTypeChip(
                  type: type,
                  isSelected: identical(type, selectedType),
                  onTap: () => onTypeSelected(type),
                ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              const Icon(Icons.priority_high_rounded, color: _softPurple),
              const SizedBox(width: 8),
              Expanded(
                child: Slider(
                  value: urgency,
                  min: 1,
                  max: 3,
                  divisions: 2,
                  label: _urgencyLabel(urgency.round()),
                  activeColor: _clinicGreen,
                  onChanged: onUrgencyChanged,
                ),
              ),
              Text(
                _urgencyLabel(urgency.round()),
                style: const TextStyle(
                  color: _clinicGreenDark,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              onPressed: onLogIncident,
              icon: const Icon(Icons.add_alert_rounded),
              label: const Text('Log Incident'),
              style: FilledButton.styleFrom(
                backgroundColor: _clinicGreen,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
            ),
          ),
          const SizedBox(height: 16),
          if (reports.isEmpty)
            const Text(
              'No incident logs yet.',
              style: TextStyle(color: _mutedInk, fontWeight: FontWeight.w700),
            )
          else ...[
            const Text(
              'Recent incident logs',
              style: TextStyle(fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 10),
            for (final report in reports.take(3))
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(report.type.icon, color: _softPurple),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        '${report.type.label} - ${_urgencyLabel(report.urgency)} - ${_formatDateTime(report.loggedAt)}',
                        style: const TextStyle(
                          color: _mutedInk,
                          fontWeight: FontWeight.w700,
                          height: 1.35,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ],
      ),
    );
  }
}

class _IncidentTypeChip extends StatelessWidget {
  const _IncidentTypeChip({
    required this.type,
    required this.isSelected,
    required this.onTap,
  });

  final IncidentTypeOption type;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: isSelected ? const Color(0xFFEAF7F0) : const Color(0xFFF7F4FC),
      borderRadius: BorderRadius.circular(8),
      child: InkWell(
        borderRadius: BorderRadius.circular(8),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: isSelected ? _clinicGreen : const Color(0xFFE5DDF4),
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                type.icon,
                color: isSelected ? _clinicGreen : _softPurple,
                size: 20,
              ),
              const SizedBox(width: 8),
              Text(
                type.label,
                style: const TextStyle(fontWeight: FontWeight.w800),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _EmergencyCard extends StatelessWidget {
  const _EmergencyCard({
    required this.contact,
    required this.onPressed,
  });

  final EmergencyContact contact;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return _GlassPanel(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              color: const Color(0xFFEAF7F0),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(contact.icon, color: _clinicGreen),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  contact.title,
                  style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 5),
                Text(
                  contact.detail,
                  style: const TextStyle(color: _mutedInk, height: 1.4),
                ),
                const SizedBox(height: 8),
                Text(
                  contact.contact,
                  style: const TextStyle(
                    color: _clinicGreenDark,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 12),
                Align(
                  alignment: Alignment.centerLeft,
                  child: FilledButton.icon(
                    onPressed: onPressed,
                    icon: const Icon(Icons.call_rounded),
                    label: const Text('Contact'),
                    style: FilledButton.styleFrom(
                      backgroundColor: _clinicGreen,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

String _formatDateTime(DateTime value) {
  final hour = value.hour % 12 == 0 ? 12 : value.hour % 12;
  final minute = value.minute.toString().padLeft(2, '0');
  final period = value.hour >= 12 ? 'PM' : 'AM';

  return '${value.month}/${value.day}/${value.year} $hour:$minute $period';
}

String _urgencyLabel(int urgency) {
  if (urgency <= 1) return 'Low';
  if (urgency == 2) return 'Medium';
  return 'High';
}


