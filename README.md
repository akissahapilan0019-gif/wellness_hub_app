# SLSU Wellness Hub

SLSU Wellness Hub is a Flutter APK application connected to a Laravel backend. Students can register or sign in, log daily stress levels, request clinic appointments, report urgent wellness or safety concerns, and use simple self-care tools. Admin staff can use the web dashboard to monitor student wellness activity and manage appointment or emergency reports.

## APK File

The release APK is included here:

```text
screenshot and apk/app-release.apk
```

## Before Installing

The APK needs the Laravel backend API to be running. The current app build uses this API address by default:

```text
http://192.168.213.133:8000/api
```

For the app to work on a phone, the phone and the computer running the backend must usually be connected to the same Wi-Fi network. If your computer has a different LAN IP address, rebuild the APK with the correct API URL.

## Install the APK on Android

1. Copy or send `screenshot and apk/app-release.apk` to the Android phone.
2. Open the APK file on the phone.
3. If Android blocks the installation, enable installation from unknown apps for the file manager or browser you are using.
4. Tap Install.
5. Open SLSU Wellness Hub after installation.

## Start the Backend API

From the project folder, run the Laravel backend:

```powershell
cd backend
composer install
php artisan migrate
php artisan serve --host=0.0.0.0 --port=8000
```

To check if the API is running, open:

```text
http://YOUR_COMPUTER_IP:8000/api/health
```

Expected result:

```json
{
  "status": "ok",
  "service": "SLSU Wellness Hub API"
}
```

If you are testing on the same computer, `127.0.0.1` works in the browser. If you are using a real Android phone, use the computer's LAN IP address instead.

## Rebuild the APK With Your API URL

If your backend IP address is not `192.168.213.133`, rebuild the APK:

```powershell
flutter pub get
flutter build apk --release --dart-define=WELLNESS_API_BASE_URL=http://YOUR_COMPUTER_IP:8000/api
```

The new APK will be generated here:

```text
build/app/outputs/flutter-apk/app-release.apk
```

For an Android emulator, use:

```powershell
flutter run --dart-define=WELLNESS_API_BASE_URL=http://10.0.2.2:8000/api
```

## How to Use the APK

### 1. Create an Account

1. Open the app.
2. Tap Register here.
3. Enter your full name, email address, and password.
4. Optional: add Student ID, course or major, year level, contact number, and home address.
5. Tap Create Account.

After registration, the app opens the main Wellness Hub screen.

### 2. Sign In

1. Open the app.
2. Enter your email address and password.
3. Tap Sign In.

If login fails, check that the backend API is running and that the phone can reach the API URL.

### 3. Use the Home Tab

The Home tab lets students record their current stress level.

1. Move the stress slider to the level that matches how you feel.
2. Tap Save Check-in to submit the stress check-in.
3. Tap the burnout check action to get a quick recommendation.
4. Use the profile menu in the top-right corner to view your profile or log out.

### 4. Request a Clinic Appointment

Open the Appointments tab.

1. Choose a visit type:
   - General checkup
   - Stress consultation
   - First aid follow-up
2. Choose an available clinic time slot.
3. Add your concern or reason for the appointment if needed.
4. Tap Request Appointment.

Recent requests appear below the form. Pending requests can be canceled from the app. Admin notes and appointment status updates are shown when the backend has them.

### 5. Use Emergency Support

Open the Emergency tab.

1. View available emergency contacts such as Campus Clinic, Campus Security, and Mental Health Support.
2. Tap Contact to show the contact information.
3. To log an incident, choose the incident type:
   - Medical concern
   - Safety concern
   - Mental health concern
4. Select urgency: Low, Medium, or High.
5. Tap Log Incident.

Emergency reports are sent to the backend for admin monitoring.

### 6. Use the Toolkit

Open the Toolkit tab to use daily wellness tools.

You can mark wellness tasks such as drinking water, eating a meal, moving for 10 minutes, or taking a study break. You can also complete a breathing reset and open wellness resource tips.

### 7. Edit Your Profile

1. From the Home tab, tap the profile icon in the top-right corner.
2. Tap View Profile.
3. Tap the edit icon.
4. Update your personal information.
5. Tap the check icon to save.

## Admin Web Dashboard

Admins can manage the system from the Laravel web dashboard:

```text
http://YOUR_COMPUTER_IP:8000/admin
```

Admin features include:

- View dashboard totals for stress check-ins, appointments, and emergency reports.
- View registered students and admins.
- Review stress check-ins.
- Filter and update appointment status.
- Add clinic notes to appointments.
- Review and resolve emergency reports.

To create an admin account, open:

```text
http://YOUR_COMPUTER_IP:8000/admin/register
```

## Troubleshooting

- Cannot log in or register: Make sure the Laravel backend is running and the APK API URL points to the correct computer IP.
- API works on computer but not on phone: Connect both devices to the same Wi-Fi and allow port `8000` through the computer firewall.
- Android emulator cannot connect to `127.0.0.1`: Use `10.0.2.2` for the emulator.
- App says the Laravel server cannot be reached: Rebuild the APK with the correct `WELLNESS_API_BASE_URL`.
- Registration says email is already used: Sign in with that email or use another email address.

## Project Structure

```text
lib/                  Flutter APK source code
backend/              Laravel API and admin dashboard
screenshot and apk/   APK file and screenshots
database.sql          Database export
```

## Main API Routes

```text
POST /api/register
POST /api/login
GET  /api/user
PUT  /api/user
POST /api/stress-check-ins
GET  /api/appointments
POST /api/appointments
POST /api/emergency-reports
```
