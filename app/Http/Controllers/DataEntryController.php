<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Models\DataEntry; 

class DataEntryController extends Controller
{
    public function store(Request $request)
    {
        $validated = $request->validate(['argument' => 'required|string|max:255']);

        $entry = DataEntry::create([
            'payload' => $validated['argument']
        ]);

        return response()->json([
            'status' => 'success',
            'data'   => $entry
        ], 201);
    }

    public function index()
    {
        return response()->json([
            'status' => 'success',
            'data' => DataEntry::all()
        ]);
    }
}
