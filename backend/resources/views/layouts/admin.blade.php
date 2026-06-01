<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>@yield('title', 'SLSU Wellness Admin')</title>
    
    <!-- Google Fonts -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&family=Outfit:wght@400;500;600;700;800;900&display=swap" rel="stylesheet">
    
    <!-- FontAwesome for icons -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    
    <style>
        :root {
            --clinic-green: #4FAE8A;
            --clinic-green-dark: #3D6F60;
            --clinic-green-light: #EAF7F0;
            --soft-purple: #8F78C9;
            --soft-purple-light: #F4F0FA;
            --ink: #24312D;
            --muted-ink: #65756F;
            --white-glass: rgba(255, 255, 255, 0.72);
            --border-glass: rgba(255, 255, 255, 0.92);
            --shadow-glass: 0 10px 30px rgba(106, 94, 138, 0.08);
            --radius: 12px;
            --transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
        }

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Inter', sans-serif;
            color: var(--ink);
            background: linear-gradient(135deg, #F2ECFA 0%, #EAF7F0 50%, #FFFFFF 100%);
            background-attachment: fixed;
            min-height: 100vh;
            display: flex;
        }

        h1, h2, h3, h4, h5, h6 {
            font-family: 'Outfit', sans-serif;
            font-weight: 700;
        }

        /* Sidebar Styling */
        .sidebar {
            width: 280px;
            background: var(--white-glass);
            backdrop-filter: blur(12px);
            -webkit-backdrop-filter: blur(12px);
            border-right: 1px solid var(--border-glass);
            padding: 24px;
            display: flex;
            flex-direction: column;
            height: 100vh;
            position: fixed;
            left: 0;
            top: 0;
            z-index: 100;
            box-shadow: var(--shadow-glass);
            transition: var(--transition);
        }

        .brand {
            display: flex;
            align-items: center;
            gap: 12px;
            margin-bottom: 36px;
            padding: 4px;
        }

        .brand-icon {
            width: 42px;
            height: 42px;
            background: var(--clinic-green-light);
            color: var(--clinic-green);
            border-radius: var(--radius);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 20px;
            box-shadow: 0 4px 10px rgba(79, 174, 138, 0.15);
        }

        .brand-name {
            font-size: 20px;
            font-weight: 800;
            color: var(--ink);
            line-height: 1.1;
        }

        .brand-subtitle {
            font-size: 11px;
            font-weight: 500;
            color: var(--muted-ink);
            text-transform: uppercase;
            letter-spacing: 1px;
        }

        .nav-menu {
            list-style: none;
            display: flex;
            flex-direction: column;
            gap: 8px;
            flex-grow: 1;
        }

        .nav-item a {
            display: flex;
            align-items: center;
            gap: 14px;
            padding: 12px 16px;
            color: var(--muted-ink);
            text-decoration: none;
            font-weight: 600;
            border-radius: var(--radius);
            transition: var(--transition);
        }

        .nav-item a:hover {
            color: var(--clinic-green-dark);
            background: var(--clinic-green-light);
            transform: translateX(4px);
        }

        .nav-item.active a {
            color: var(--clinic-green-dark);
            background: var(--clinic-green-light);
            border-left: 4px solid var(--clinic-green);
        }

        .nav-item a i {
            font-size: 18px;
            width: 24px;
            text-align: center;
        }

        .sidebar-footer {
            padding-top: 20px;
            border-top: 1px solid rgba(0, 0, 0, 0.05);
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .admin-avatar {
            width: 40px;
            height: 40px;
            border-radius: 50%;
            background: var(--soft-purple);
            color: white;
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: 700;
            box-shadow: 0 4px 10px rgba(143, 120, 201, 0.2);
        }

        .admin-info {
            display: flex;
            flex-direction: column;
        }

        .admin-name {
            font-size: 14px;
            font-weight: 700;
        }

        .admin-role {
            font-size: 12px;
            color: var(--muted-ink);
        }

        /* Main Content Layout */
        .main-container {
            flex-grow: 1;
            margin-left: 280px;
            padding: 40px;
            min-height: 100vh;
            display: flex;
            flex-direction: column;
            transition: var(--transition);
        }

        /* Mobile Header / Nav Trigger */
        .mobile-header {
            display: none;
            background: var(--white-glass);
            backdrop-filter: blur(12px);
            -webkit-backdrop-filter: blur(12px);
            border-bottom: 1px solid var(--border-glass);
            padding: 16px 24px;
            justify-content: space-between;
            align-items: center;
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            z-index: 101;
            box-shadow: var(--shadow-glass);
        }

        .menu-toggle {
            background: none;
            border: none;
            color: var(--ink);
            font-size: 24px;
            cursor: pointer;
        }

        /* Premium Glass Card Styles */
        .glass-panel {
            background: var(--white-glass);
            backdrop-filter: blur(12px);
            -webkit-backdrop-filter: blur(12px);
            border-radius: var(--radius);
            border: 1px solid var(--border-glass);
            box-shadow: var(--shadow-glass);
            padding: 24px;
            margin-bottom: 24px;
            transition: var(--transition);
        }

        .glass-panel:hover {
            box-shadow: 0 15px 35px rgba(106, 94, 138, 0.12);
        }

        /* Alert / Badge / Pills */
        .badge {
            display: inline-flex;
            align-items: center;
            gap: 6px;
            padding: 6px 12px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 700;
            text-transform: capitalize;
        }

        .badge-success {
            background-color: var(--clinic-green-light);
            color: var(--clinic-green-dark);
        }

        .badge-warning {
            background-color: #FEF3C7;
            color: #D97706;
        }

        .badge-danger {
            background-color: #FEE2E2;
            color: #DC2626;
        }

        .badge-info {
            background-color: var(--soft-purple-light);
            color: var(--soft-purple);
        }

        /* Notifications / Toast Messages */
        .toast-notification {
            position: fixed;
            bottom: 24px;
            right: 24px;
            background: var(--clinic-green-dark);
            color: white;
            padding: 16px 24px;
            border-radius: var(--radius);
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.15);
            display: flex;
            align-items: center;
            gap: 12px;
            z-index: 1000;
            animation: slideIn 0.3s ease-out;
        }

        @keyframes slideIn {
            from { transform: translateY(100px); opacity: 0; }
            to { transform: translateY(0); opacity: 1; }
        }

        /* Utilities */
        .text-muted {
            color: var(--muted-ink);
        }

        .flex-between {
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .gap-10 {
            display: flex;
            gap: 10px;
        }

        /* Responsive Layouts */
        @media (max-width: 992px) {
            .sidebar {
                transform: translateX(-100%);
            }
            .sidebar.open {
                transform: translateX(0);
            }
            .main-container {
                margin-left: 0;
                padding: 24px;
                padding-top: 88px;
            }
            .mobile-header {
                display: flex;
            }
        }
    </style>
    @yield('styles')
</head>
<body>

    <!-- Mobile Header -->
    <div class="mobile-header">
        <div class="brand" style="margin-bottom: 0;">
            <div class="brand-icon">
                <i class="fa-solid fa-spa"></i>
            </div>
            <div>
                <h1 class="brand-name">SLSU</h1>
                <span class="brand-subtitle">Wellness Admin</span>
            </div>
        </div>
        <button class="menu-toggle" id="menuToggle">
            <i class="fa-solid fa-bars"></i>
        </button>
    </div>

    <!-- Sidebar Navigation -->
    <div class="sidebar" id="sidebar">
        <div class="brand">
            <div class="brand-icon">
                <i class="fa-solid fa-spa"></i>
            </div>
            <div>
                <h1 class="brand-name">SLSU Hub</h1>
                <span class="brand-subtitle">Clinic Console</span>
            </div>
        </div>

        <ul class="nav-menu">
            <li class="nav-item {{ Route::is('admin.dashboard') ? 'active' : '' }}">
                <a href="{{ route('admin.dashboard') }}">
                    <i class="fa-solid fa-chart-line"></i>
                    Dashboard
                </a>
            </li>
            <li class="nav-item">
                <a href="{{ route('admin.users.students') }}" class="nav-link {{ request()->routeIs('admin.users.students') ? 'active' : '' }}">
                    <i class="fa-solid fa-user-graduate"></i> Student Users
                </a>
            </li>
            <li class="nav-item">
                <a href="{{ route('admin.users.admins') }}" class="nav-link {{ request()->routeIs('admin.users.admins') ? 'active' : '' }}">
                    <i class="fa-solid fa-user-shield"></i> Admin Users
                </a>
            </li>
            <li class="nav-item {{ Route::is('admin.stress') ? 'active' : '' }}">
                <a href="{{ route('admin.stress') }}">
                    <i class="fa-solid fa-heart-pulse"></i>
                    Stress Logs
                </a>
            </li>
            <li class="nav-item {{ Route::is('admin.appointments') ? 'active' : '' }}">
                <a href="{{ route('admin.appointments') }}">
                    <i class="fa-solid fa-calendar-check"></i>
                    Appointments
                </a>
            </li>
            <li class="nav-item {{ Route::is('admin.emergencies') ? 'active' : '' }}">
                <a href="{{ route('admin.emergencies') }}">
                    <i class="fa-solid fa-triangle-exclamation"></i>
                    Emergencies
                </a>
            </li>
        </ul>

        <div class="sidebar-footer" style="flex-direction: column; align-items: flex-start;">
            <div style="display: flex; align-items: center; gap: 12px; margin-bottom: 16px; width: 100%;">
                <div class="admin-avatar">
                    {{ strtoupper(substr(Auth::user()->name ?? 'A', 0, 1)) }}
                </div>
                <div class="admin-info" style="overflow: hidden;">
                    <span class="admin-name" style="white-space: nowrap; overflow: hidden; text-overflow: ellipsis;">{{ Auth::user()->name ?? 'Admin Console' }}</span>
                    <span class="admin-role">SLSU Clinic Staff</span>
                </div>
            </div>
            
            <form method="POST" action="{{ route('admin.logout') }}" style="width: 100%;">
                @csrf
                <button type="submit" style="width: 100%; background: #FEE2E2; color: #DC2626; border: none; padding: 10px; border-radius: 8px; font-weight: 600; cursor: pointer; display: flex; align-items: center; justify-content: center; gap: 8px; transition: background 0.2s;">
                    <i class="fa-solid fa-arrow-right-from-bracket"></i> Log Out
                </button>
            </form>
        </div>
    </div>

    <!-- Main Content Panel -->
    <div class="main-container">
        @yield('content')
    </div>

    <!-- Success Message Toast -->
    @if(session('success'))
        <div class="toast-notification" id="toast">
            <i class="fa-solid fa-circle-check"></i>
            <span>{{ session('success') }}</span>
        </div>
        <script>
            setTimeout(() => {
                const toast = document.getElementById('toast');
                if (toast) {
                    toast.style.transition = 'opacity 0.5s ease-out';
                    toast.style.opacity = '0';
                    setTimeout(() => toast.remove(), 500);
                }
            }, 4000);
        </script>
    @endif

    <script>
        // Toggle Sidebar on mobile viewports
        const menuToggle = document.getElementById('menuToggle');
        const sidebar = document.getElementById('sidebar');
        
        if (menuToggle && sidebar) {
            menuToggle.addEventListener('click', (e) => {
                sidebar.classList.toggle('open');
                e.stopPropagation();
            });

            // Close sidebar when clicking outside on mobile
            document.addEventListener('click', (e) => {
                if (window.innerWidth <= 992 && sidebar.classList.contains('open') && !sidebar.contains(e.target) && e.target !== menuToggle) {
                    sidebar.classList.remove('open');
                }
            });
        }
    </script>
    
    @yield('scripts')
</body>
</html>
