@extends('layouts.admin')

@section('title', 'SLSU Wellness - Emergency Reports')

@section('styles')
<style>
    .emergency-filter {
        display: flex;
        gap: 12px;
        margin-bottom: 24px;
    }

    .emergency-grid {
        display: grid;
        grid-template-columns: 1fr;
        gap: 20px;
    }

    .emergency-panel-card {
        background: var(--white-glass);
        backdrop-filter: blur(12px);
        border: 1px solid var(--border-glass);
        border-radius: var(--radius);
        padding: 24px;
        box-shadow: var(--shadow-glass);
        display: flex;
        gap: 20px;
        transition: var(--transition);
        position: relative;
    }

    .emergency-panel-card.status-open {
        border-left: 6px solid #DC2626;
        animation: glowRed 2s infinite alternate;
    }

    .emergency-panel-card.status-resolved {
        border-left: 6px solid var(--clinic-green);
        opacity: 0.85;
    }

    @keyframes glowRed {
        0% { box-shadow: 0 10px 30px rgba(220, 38, 38, 0.05); }
        100% { box-shadow: 0 10px 30px rgba(220, 38, 38, 0.18); }
    }

    .emergency-icon-container {
        width: 56px;
        height: 56px;
        border-radius: 50%;
        display: flex;
        align-items: center;
        justify-content: center;
        font-size: 24px;
        flex-shrink: 0;
    }

    .icon-open-urgent {
        background-color: #FEE2E2;
        color: #DC2626;
        animation: flashIcon 1s step-end infinite;
    }

    @keyframes flashIcon {
        50% { opacity: 0.5; }
    }

    .icon-resolved {
        background-color: var(--clinic-green-light);
        color: var(--clinic-green-dark);
    }

    .emergency-body {
        flex-grow: 1;
        display: flex;
        flex-direction: column;
        gap: 12px;
    }

    .emergency-meta-row {
        display: flex;
        justify-content: space-between;
        align-items: flex-start;
        flex-wrap: wrap;
        gap: 8px;
    }

    .emergency-headline {
        font-size: 20px;
        font-weight: 800;
        display: flex;
        align-items: center;
        gap: 10px;
    }

    .location-banner {
        background: #F7FAFC;
        border: 1px solid #EDF2F7;
        padding: 8px 12px;
        border-radius: 6px;
        font-size: 13.5px;
        font-weight: 600;
        display: inline-flex;
        align-items: center;
        gap: 8px;
    }

    .details-paragraph {
        font-size: 14px;
        line-height: 1.5;
        color: #4A5568;
        background: rgba(0,0,0,0.01);
        padding: 12px;
        border-radius: 6px;
        border: 1px solid rgba(0,0,0,0.02);
    }

    .action-panel {
        display: flex;
        justify-content: flex-end;
        align-items: center;
        gap: 10px;
        margin-top: 10px;
        border-top: 1px solid rgba(0,0,0,0.05);
        padding-top: 12px;
    }

    .filter-btn {
        padding: 8px 16px;
        border-radius: 20px;
        font-size: 13.5px;
        font-weight: 700;
        color: var(--muted-ink);
        background: var(--white-glass);
        border: 1px solid var(--border-glass);
        text-decoration: none;
        transition: var(--transition);
    }

    .filter-btn:hover {
        background: var(--clinic-green-light);
        color: var(--clinic-green-dark);
    }

    .filter-btn.active {
        background: var(--clinic-green);
        color: white;
        border-color: var(--clinic-green);
    }

    .urgency-indicator-tag {
        font-size: 12px;
        font-weight: 800;
        padding: 4px 10px;
        border-radius: 20px;
        display: inline-flex;
        align-items: center;
        gap: 6px;
    }

    .urgency-high {
        background-color: #FEE2E2;
        color: #DC2626;
        border: 1px solid #FEB2B2;
    }

    .urgency-medium {
        background-color: #FEF3C7;
        color: #D97706;
        border: 1px solid #FDE68A;
    }

    .urgency-low {
        background-color: #E6FFFA;
        color: #047481;
        border: 1px solid #B2F5EA;
    }
</style>
@endsection

@section('content')

    <!-- Page Title -->
    <div style="margin-bottom: 28px;">
        <h1 style="font-size: 28px; margin-bottom: 4px;">Emergency & Safety Reports</h1>
        <p class="text-muted">Real-time alerts sent by students requiring immediate clinic or security attention</p>
    </div>

    <!-- Top Filter Row -->
    <div class="emergency-filter">
        <a href="{{ route('admin.emergencies') }}" class="filter-btn {{ !$status ? 'active' : '' }}">
            All Incident Logs ({{ $counts['all'] }})
        </a>
        <a href="{{ route('admin.emergencies', ['status' => 'open']) }}" class="filter-btn {{ $status == 'open' ? 'active' : '' }}">
            Active Alerts ({{ $counts['open'] }})
        </a>
        <a href="{{ route('admin.emergencies', ['status' => 'resolved']) }}" class="filter-btn {{ $status == 'resolved' ? 'active' : '' }}">
            Resolved Logs ({{ $counts['resolved'] }})
        </a>
    </div>

    <!-- Emergencies Grid -->
    <div class="emergency-grid">
        @if($emergencies->isEmpty())
            <div class="glass-panel" style="text-align: center; padding: 60px 0;">
                <i class="fa-solid fa-shield-heart" style="font-size: 56px; color: var(--clinic-green); margin-bottom: 16px; opacity: 0.6;"></i>
                <h3 class="text-muted">No emergency alerts found</h3>
                <p class="text-muted" style="margin-top: 4px;">There are no active or recorded reports in this category.</p>
            </div>
        @else
            @foreach($emergencies as $report)
                <div class="emergency-panel-card @if($report->status == 'open') status-open @else status-resolved @endif">
                    
                    <!-- Icon Indicator -->
                    <div class="emergency-icon-container @if($report->status == 'open') icon-open-urgent @else icon-resolved @endif">
                        <i class="fa-solid @if($report->status == 'open') fa-triangle-exclamation @else fa-shield-check @endif"></i>
                    </div>

                    <!-- Body -->
                    <div class="emergency-body">
                        
                        <!-- Top Meta -->
                        <div class="emergency-meta-row">
                            <div>
                                <div class="emergency-headline">
                                    {{ $report->incident_type }}
                                    <span class="urgency-indicator-tag @if($report->urgency == 3) urgency-high @elseif($report->urgency == 2) urgency-medium @else urgency-low @endif">
                                        @if($report->urgency == 3) Urgent (High) @elseif($report->urgency == 2) Medium Priority @else Low Priority @endif
                                    </span>
                                </div>
                                <div class="text-muted" style="font-size: 13px; margin-top: 4px;">
                                    Reported by <strong>{{ $report->student_name }}</strong> &bull; {{ $report->created_at->format('F d, Y \a\t h:i A') }} ({{ $report->created_at->diffForHumans() }})
                                </div>
                            </div>
                            <div>
                                <span class="badge @if($report->status == 'open') badge-danger @else badge-success @endif">
                                    {{ $report->status }}
                                </span>
                            </div>
                        </div>

                        <!-- Location banner -->
                        @if($report->location)
                            <div>
                                <div class="location-banner">
                                    <i class="fa-solid fa-location-dot" style="color: #DC2626;"></i>
                                    <span><strong>Location:</strong> {{ $report->location }}</span>
                                </div>
                            </div>
                        @endif

                        <!-- Details -->
                        @if($report->details)
                            <div class="details-paragraph">
                                <strong>Incident Details:</strong><br>
                                {{ $report->details }}
                            </div>
                        @endif

                        <!-- Action footer -->
                        <div class="action-panel">
                            @if($report->status == 'open')
                                <form action="{{ route('admin.emergencies.update', $report->id) }}" method="POST" style="margin: 0;">
                                    @csrf
                                    <input type="hidden" name="status" value="resolved">
                                    <button type="submit" class="btn-action-submit btn-confirm" style="font-size: 12.5px; padding: 8px 18px;">
                                        <i class="fa-solid fa-clipboard-check"></i> Mark as Resolved
                                    </button>
                                </form>
                            @else
                                <span class="text-muted" style="font-size: 13px; font-weight: 600; display: flex; align-items: center; gap: 6px;">
                                    <i class="fa-solid fa-circle-check" style="color: var(--clinic-green);"></i> Resolved and logged.
                                </span>
                            @endif
                        </div>

                    </div>
                </div>
            @endforeach

            <!-- Pagination -->
            <div style="display: flex; justify-content: center; margin-top: 24px;">
                {{ $emergencies->links() }}
            </div>
        @endif
    </div>

@endsection
