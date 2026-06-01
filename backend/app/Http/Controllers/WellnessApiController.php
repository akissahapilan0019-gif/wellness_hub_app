<?php

namespace App\Http\Controllers;

use App\Models\AppointmentRequest;
use App\Models\EmergencyReport;
use App\Models\WellnessCheckIn;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;

class WellnessApiController extends Controller
{
    public function health(): JsonResponse
    {
        return response()->json([
            'status' => 'ok',
            'service' => 'SLSU Wellness Hub API',
        ]);
    }

    public function stressIndex(): JsonResponse
    {
        return response()->json([
            'data' => WellnessCheckIn::latest()->take(25)->get(),
        ]);
    }

    public function stressStore(Request $request): JsonResponse
    {
        $data = $request->validate([
            'student_name' => ['nullable', 'string', 'max:120'],
            'stress_level' => ['required', 'integer', 'min:1', 'max:5'],
            'note' => ['nullable', 'string', 'max:1000'],
        ]);

        $checkIn = WellnessCheckIn::create([
            'student_name' => $data['student_name'] ?? 'Student',
            'stress_level' => $data['stress_level'],
            'note' => $data['note'] ?? null,
        ]);

        return response()->json(['data' => $checkIn], 201);
    }

    public function appointmentIndex(Request $request): JsonResponse
    {
        return response()->json([
            'data' => AppointmentRequest::where('user_id', $request->user()->id)->latest()->take(25)->get(),
        ]);
    }

    public function appointmentStore(Request $request): JsonResponse
    {
        $data = $request->validate([
            'student_name' => ['nullable', 'string', 'max:120'],
            'visit_type' => ['required', 'string', 'max:120'],
            'slot_time' => ['required', 'string', 'max:40'],
            'slot_detail' => ['nullable', 'string', 'max:120'],
            'concern' => ['nullable', 'string', 'max:1500'],
            'stress_level' => ['nullable', 'integer', 'min:1', 'max:5'],
        ]);

        $appointment = AppointmentRequest::create([
            'user_id' => $request->user()->id,
            'student_name' => $request->user()->name ?? $data['student_name'] ?? 'Student',
            'visit_type' => $data['visit_type'],
            'slot_time' => $data['slot_time'],
            'slot_detail' => $data['slot_detail'] ?? null,
            'concern' => $data['concern'] ?? null,
            'stress_level' => $data['stress_level'] ?? null,
            'status' => 'pending',
        ]);

        return response()->json(['data' => $appointment], 201);
    }

    public function appointmentStatus(
        Request $request,
        AppointmentRequest $appointment
    ): JsonResponse {
        $data = $request->validate([
            'status' => ['required', 'string', 'in:pending,confirmed,canceled,completed'],
            'clinic_note' => ['nullable', 'string', 'max:1500'],
        ]);

        $appointment->update([
            'status' => $data['status'],
            'clinic_note' => $data['clinic_note'] ?? $appointment->clinic_note,
        ]);

        return response()->json(['data' => $appointment->refresh()]);
    }

    public function emergencyIndex(): JsonResponse
    {
        return response()->json([
            'data' => EmergencyReport::latest()->take(25)->get(),
        ]);
    }

    public function emergencyStore(Request $request): JsonResponse
    {
        $data = $request->validate([
            'student_name' => ['nullable', 'string', 'max:120'],
            'incident_type' => ['required', 'string', 'max:120'],
            'urgency' => ['required', 'integer', 'min:1', 'max:3'],
            'location' => ['nullable', 'string', 'max:180'],
            'details' => ['nullable', 'string', 'max:1500'],
        ]);

        $report = EmergencyReport::create([
            'student_name' => $data['student_name'] ?? 'Student',
            'incident_type' => $data['incident_type'],
            'urgency' => $data['urgency'],
            'location' => $data['location'] ?? null,
            'details' => $data['details'] ?? null,
            'status' => 'open',
        ]);

        return response()->json(['data' => $report], 201);
    }
}
