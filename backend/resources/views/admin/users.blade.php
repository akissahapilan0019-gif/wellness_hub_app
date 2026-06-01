@extends('layouts.admin')

@section('title', 'Users & Students - SLSU Wellness Admin')

@section('styles')
<style>
    .page-header {
        display: flex;
        justify-content: space-between;
        align-items: flex-end;
        margin-bottom: 24px;
        padding-bottom: 16px;
        border-bottom: 1px solid var(--border-glass);
    }
    
    .page-header h2 {
        margin-bottom: 4px;
        color: var(--ink);
    }
    
    .page-header p {
        color: var(--muted-ink);
        font-size: 14px;
        margin: 0;
    }

    .search-form {
        display: flex;
        gap: 8px;
    }
    
    .search-input {
        padding: 10px 16px;
        border: 1px solid rgba(0,0,0,0.08);
        border-radius: var(--radius);
        background: var(--white-glass);
        outline: none;
        font-family: inherit;
        font-size: 14px;
        width: 260px;
        transition: all 0.2s;
    }
    
    .search-input:focus {
        border-color: var(--clinic-green);
        box-shadow: 0 0 0 3px var(--clinic-green-light);
    }
    
    .btn-search {
        background: var(--clinic-green);
        color: white;
        border: none;
        border-radius: var(--radius);
        padding: 10px 20px;
        cursor: pointer;
        font-weight: 600;
        font-family: inherit;
        display: flex;
        align-items: center;
        gap: 8px;
        transition: all 0.2s;
    }
    
    .btn-search:hover {
        background: var(--clinic-green-dark);
        transform: translateY(-1px);
    }

    .table-container {
        overflow-x: auto;
        border-radius: var(--radius);
    }

    .data-table {
        width: 100%;
        border-collapse: collapse;
        text-align: left;
    }
    
    .data-table th {
        padding: 16px 20px;
        font-weight: 600;
        color: var(--muted-ink);
        background: rgba(0,0,0,0.02);
        border-bottom: 2px solid rgba(0,0,0,0.05);
        font-size: 13px;
        text-transform: uppercase;
        letter-spacing: 0.5px;
        white-space: nowrap;
    }
    
    .data-table td {
        padding: 16px 20px;
        border-bottom: 1px solid rgba(0,0,0,0.03);
        vertical-align: middle;
        transition: background 0.2s;
    }
    
    .data-table tbody tr:hover td {
        background: rgba(255, 255, 255, 0.4);
    }

    .pagination-container {
        padding: 20px;
        border-top: 1px solid rgba(0,0,0,0.05);
    }
</style>
@endsection

@section('content')
    <div class="page-header">
        <div>
            <h2><i class="fa-solid fa-users" style="color: var(--clinic-green); margin-right: 12px;"></i> {{ $viewType === 'admins' ? 'Admin Users' : 'Student Users' }}</h2>
            <p>Manage all registered {{ $viewType === 'admins' ? 'clinic staff' : 'students' }}</p>
        </div>
        
        <form method="GET" action="{{ $viewType === 'admins' ? route('admin.users.admins') : route('admin.users.students') }}" class="search-form">
            <input type="text" name="search" value="{{ $search }}" placeholder="Search name or email..." class="search-input">
            <button type="submit" class="btn-search">
                <i class="fa-solid fa-search"></i> Search
            </button>
        </form>
    </div>

    <div class="glass-panel" style="padding: 0;">
        <div class="table-container">
            <table class="data-table">
                <thead>
                    <tr>
                        @if($viewType === 'students')
                        <th>Student ID</th>
                        @endif
                        <th>Name & Email</th>
                        @if($viewType === 'students')
                        <th>Course & Year</th>
                        <th>Contact / Address</th>
                        @endif
                        <th>Registered</th>
                    </tr>
                </thead>
                <tbody>
                    @forelse($users as $user)
                    <tr>
                        @if($viewType === 'students')
                        <td>
                            <span class="badge" style="background: rgba(0,0,0,0.05); color: var(--ink);">{{ $user->student_id ?? 'N/A' }}</span>
                        </td>
                        @endif
                        <td>
                            <div style="font-weight: 600; color: var(--ink); font-size: 15px;">{{ $user->name }}</div>
                            <div style="font-size: 13px; color: var(--muted-ink); margin-top: 4px;">{{ $user->email }}</div>
                        </td>
                        @if($viewType === 'students')
                        <td>
                            <div style="font-weight: 500;">{{ $user->course ?? 'N/A' }}</div>
                            <div style="font-size: 13px; color: var(--muted-ink); margin-top: 4px;">
                                {{ $user->year_level ? 'Year ' . $user->year_level : '' }}
                            </div>
                        </td>
                        <td>
                            <div style="font-weight: 500;">{{ $user->contact_number ?? 'N/A' }}</div>
                            <div style="font-size: 13px; color: var(--muted-ink); margin-top: 4px; max-width: 200px; white-space: nowrap; overflow: hidden; text-overflow: ellipsis;" title="{{ $user->address }}">
                                {{ $user->address ?? 'N/A' }}
                            </div>
                        </td>
                        @endif
                        <td>
                            <div style="font-size: 14px; font-weight: 500; color: var(--muted-ink);">
                                {{ $user->created_at->format('M d, Y') }}
                            </div>
                        </td>
                    </tr>
                    @empty
                    <tr>
                        <td colspan="{{ $viewType === 'admins' ? 3 : 5 }}" class="text-center" style="padding: 60px 40px; color: var(--muted-ink); text-align: center;">
                            <i class="fa-regular fa-folder-open" style="font-size: 48px; margin-bottom: 16px; color: #cbd5e1; display: block;"></i>
                            <div style="font-size: 16px; font-weight: 500;">No {{ $viewType === 'admins' ? 'admins' : 'students' }} found.</div>
                        </td>
                    </tr>
                    @endforelse
                </tbody>
            </table>
        </div>
        
        <div class="pagination-container">
            {{ $users->links() }}
        </div>
    </div>
@endsection
