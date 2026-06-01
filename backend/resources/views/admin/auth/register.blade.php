<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Register Admin - SLSU Wellness</title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&family=Outfit:wght@600;700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    
    <style>
        :root {
            --clinic-green: #4FAE8A;
            --clinic-green-dark: #3D6F60;
            --clinic-green-light: #EAF7F0;
            --ink: #24312D;
            --muted-ink: #65756F;
            --white-glass: rgba(255, 255, 255, 0.72);
            --border-glass: rgba(255, 255, 255, 0.92);
            --shadow-glass: 0 10px 30px rgba(106, 94, 138, 0.08);
            --radius: 16px;
        }

        body {
            font-family: 'Inter', sans-serif;
            background: linear-gradient(135deg, #F2ECFA 0%, #EAF7F0 50%, #FFFFFF 100%);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0;
            color: var(--ink);
            padding: 20px;
        }

        .auth-container {
            width: 100%;
            max-width: 480px;
            padding: 40px;
            background: var(--white-glass);
            backdrop-filter: blur(16px);
            -webkit-backdrop-filter: blur(16px);
            border-radius: var(--radius);
            border: 1px solid var(--border-glass);
            box-shadow: var(--shadow-glass);
        }

        .auth-header {
            text-align: center;
            margin-bottom: 32px;
        }

        .brand-icon {
            width: 56px;
            height: 56px;
            background: var(--clinic-green-light);
            color: var(--clinic-green);
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 28px;
            margin: 0 auto 16px;
            box-shadow: 0 4px 10px rgba(79, 174, 138, 0.15);
        }

        h1 {
            font-family: 'Outfit', sans-serif;
            font-size: 28px;
            margin: 0 0 8px;
            color: var(--ink);
        }

        p {
            color: var(--muted-ink);
            margin: 0;
            font-size: 15px;
        }

        .form-group {
            margin-bottom: 18px;
        }

        .form-label {
            display: block;
            margin-bottom: 8px;
            font-weight: 600;
            font-size: 14px;
        }

        .input-wrapper {
            position: relative;
            display: flex;
            align-items: center;
        }

        .input-wrapper i {
            position: absolute;
            left: 16px;
            color: var(--muted-ink);
        }

        .form-control {
            width: 100%;
            padding: 12px 16px 12px 42px;
            border: 1px solid var(--border-glass);
            border-radius: 12px;
            background: rgba(255, 255, 255, 0.9);
            font-family: inherit;
            font-size: 15px;
            transition: all 0.3s ease;
            box-sizing: border-box;
            outline: none;
        }

        .form-control:focus {
            border-color: var(--clinic-green);
            box-shadow: 0 0 0 3px var(--clinic-green-light);
        }

        .btn-submit {
            width: 100%;
            padding: 14px;
            background: var(--clinic-green);
            color: white;
            border: none;
            border-radius: 12px;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            transition: background 0.3s ease, transform 0.1s ease;
            margin-top: 14px;
        }

        .btn-submit:hover {
            background: var(--clinic-green-dark);
        }

        .btn-submit:active {
            transform: scale(0.98);
        }

        .error-list {
            color: #DC2626;
            background: #FEE2E2;
            padding: 12px 12px 12px 32px;
            border-radius: 8px;
            margin-bottom: 20px;
            font-size: 14px;
            font-weight: 500;
        }

        .auth-footer {
            margin-top: 24px;
            text-align: center;
            font-size: 14px;
            color: var(--muted-ink);
        }

        .auth-footer a {
            color: var(--clinic-green);
            text-decoration: none;
            font-weight: 600;
        }

        .auth-footer a:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body>

    <div class="auth-container">
        <div class="auth-header">
            <div class="brand-icon">
                <i class="fa-solid fa-user-shield"></i>
            </div>
            <h1>Create Admin</h1>
            <p>Register a new clinic staff account</p>
        </div>

        @if($errors->any())
            <ul class="error-list">
                @foreach($errors->all() as $error)
                    <li>{{ $error }}</li>
                @endforeach
            </ul>
        @endif

        <form method="POST" action="{{ route('admin.register') }}">
            @csrf
            
            <div class="form-group">
                <label class="form-label">Full Name</label>
                <div class="input-wrapper">
                    <i class="fa-regular fa-user"></i>
                    <input type="text" name="name" class="form-control" value="{{ old('name') }}" required autofocus placeholder="Nurse Jane Doe">
                </div>
            </div>

            <div class="form-group">
                <label class="form-label">Email Address</label>
                <div class="input-wrapper">
                    <i class="fa-regular fa-envelope"></i>
                    <input type="email" name="email" class="form-control" value="{{ old('email') }}" required placeholder="jane.doe@slsu.edu.ph">
                </div>
            </div>

            <div class="form-group">
                <label class="form-label">Password</label>
                <div class="input-wrapper">
                    <i class="fa-solid fa-lock"></i>
                    <input type="password" name="password" class="form-control" required placeholder="Min. 8 characters">
                </div>
            </div>

            <div class="form-group">
                <label class="form-label">Confirm Password</label>
                <div class="input-wrapper">
                    <i class="fa-solid fa-lock"></i>
                    <input type="password" name="password_confirmation" class="form-control" required placeholder="Type password again">
                </div>
            </div>

            <button type="submit" class="btn-submit">Register Admin</button>
        </form>

        <div class="auth-footer">
            Already have an account? <a href="{{ route('admin.login') }}">Log in</a>
        </div>
    </div>

</body>
</html>
