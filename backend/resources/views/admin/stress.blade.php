@extends('layouts.admin')

@section('title', 'SLSU Wellness - Student Stress Logs')

@section('styles')
<style>
    .stress-summary-cards {
        display: grid;
        grid-template-columns: repeat(auto-fit, minmax(180px, 1fr));
        gap: 15px;
        margin-bottom: 24px;
    }
    
    .stress-stat-card {
        background: var(--white-glass);
        border: 1px solid var(--border-glass);
        border-radius: var(--radius);
        padding: 16px;
        text-align: center;
        box-shadow: var(--shadow-glass);
        transition: var(--transition);
    }
    
    .stress-stat-card:hover {
        transform: translateY(-3px);
    }

    .stress-emoji {
        font-size: 28px;
        margin-bottom: 6px;
        display: block;
    }
    
    .stress-count-num {
        font-size: 24px;
        font-weight: 800;
        color: var(--ink);
    }
    
    .stress-label {
        font-size: 12px;
        color: var(--muted-ink);
        font-weight: 600;
    }

    .search-panel {
        display: flex;
        gap: 12px;
        margin-bottom: 24px;
    }

    .search-input {
        flex-grow: 1;
        padding: 12px 16px;
        border-radius: var(--radius);
        border: 1px solid rgba(0,0,0,0.1);
        background: var(--white-glass);
        font-size: 14px;
        outline: none;
        transition: var(--transition);
    }

    .search-input:focus {
        border-color: var(--clinic-green);
        box-shadow: 0 0 0 3px rgba(79, 174, 138, 0.15);
    }

    .btn-search {
        background: var(--clinic-green);
        color: white;
        border: none;
        padding: 12px 24px;
        border-radius: var(--radius);
        cursor: pointer;
        font-weight: 700;
        transition: var(--transition);
        display: flex;
        align-items: center;
        gap: 8px;
    }

    .btn-search:hover {
        background: var(--clinic-green-dark);
    }

    .btn-reset {
        background: rgba(0,0,0,0.05);
        color: var(--ink);
        border: none;
        padding: 12px 20px;
        border-radius: var(--radius);
        cursor: pointer;
        font-weight: 700;
        text-decoration: none;
        transition: var(--transition);
        display: inline-flex;
        align-items: center;
    }

    .btn-reset:hover {
        background: rgba(0,0,0,0.1);
    }

    /* Pagination styling override */
    .pagination-wrapper {
        margin-top: 24px;
        display: flex;
        justify-content: center;
    }
    .pagination-wrapper nav svg {
        width: 16px;
        height: 16px;
    }
    .pagination-wrapper nav .relative {
        z-index: 0;
    }
</style>
@endsection

@section('content')

    <!-- Page Title -->
    <div style="margin-bottom: 28px;">
        <h1 style="font-size: 28px; margin-bottom: 4px;">Student Stress Logs</h1>
        <p class="text-muted">Monitor and filter emotional check-ins submitted via the mobile app</p>
    </div>

    <!-- Stress Statistics -->
    <div class="stress-summary-cards">
        <div class="stress-stat-card">
            <span class="stress-emoji">😁</span>
            <div class="stress-count-num">{{ $stressDistribution[1] }}</div>
            <div class="stress-label">Level 1 (Steady)</div>
        </div>
        <div class="stress-stat-card">
            <span class="stress-emoji">🙂</span>
            <div class="stress-count-num">{{ $stressDistribution[2] }}</div>
            <div class="stress-label">Level 2 (Good)</div>
        </div>
        <div class="stress-stat-card">
            <span class="stress-emoji">😐</span>
            <div class="stress-count-num">{{ $stressDistribution[3] }}</div>
            <div class="stress-label">Level 3 (Mild)</div>
        </div>
        <div class="stress-stat-card">
            <span class="stress-emoji">😟</span>
            <div class="stress-count-num">{{ $stressDistribution[4] }}</div>
            <div class="stress-label">Level 4 (High)</div>
        </div>
        <div class="stress-stat-card">
            <span class="stress-emoji">😫</span>
            <div class="stress-count-num">{{ $stressDistribution[5] }}</div>
            <div class="stress-label">Level 5 (Severe)</div>
        </div>
    </div>

    <!-- Search Form -->
    <form action="{{ route('admin.stress') }}" method="GET" class="search-panel">
        <input type="text" name="search" class="search-input" placeholder="Search by student name..." value="{{ $search }}">
        <button type="submit" class="btn-search">
            <i class="fa-solid fa-magnifying-glass"></i> Search
        </button>
        @if($search)
            <a href="{{ route('admin.stress') }}" class="btn-reset">Reset</a>
        @endif
    </form>

    <!-- Stress Logs Table -->
    <div class="glass-panel">
        @if($checkIns->isEmpty())
            <div style="text-align: center; padding: 40px 0;" class="text-muted">
                <i class="fa-solid fa-face-smile" style="font-size: 42px; margin-bottom: 12px; display: block; opacity: 0.5;"></i>
                No stress check-ins found matching your request.
            </div>
        @else
            <div class="table-responsive">
                <table class="admin-table">
                    <thead>
                        <tr>
                            <th style="width: 80px;">Log ID</th>
                            <th>Student</th>
                            <th>Stress Level</th>
                            <th>Student Note</th>
                            <th>Logged At</th>
                        </tr>
                    </thead>
                    <tbody>
                        @foreach($checkIns as $log)
                            <tr>
                                <td class="text-muted">#{{ $log->id }}</td>
                                <td style="font-weight: 700;">{{ $log->student_name }}</td>
                                <td>
                                    <div style="display: flex; align-items: center; gap: 8px;">
                                        <span class="badge @if($log->stress_level >= 4) badge-danger @elseif($log->stress_level >= 3) badge-warning @else badge-success @endif">
                                            Level {{ $log->stress_level }}
                                        </span>
                                        <span style="font-size: 18px;">
                                            @if($log->stress_level <= 1) 😁
                                            @elseif($log->stress_level == 2) 🙂
                                            @elseif($log->stress_level == 3) 😐
                                            @elseif($log->stress_level == 4) 😟
                                            @else 😫
                                            @endif
                                        </span>
                                    </div>
                                </td>
                                <td style="max-width: 350px;">
                                    {{ $log->note ?? '—' }}
                                </td>
                                <td>
                                    {{ $log->created_at->format('F d, Y') }}
                                    <div class="text-muted" style="font-size: 11px;">{{ $log->created_at->format('h:i A') }} ({{ $log->created_at->diffForHumans() }})</div>
                                </td>
                            </tr>
                        @endforeach
                    </tbody>
                </table>
            </div>

            <!-- Custom Styled Pagination -->
            <div class="pagination-wrapper">
                {{ $checkIns->links() }}
            </div>
        @endif
    </div>

@endsection
