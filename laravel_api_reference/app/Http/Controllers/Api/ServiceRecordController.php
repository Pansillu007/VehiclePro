<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\Vehicle;
use App\Models\ServiceRecord;
use Illuminate\Http\Request;

class ServiceRecordController extends Controller
{
    public function index(Request $request, Vehicle $vehicle)
    {
        if ($vehicle->user_id !== $request->user()->id) {
            return response()->json(['message' => 'Unauthorized'], 403);
        }

        $services = $vehicle->serviceRecords()->orderBy('date', 'desc')->get();
        return response()->json(['data' => $services]);
    }

    public function store(Request $request, Vehicle $vehicle)
    {
        if ($vehicle->user_id !== $request->user()->id) {
            return response()->json(['message' => 'Unauthorized'], 403);
        }

        $validated = $request->validate([
            'service_type' => 'required|string',
            'date' => 'required|date',
            'cost' => 'required|numeric|min:0',
            'description' => 'required|string'
        ]);

        $service = $vehicle->serviceRecords()->create($validated);
        
        $vehicle->update(['mileage' => $request->mileage_at_service ?? $vehicle->mileage]);

        return response()->json(['data' => $service], 201);
    }
}
