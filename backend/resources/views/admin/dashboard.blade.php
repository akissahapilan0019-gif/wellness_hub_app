@extends('layouts.admin')

@section('title', 'SLSU Wellness Hub - Admin Dashboard')

@section('styles')
<style>
    .metrics-grid {
        display: grid;
        grid-template-columns: repeat(auto-fit, minmax(240px, 1fr));
        gap: 20px;
        margin-bottom: 30px;
    }

    .metric-card {
        background: var(--white-glass);
        backdrop-filter: blur(12px);
        border: 1px solid var(--border-glass);
        border-radius: var(--radius);
        padding: 24px;
        box-shadow: var(--shadow-glass);
        display: flex;
        align-items: center;
        gap: 20px;
        transition: var(--transition);
        position: relative;
        overflow: hidden;
    }

    .metric-card::before {
        content: '';
        position: absolute;
        width: 100px;
        height: 100px;
        background: rgba(255, 255, 255, 0.15);
        border-radius: 50%;
        top: -20px;
        right: -20px;
        transition: var(--transition);
    }

    .metric-card:hover {
        transform: translateY(-5px);
        box-shadow: 0 15px 30px rgba(106, 94, 138, 0.12);
    }

    .metric-icon {
        width: 60px;
        height: 60px;
        border-radius: var(--radius);
        display: flex;
        align-items: center;
        justify-content: center;
        font-size: 24px;
    }

    .icon-green {
        background-color: var(--clinic-green-light);
        color: var(--clinic-green);
    }

    .icon-purple {
        background-color: var(--soft-purple-light);
        color: var(--soft-purple);
    }

    .icon-red {
        background-color: #FEE2E2;
        color: #DC2626;
    }

    .icon-yellow {
        background-color: #FEF3C7;
        color: #D97706;
    }

    .metric-details h3 {
        font-size: 14px;
        color: var(--muted-ink);
        text-transform: uppercase;
        letter-spacing: 0.5px;
        margin-bottom: 4px;
    }

    .metric-number {
        font-size: 28px;
        font-weight: 800;
        font-family: 'Outfit', sans-serif;
    }

    .charts-container {
        display: grid;
        grid-template-columns: repeat(auto-fit, minmax(450px, 1fr));
        gap: 24px;
        margin-bottom: 30px;
    }

    @media (max-width: 576px) {
        .charts-container {
            grid-template-columns: 1fr;
        }
    }

    .chart-panel {
        height: 360px;
        position: relative;
    }

    .dashboard-sections {
        display: grid;
        grid-template-columns: 2fr 1fr;
        gap: 24px;
    }

    @media (max-width: 992px) {
        .dashboard-sections {
            grid-template-columns: 1fr;
        }
    }

    .section-title {
        font-size: 18px;
        font-weight: 800;
        margin-bottom: 18px;
        display: flex;
        align-items: center;
        justify-content: space-between;
    }

    .section-title a {
        font-size: 13px;
        color: var(--clinic-green);
        text-decoration: none;
        font-weight: 600;
        transition: var(--transition);
    }

    .section-title a:hover {
        color: var(--clinic-green-dark);
        text-decoration: underline;
    }

    /* Emergency Alert Cards */
    .emergency-alert {
        background: #FFF5F5;
        border: 1px solid #FEB2B2;
        border-radius: var(--radius);
        padding: 16px;
        margin-bottom: 12px;
        display: flex;
        gap: 16px;
        align-items: flex-start;
        position: relative;
        animation: pulseAlert 2s infinite alternate;
    }

    @keyframes pulseAlert {
        0% { box-shadow: 0 0 0 0px rgba(220, 38, 38, 0.2); }
        100% { box-shadow: 0 0 0 8px rgba(220, 38, 38, 0.05); }
    }

    .alert-icon-wrapper {
        background: #FEE2E2;
        color: #DC2626;
        width: 44px;
        height: 44px;
        border-radius: 50%;
        display: flex;
        align-items: center;
        justify-content: center;
        font-size: 20px;
        flex-shrink: 0;
    }

    .alert-content {
        flex-grow: 1;
    }

    .alert-header {
        display: flex;
        justify-content: space-between;
        margin-bottom: 6px;
    }

    .alert-title {
        font-weight: 700;
        font-size: 15px;
    }

    .alert-meta {
        font-size: 12px;
        color: var(--muted-ink);
    }

    .alert-body {
        font-size: 13px;
        color: #4A5568;
        line-height: 1.4;
        margin-bottom: 10px;
    }

    /* Table styles */
    .table-responsive {
        width: 100%;
        overflow-x: auto;
    }

    .admin-table {
        width: 100%;
        border-collapse: collapse;
        text-align: left;
    }

    .admin-table th {
        padding: 12px 16px;
        border-bottom: 2px solid rgba(0, 0, 0, 0.05);
        color: var(--muted-ink);
        font-weight: 700;
        font-size: 13px;
        text-transform: uppercase;
        letter-spacing: 0.5px;
    }

    .admin-table td {
        padding: 14px 16px;
        border-bottom: 1px solid rgba(0, 0, 0, 0.03);
        font-size: 14px;
    }

    .admin-table tr:last-child td {
        border-bottom: none;
    }

    /* Actions form in Dashboard */
    .inline-action-form {
        display: flex;
        gap: 6px;
    }

    .btn-action {
        padding: 6px 12px;
        border-radius: 6px;
        border: none;
        cursor: pointer;
        font-weight: 700;
        font-size: 12px;
        transition: var(--transition);
        display: flex;
        align-items: center;
        gap: 6px;
    }

    .btn-action-success {
        background-color: var(--clinic-green-light);
        color: var(--clinic-green-dark);
    }

    .btn-action-success:hover {
        background-color: var(--clinic-green);
        color: white;
    }

    .btn-action-danger {
        background-color: #FEE2E2;
        color: #DC2626;
    }

    .btn-action-danger:hover {
        background-color: #DC2626;
        color: white;
    }
</style>
@section('content')

    <!-- Page Title -->
    <div style="margin-bottom: 28px;">
        <h1 style="font-size: 28px; margin-bottom: 4px;">Wellness Command Center</h1>
        <p class="text-muted">SLSU Campus Wellbeing Dashboard</p>
    </div>

    <!-- Summary Metrics -->
    <div class="metrics-grid">
        <div class="metric-card">
            <div class="metric-icon icon-green">
                <i class="fa-solid fa-heart-pulse"></i>
            </div>
            <div class="metric-details">
                <h3>Avg Stress Level</h3>
                <div class="metric-number" style="display: flex; align-items: center; gap: 8px;">
                    {{ number_format($avgStress, 1) }} / 5
                    <span style="font-size: 20px;">
                        @if($avgStress <= 2.0) 😊 
                        @elseif($avgStress <= 3.5) 😐 
                        @else ⚠️ 
                        @endif
                    </span>
                </div>
            </div>
        </div>
        
        <div class="metric-card">
            <div class="metric-icon icon-purple">
                <i class="fa-solid fa-calendar-check"></i>
            </div>
            <div class="metric-details">
                <h3>Pending Visits</h3>
                <div class="metric-number">{{ $pendingAppointments }}</div>
            </div>
        </div>
        
        <div class="metric-card">
            <div class="metric-icon @if($openEmergencies > 0) icon-red @else icon-yellow @endif">
                <i class="fa-solid fa-triangle-exclamation"></i>
            </div>
            <div class="metric-details">
                <h3>Active Emergencies</h3>
                <div class="metric-number">{{ $openEmergencies }}</div>
            </div>
        </div>
        
        <div class="metric-card">
            <div class="metric-icon icon-green">
                <i class="fa-solid fa-user-check"></i>
            </div>
            <div class="metric-details">
                <h3>Wellness Logs</h3>
                <div class="metric-number">{{ $totalCheckIns }}</div>
            </div>
        </div>
    </div>

    <!-- Charts Panel -->
    <div class="charts-container">
        <div class="glass-panel chart-panel">
            <h3 style="margin-bottom: 16px;"><i class="fa-solid fa-chart-bar text-muted" style="margin-right: 8px;"></i>Stress Level Distribution</h3>
            <canvas id="stressChart"></canvas>
        </div>
        <div class="glass-panel chart-panel">
            <h3 style="margin-bottom: 16px;"><i class="fa-solid fa-chart-pie text-muted" style="margin-right: 8px;"></i>Appointment Types</h3>
            <canvas id="appointmentsChart"></canvas>
        </div>
    </div>

    <!-- Bottom Dashboard Sections -->
    <div class="dashboard-sections">
        
        <!-- Left Side: Appointments -->
        <div>
            <!-- Pending Appointments -->
            <div class="glass-panel">
                <div class="section-title">
                    <span><i class="fa-solid fa-clock-rotate-left" style="margin-right: 8px; color: var(--soft-purple);"></i>Pending Appointments</span>
                    <a href="{{ route('admin.appointments') }}">View all ({{ $totalAppointments }})</a>
                </div>

                @if($latestPendingAppointments->isEmpty())
                    <div style="text-align: center; padding: 20px 0;" class="text-muted">
                        <i class="fa-solid fa-calendar-check" style="font-size: 28px; margin-bottom: 10px; display: block; opacity: 0.5;"></i>
                        No pending appointment requests.
                    </div>
                @else
                    <div class="table-responsive">
                        <table class="admin-table">
                            <thead>
                                <tr>
                                    <th>Student</th>
                                    <th>Type</th>
                                    <th>Requested Slot</th>
                                    <th>Concern</th>
                                    <th>Actions</th>
                                </tr>
                            </thead>
                            <tbody>
                                @foreach($latestPendingAppointments as $appointment)
                                    <tr>
                                        <td style="font-weight: 700;">{{ $appointment->student_name }}</td>
                                        <td>{{ $appointment->visit_type }}</td>
                                        <td>
                                            <div style="font-weight: 600;">{{ $appointment->slot_time }}</div>
                                            <div class="text-muted" style="font-size: 11px;">{{ $appointment->slot_detail }}</div>
                                        </td>
                                        <td style="max-width: 250px; overflow: hidden; text-overflow: ellipsis; white-space: nowrap;">
                                            {{ $appointment->concern ?? 'No notes provided' }}
                                        </td>
                                        <td>
                                            <form action="{{ route('admin.appointments.update', $appointment->id) }}" method="POST" class="inline-action-form">
                                                @csrf
                                                <input type="hidden" name="status" value="confirmed">
                                                <button type="submit" class="btn-action btn-action-success" title="Confirm Appointment">
                                                    <i class="fa-solid fa-circle-check"></i> Confirm
                                                </button>
                                            </form>
                                        </td>
                                    </tr>
                                @endforeach
                            </tbody>
                        </table>
                    </div>
                @endif
            </div>

        </div>

        <!-- Right Side: Emergency alerts & Stress check-ins -->
        <div>
            <!-- Active Emergencies -->
            <div class="glass-panel" style="padding-bottom: 12px;">
                <div class="section-title">
                    <span><i class="fa-solid fa-bell-slash" style="margin-right: 8px; color: #DC2626;"></i>Urgent Alerts</span>
                    <a href="{{ route('admin.emergencies') }}">View History</a>
                </div>

                @if($latestOpenEmergencies->isEmpty())
                    <div style="background: #F0FDF4; border: 1px solid #BBF7D0; border-radius: var(--radius); padding: 16px; display: flex; align-items: center; gap: 12px; color: var(--clinic-green-dark);">
                        <i class="fa-solid fa-shield-halved" style="font-size: 20px;"></i>
                        <div>
                            <div style="font-weight: 700;">All Clear</div>
                            <div style="font-size: 12px;">No unresolved emergencies.</div>
                        </div>
                    </div>
                @else
                    @foreach($latestOpenEmergencies as $emergency)
                        <div class="emergency-alert">
                            <div class="alert-icon-wrapper">
                                <i class="fa-solid fa-triangle-exclamation"></i>
                            </div>
                            <div class="alert-content">
                                <div class="alert-header">
                                    <span class="alert-title">{{ $emergency->incident_type }}</span>
                                    <span class="alert-meta">{{ $emergency->created_at->diffForHumans() }}</span>
                                </div>
                                <div class="alert-body">
                                    <strong>Student:</strong> {{ $emergency->student_name }}<br>
                                    @if($emergency->location)<strong>Location:</strong> {{ $emergency->location }}<br>@endif
                                    <strong>Details:</strong> {{ $emergency->details ?? 'No details provided' }}
                                </div>
                                <div style="display: flex; gap: 6px; justify-content: flex-end;">
                                    <span class="badge @if($emergency->urgency == 3) badge-danger @elseif($emergency->urgency == 2) badge-warning @else badge-success @endif" style="font-size: 10px; padding: 4px 8px;">
                                        @if($emergency->urgency == 3) Urgent (High) @elseif($emergency->urgency == 2) Urgency (Med) @else Urgency (Low) @endif
                                    </span>
                                    
                                    <form action="{{ route('admin.emergencies.update', $emergency->id) }}" method="POST" style="margin: 0;">
                                        @csrf
                                        <input type="hidden" name="status" value="resolved">
                                        <button type="submit" class="btn-action btn-action-success" style="padding: 4px 8px; font-size: 10px;">
                                            Resolve
                                        </button>
                                    </form>
                                </div>
                            </div>
                        </div>
                    @endforeach
                @endif
            </div>

            <!-- Recent Stress logs -->
            <div class="glass-panel">
                <div class="section-title">
                    <span><i class="fa-solid fa-chart-line" style="margin-right: 8px; color: var(--clinic-green);"></i>Stress Trend</span>
                    <a href="{{ route('admin.stress') }}">See logs</a>
                </div>

                @if($latestCheckIns->isEmpty())
                    <p class="text-muted" style="text-align: center;">No student check-ins logged.</p>
                @else
                    <div style="display: flex; flex-direction: column; gap: 12px;">
                        @foreach($latestCheckIns as $checkIn)
                            <div style="display: flex; justify-content: space-between; align-items: center; border-bottom: 1px solid rgba(0,0,0,0.03); padding-bottom: 8px;">
                                <div>
                                    <div style="font-weight: 700; font-size: 14px;">{{ $checkIn->student_name }}</div>
                                    <div class="text-muted" style="font-size: 11px;">{{ $checkIn->created_at->format('M d, H:i') }}</div>
                                </div>
                                <div style="display: flex; align-items: center; gap: 8px;">
                                    <span style="font-size: 12px; font-weight: 700; color: var(--muted-ink);">Level {{ $checkIn->stress_level }}</span>
                                    <span style="font-size: 18px;">
                                        @if($checkIn->stress_level <= 1) 😁
                                        @elseif($checkIn->stress_level <= 2) 🙂
                                        @elseif($checkIn->stress_level <= 3) 😐
                                        @elseif($checkIn->stress_level <= 4) 😟
                                        @else 😫
                                        @endif
                                    </span>
                                </div>
                            </div>
                        @endforeach
                    </div>
                @endif
            </div>
        </div>

    </div>

@endsection

@section('scripts')
<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
<script>
    // Stress distribution chart
    const stressCtx = document.getElementById('stressChart').getContext('2d');
    const stressDistribution = @json($stressDistribution);
    
    new Chart(stressCtx, {
        type: 'bar',
        data: {
            labels: ['Level 1', 'Level 2', 'Level 3', 'Level 4', 'Level 5'],
            datasets: [{
                label: 'Check-ins',
                data: Object.values(stressDistribution),
                backgroundColor: [
                    '#4FAE8A', // green
                    '#7FC2A9', // light green
                    '#FFD56B', // yellow
                    '#B4A2DB', // light purple
                    '#8F78C9'  // dark purple
                ],
                borderRadius: 6,
                borderWidth: 0
            }]
        },
        options: {
            responsive: true,
            maintainAspectRatio: false,
            plugins: {
                legend: { display: false }
            },
            scales: {
                y: {
                    beginAtZero: true,
                    ticks: { precision: 0 }
                }
            }
        }
    });

    // Appointment types doughnut chart
    const apptsCtx = document.getElementById('appointmentsChart').getContext('2d');
    const visitTypesRaw = @json($visitTypesData);
    
    const visitLabels = Object.keys(visitTypesRaw);
    const visitValues = Object.values(visitTypesRaw);

    if (visitLabels.length === 0) {
        // Fallback placeholder data if none exist
        new Chart(apptsCtx, {
            type: 'doughnut',
            data: {
                labels: ['No Appointments'],
                datasets: [{
                    data: [1],
                    backgroundColor: ['#E2E8F0']
                }]
            },
            options: {
                responsive: true,
                maintainAspectRatio: false,
                plugins: {
                    legend: { position: 'bottom' }
                }
            }
        });
    } else {
        new Chart(apptsCtx, {
            type: 'doughnut',
            data: {
                labels: visitLabels,
                datasets: [{
                    data: visitValues,
                    backgroundColor: [
                        '#4FAE8A', // green
                        '#8F78C9', // purple
                        '#FF9F43', // orange
                        '#4A90E2', // blue
                    ],
                    borderWidth: 2,
                    borderColor: '#ffffff'
                }]
            },
            options: {
                responsive: true,
                maintainAspectRatio: false,
                plugins: {
                    legend: { position: 'bottom' }
                }
            }
        });
    }
</script>
@endsection
