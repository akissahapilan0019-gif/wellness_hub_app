<?php

namespace App\Http\Controllers;

use App\Models\AppointmentRequest;
use App\Models\EmergencyReport;
use App\Models\WellnessCheckIn;
use Illuminate\Http\Request;
use App\Models\User;

class WebAdminController extends Controller
{
    /**
     * Display the Students list.
     */
    public function students(Request $request)
    {
        $search = $request->input('search');
        
        $query = User::where('is_admin', false);
        if ($search) {
            $query->where(function($q) use ($search) {
                $q->where('name', 'like', '%' . $search . '%')
                  ->orWhere('student_id', 'like', '%' . $search . '%')
                  ->orWhere('email', 'like', '%' . $search . '%');
            });
        }
        
        $users = $query->latest()->paginate(15)->withQueryString();
        $viewType = 'students';
        
        return view('admin.users', compact('users', 'search', 'viewType'));
    }

    /**
     * Display the Admins list.
     */
    public function admins(Request $request)
    {
        $search = $request->input('search');
        
        $query = User::where('is_admin', true);
        if ($search) {
            $query->where(function($q) use ($search) {
                $q->where('name', 'like', '%' . $search . '%')
                  ->orWhere('email', 'like', '%' . $search . '%');
            });
        }
        
        $users = $query->latest()->paginate(15)->withQueryString();
        $viewType = 'admins';
        
        return view('admin.users', compact('users', 'search', 'viewType'));
    }

    /**
     * Display the Admin Dashboard with metrics and Chart data.
     */
    public function dashboard()
    {
        $totalCheckIns = WellnessCheckIn::count();
        $avgStress = WellnessCheckIn::avg('stress_level') ?? 0;
        
        $pendingAppointments = AppointmentRequest::where('status', 'pending')->count();
        $totalAppointments = AppointmentRequest::count();
        
        $openEmergencies = EmergencyReport::where('status', 'open')->count();
        $totalEmergencies = EmergencyReport::count();

        // Latest entries
        $latestCheckIns = WellnessCheckIn::latest()->take(5)->get();
        $latestPendingAppointments = AppointmentRequest::where('status', 'pending')->latest()->take(5)->get();
        $latestOpenEmergencies = EmergencyReport::where('status', 'open')->latest()->take(5)->get();

        // Chart Data: Stress Level Distribution (1 to 5)
        $stressDistribution = [1 => 0, 2 => 0, 3 => 0, 4 => 0, 5 => 0];
        $stressCounts = WellnessCheckIn::groupBy('stress_level')
            ->selectRaw('stress_level, count(*) as count')
            ->pluck('count', 'stress_level');
        foreach ($stressCounts as $level => $count) {
            if (isset($stressDistribution[$level])) {
                $stressDistribution[$level] = $count;
            }
        }

        // Chart Data: Visit Types
        $visitTypesData = AppointmentRequest::groupBy('visit_type')
            ->selectRaw('visit_type, count(*) as count')
            ->pluck('count', 'visit_type')
            ->toArray();

        return view('admin.dashboard', compact(
            'totalCheckIns',
            'avgStress',
            'pendingAppointments',
            'totalAppointments',
            'openEmergencies',
            'totalEmergencies',
            'latestCheckIns',
            'latestPendingAppointments',
            'latestOpenEmergencies',
            'stressDistribution',
            'visitTypesData'
        ));
    }

    /**
     * Display stress check-ins with optional student name search.
     */
    public function stress(Request $request)
    {
        $search = $request->input('search');
        
        $query = WellnessCheckIn::query();
        if ($search) {
            $query->where('student_name', 'like', '%' . $search . '%');
        }
        
        $checkIns = $query->latest()->paginate(15)->withQueryString();
        
        $stressDistribution = [1 => 0, 2 => 0, 3 => 0, 4 => 0, 5 => 0];
        $stressCounts = WellnessCheckIn::groupBy('stress_level')
            ->selectRaw('stress_level, count(*) as count')
            ->pluck('count', 'stress_level');
        foreach ($stressCounts as $level => $count) {
            if (isset($stressDistribution[$level])) {
                $stressDistribution[$level] = $count;
            }
        }

        return view('admin.stress', compact('checkIns', 'search', 'stressDistribution'));
    }

    /**
     * Display and filter appointments.
     */
    public function appointments(Request $request)
    {
        $status = $request->input('status');
        
        $query = AppointmentRequest::with('user');
        if ($status && in_array($status, ['pending', 'confirmed', 'completed', 'canceled'])) {
            $query->where('status', $status);
        }
        
        $appointments = $query->latest()->paginate(15)->withQueryString();
        
        // Count summaries for filters
        $counts = [
            'all' => AppointmentRequest::count(),
            'pending' => AppointmentRequest::where('status', 'pending')->count(),
            'confirmed' => AppointmentRequest::where('status', 'confirmed')->count(),
            'completed' => AppointmentRequest::where('status', 'completed')->count(),
            'canceled' => AppointmentRequest::where('status', 'canceled')->count(),
        ];

        return view('admin.appointments', compact('appointments', 'status', 'counts'));
    }

    /**
     * Update appointment status and notes.
     */
    public function updateAppointmentStatus(Request $request, AppointmentRequest $appointment)
    {
        $data = $request->validate([
            'status' => ['required', 'string', 'in:pending,confirmed,completed,canceled'],
            'clinic_note' => ['nullable', 'string', 'max:1500'],
        ]);

        $appointment->update([
            'status' => $data['status'],
            'clinic_note' => $data['clinic_note'] ?? $appointment->clinic_note,
        ]);

        return redirect()->back()->with('success', 'Appointment request updated successfully.');
    }

    /**
     * Display and filter emergency reports.
     */
    public function emergencies(Request $request)
    {
        $status = $request->input('status');
        
        $query = EmergencyReport::query();
        if ($status && in_array($status, ['open', 'resolved'])) {
            $query->where('status', $status);
        }
        
        $emergencies = $query->latest()->paginate(15)->withQueryString();
        
        $counts = [
            'all' => EmergencyReport::count(),
            'open' => EmergencyReport::where('status', 'open')->count(),
            'resolved' => EmergencyReport::where('status', 'resolved')->count(),
        ];

        return view('admin.emergencies', compact('emergencies', 'status', 'counts'));
    }

    /**
     * Update emergency status.
     */
    public function updateEmergencyStatus(Request $request, EmergencyReport $report)
    {
        $data = $request->validate([
            'status' => ['required', 'string', 'in:open,resolved'],
        ]);

        $report->update([
            'status' => $data['status'],
        ]);

        return redirect()->back()->with('success', 'Emergency report status updated successfully.');
    }
}
