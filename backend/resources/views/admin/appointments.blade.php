@extends('layouts.admin')

@section('title', 'SLSU Wellness - Manage Appointments')

@section('styles')
<style>
    .filter-pills {
        display: flex;
        flex-wrap: wrap;
        gap: 10px;
        margin-bottom: 24px;
    }

    .filter-pill {
        display: flex;
        align-items: center;
        gap: 8px;
        padding: 10px 18px;
        border-radius: 20px;
        font-size: 14px;
        font-weight: 700;
        text-decoration: none;
        color: var(--muted-ink);
        background: var(--white-glass);
        border: 1px solid var(--border-glass);
        transition: var(--transition);
        box-shadow: var(--shadow-glass);
    }

    .filter-pill:hover {
        transform: translateY(-2px);
        color: var(--ink);
    }

    .filter-pill.active {
        background: var(--clinic-green);
        color: white;
        border-color: var(--clinic-green);
    }

    .filter-pill .count {
        background: rgba(0,0,0,0.08);
        padding: 2px 8px;
        border-radius: 10px;
        font-size: 11px;
    }

    .filter-pill.active .count {
        background: rgba(255,255,255,0.25);
    }

    .appointment-card {
        background: var(--white-glass);
        backdrop-filter: blur(12px);
        border: 1px solid var(--border-glass);
        border-radius: var(--radius);
        padding: 24px;
        margin-bottom: 20px;
        box-shadow: var(--shadow-glass);
        display: flex;
        flex-direction: column;
        gap: 16px;
        transition: var(--transition);
    }

    .appointment-card:hover {
        box-shadow: 0 12px 25px rgba(106, 94, 138, 0.1);
    }

    .appointment-header {
        display: flex;
        justify-content: space-between;
        align-items: flex-start;
        border-bottom: 1px solid rgba(0,0,0,0.05);
        padding-bottom: 12px;
    }

    .student-details h3 {
        font-size: 18px;
        margin-bottom: 4px;
    }

    .appointment-info-grid {
        display: grid;
        grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
        gap: 16px;
    }

    .info-item {
        display: flex;
        flex-direction: column;
        gap: 4px;
    }

    .info-label {
        font-size: 12px;
        color: var(--muted-ink);
        text-transform: uppercase;
        font-weight: 700;
        letter-spacing: 0.5px;
    }

    .info-value {
        font-size: 15px;
        font-weight: 600;
    }

    .concern-box {
        background: rgba(0,0,0,0.02);
        border-left: 3px solid var(--soft-purple);
        padding: 12px 16px;
        border-radius: 0 var(--radius) var(--radius) 0;
        font-size: 14px;
        line-height: 1.45;
    }

    .notes-form {
        display: flex;
        flex-direction: column;
        gap: 10px;
        background: var(--soft-purple-light);
        padding: 16px;
        border-radius: var(--radius);
        border: 1px dashed var(--soft-purple);
    }

    .textarea-notes {
        width: 100%;
        min-height: 80px;
        padding: 10px;
        border-radius: 8px;
        border: 1px solid rgba(0,0,0,0.1);
        font-family: inherit;
        font-size: 13.5px;
        outline: none;
        resize: vertical;
    }

    .textarea-notes:focus {
        border-color: var(--soft-purple);
    }

    .action-btn-row {
        display: flex;
        justify-content: flex-end;
        gap: 10px;
        margin-top: 10px;
    }

    .btn-action-submit {
        padding: 8px 16px;
        border-radius: 8px;
        border: none;
        font-weight: 700;
        cursor: pointer;
        display: flex;
        align-items: center;
        gap: 8px;
        font-size: 13px;
        transition: var(--transition);
    }

    .btn-confirm {
        background-color: var(--clinic-green);
        color: white;
    }

    .btn-confirm:hover {
        background-color: var(--clinic-green-dark);
    }

    .btn-complete {
        background-color: #3182CE;
        color: white;
    }

    .btn-complete:hover {
        background-color: #2B6CB0;
    }

    .btn-cancel {
        background-color: #E53E3E;
        color: white;
    }

    .btn-cancel:hover {
        background-color: #C53030;
    }

    .btn-save-note {
        background-color: var(--muted-ink);
        color: white;
    }

    .btn-save-note:hover {
        background-color: var(--ink);
    }
</style>
@endsection

@section('content')

    <!-- Page Title -->
    <div style="margin-bottom: 28px;">
        <h1 style="font-size: 28px; margin-bottom: 4px;">Appointment Requests</h1>
        <p class="text-muted">Review schedules, allocate slots, and write triage comments for students</p>
    </div>

    <!-- Filter Pills -->
    <div class="filter-pills">
        <a href="{{ route('admin.appointments') }}" class="filter-pill {{ !$status ? 'active' : '' }}">
            All Requests <span class="count">{{ $counts['all'] }}</span>
        </a>
        <a href="{{ route('admin.appointments', ['status' => 'pending']) }}" class="filter-pill {{ $status == 'pending' ? 'active' : '' }}">
            Pending <span class="count">{{ $counts['pending'] }}</span>
        </a>
        <a href="{{ route('admin.appointments', ['status' => 'confirmed']) }}" class="filter-pill {{ $status == 'confirmed' ? 'active' : '' }}">
            Confirmed <span class="count">{{ $counts['confirmed'] }}</span>
        </a>
        <a href="{{ route('admin.appointments', ['status' => 'completed']) }}" class="filter-pill {{ $status == 'completed' ? 'active' : '' }}">
            Completed <span class="count">{{ $counts['completed'] }}</span>
        </a>
        <a href="{{ route('admin.appointments', ['status' => 'canceled']) }}" class="filter-pill {{ $status == 'canceled' ? 'active' : '' }}">
            Canceled <span class="count">{{ $counts['canceled'] }}</span>
        </a>
    </div>

    <!-- Appointments list -->
    @if($appointments->isEmpty())
        <div class="glass-panel" style="text-align: center; padding: 60px 0;">
            <i class="fa-solid fa-calendar-xmark" style="font-size: 48px; color: var(--muted-ink); margin-bottom: 16px; opacity: 0.5;"></i>
            <h3 class="text-muted">No appointments found</h3>
            <p class="text-muted" style="margin-top: 4px;">Students will request appointments through the SLSU Wellness mobile app.</p>
        </div>
    @else
        @foreach($appointments as $appt)
            <div class="appointment-card">
                
                <!-- Card Header -->
                <div class="appointment-header">
                    <div class="student-details">
                        <h3>{{ $appt->user ? $appt->user->name : $appt->student_name }}</h3>
                        <div style="font-size: 13px; color: var(--muted-ink); margin-top: 4px; display: flex; gap: 12px; flex-wrap: wrap;">
                            @if($appt->user)
                                <span><i class="fa-solid fa-graduation-cap" style="margin-right: 4px; color: var(--clinic-green);"></i>{{ $appt->user->course ?? 'N/A' }} {{ $appt->user->year_level ? '(Year '.$appt->user->year_level.')' : '' }}</span>
                                <span><i class="fa-solid fa-phone" style="margin-right: 4px; color: var(--soft-purple);"></i>{{ $appt->user->contact_number ?? 'N/A' }}</span>
                                <span><i class="fa-solid fa-envelope" style="margin-right: 4px; color: var(--soft-purple);"></i>{{ $appt->user->email }}</span>
                            @else
                                <span>Guest User</span>
                            @endif
                        </div>
                        <div class="text-muted" style="font-size: 12px; margin-top: 8px;">Requested {{ $appt->created_at->format('M d, Y \a\t h:i A') }} ({{ $appt->created_at->diffForHumans() }})</div>
                    </div>
                    <div>
                        <span class="badge @if($appt->status == 'pending') badge-warning @elseif($appt->status == 'confirmed') badge-info @elseif($appt->status == 'completed') badge-success @else badge-danger @endif" style="font-size: 13px; padding: 6px 14px;">
                            <i class="fa-solid @if($appt->status == 'pending') fa-clock @elseif($appt->status == 'confirmed') fa-circle-check @elseif($appt->status == 'completed') fa-circle-play @else fa-circle-xmark @endif"></i>
                            {{ $appt->status }}
                        </span>
                    </div>
                </div>

                <!-- Info Grid -->
                <div class="appointment-info-grid">
                    <div class="info-item">
                        <span class="info-label">Visit Type</span>
                        <span class="info-value"><i class="fa-solid fa-notes-medical" style="color: var(--clinic-green); margin-right: 8px;"></i>{{ $appt->visit_type }}</span>
                    </div>
                    <div class="info-item">
                        <span class="info-label">Reserved Slot</span>
                        <span class="info-value"><i class="fa-solid fa-clock" style="color: var(--soft-purple); margin-right: 8px;"></i>{{ $appt->slot_time }}</span>
                    </div>
                    @if($appt->slot_detail)
                        <div class="info-item">
                            <span class="info-label">Slot Details</span>
                            <span class="info-value">{{ $appt->slot_detail }}</span>
                        </div>
                    @endif
                    <div class="info-item">
                        <span class="info-label">Logged Stress</span>
                        <span class="info-value">
                            Level {{ $appt->stress_level ?? '—' }} 
                            @if($appt->stress_level)
                                @if($appt->stress_level <= 2) 😊 @elseif($appt->stress_level <= 3) 😐 @else ⚠️ @endif
                            @endif
                        </span>
                    </div>
                </div>

                <!-- Student Concern -->
                @if($appt->concern)
                    <div class="concern-box">
                        <strong>Student concern:</strong> {{ $appt->concern }}
                    </div>
                @endif

                <!-- Clinic Admin Notes & Status Updates -->
                <div class="notes-form">
                    <form action="{{ route('admin.appointments.update', $appt->id) }}" method="POST" id="form-{{ $appt->id }}">
                        @csrf
                        <div style="display: flex; flex-direction: column; gap: 6px;">
                            <label class="info-label" style="color: var(--soft-purple-dark);">Clinic Consultation & Action Notes</label>
                            <textarea name="clinic_note" class="textarea-notes" placeholder="Enter follow-up guidance, checkup outcome, recommended action, or cancellation details here... This note is synchronized with the student's mobile application.">{{ $appt->clinic_note }}</textarea>
                        </div>
                        
                        <!-- Status Actions buttons -->
                        <div class="action-btn-row">
                            @if($appt->status == 'pending')
                                <button type="submit" name="status" value="confirmed" class="btn-action-submit btn-confirm">
                                    <i class="fa-solid fa-circle-check"></i> Confirm Appointment
                                </button>
                                <button type="submit" name="status" value="canceled" class="btn-action-submit btn-cancel">
                                    <i class="fa-solid fa-ban"></i> Cancel Request
                                </button>
                            @elseif($appt->status == 'confirmed')
                                <button type="submit" name="status" value="completed" class="btn-action-submit btn-complete">
                                    <i class="fa-solid fa-circle-check"></i> Complete Consultation
                                </button>
                                <button type="submit" name="status" value="canceled" class="btn-action-submit btn-cancel">
                                    <i class="fa-solid fa-ban"></i> Cancel Booking
                                </button>
                            @else
                                <!-- Completed/Canceled: Allow just saving the note edits -->
                                <button type="submit" name="status" value="{{ $appt->status }}" class="btn-action-submit btn-save-note">
                                    <i class="fa-solid fa-floppy-disk"></i> Update Triage Note
                                </button>
                            @endif
                        </div>
                    </form>
                </div>

            </div>
        @endforeach

        <!-- Pagination -->
        <div style="display: flex; justify-content: center; margin-top: 24px;">
            {{ $appointments->links() }}
        </div>
    @endif

@endsection
