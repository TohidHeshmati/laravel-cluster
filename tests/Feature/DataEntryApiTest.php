<?php

namespace Tests\Feature;

use Illuminate\Foundation\Testing\RefreshDatabase;
use Tests\TestCase;

class DataEntryApiTest extends TestCase
{
    use RefreshDatabase; // This resets the DB for each test

    public function test_api_can_save_data(): void
    {
        $response = $this->postJson('/api/save-data', [
            'argument' => 'Integration Test Payload'
        ]);

        $response->assertStatus(201)
                 ->assertJsonPath('status', 'success');

        $this->assertDatabaseHas('data_entries', [
            'payload' => 'Integration Test Payload'
        ]);
    }
}