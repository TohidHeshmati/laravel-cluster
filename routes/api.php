<?php

use Illuminate\Support\Facades\Route;
use App\Http\Controllers\DataEntryController;

Route::post('/save-data', [DataEntryController::class, 'store']);