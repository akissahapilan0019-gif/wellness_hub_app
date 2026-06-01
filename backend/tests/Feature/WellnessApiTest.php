<?php

namespace Tests\Feature;

use Illuminate\Foundation\Testing\RefreshDatabase;
use Tests\TestCase;

class WellnessApiTest extends TestCase
{
    use RefreshDatabase;

    public function test_health_endpoint_is_available(): void
    {
        $this->getJson('/api/health')
            ->assertOk()
            ->assertJsonPath('status', 'ok');
    }

    public function test_student_can_request_appointment(): void
    {
        $this->postJson('/api/appointments', [
            'student_name' => 'Student',
            'visit_type' => 'Stress consultation',
            'slot_time' => '10:30 AM',
            'slot_detail' => 'Clinic consultation',
            'concern' => 'Headache and academic stress',
            'stress_level' => 4,
        ])
            ->assertCreated()
            ->assertJsonPath('data.status', 'pending')
            ->assertJsonPath('data.visit_type', 'Stress consultation');

        $this->assertDatabaseHas('appointment_requests', [
            'visit_type' => 'Stress consultation',
            'status' => 'pending',
        ]);
    }

    public function test_collaboration_thread_stores_first_message(): void
    {
        $this->postJson('/api/collaboration/threads', [
            'title' => 'Need clinic follow-up',
            'category' => 'clinic',
            'priority' => 'high',
            'created_by' => 'Student',
            'message' => 'Can the clinic confirm my appointment?',
        ])
            ->assertCreated()
            ->assertJsonPath('data.title', 'Need clinic follow-up')
            ->assertJsonPath('data.messages.0.body', 'Can the clinic confirm my appointment?');

        $this->assertDatabaseHas('collaboration_threads', [
            'title' => 'Need clinic follow-up',
            'priority' => 'high',
        ]);
        $this->assertDatabaseHas('collaboration_messages', [
            'body' => 'Can the clinic confirm my appointment?',
            'sender_role' => 'student',
        ]);
    }
}
