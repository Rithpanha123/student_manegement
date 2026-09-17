<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Room extends Model
{
    use HasFactory;

    protected $table = 'rooms';
    protected $primaryKey = 'room_id';
    public $timestamps = false;

    protected $fillable = [
        'building_id',
        'room_number',
        'capacity',
        'room_type',
    ];

    // Relationships
    public function building()
    {
        return $this->belongsTo(Building::class, 'building_id', 'building_id');
    }

    public function schedules()
    {
        return $this->hasMany(Schedule::class, 'room_id', 'room_id');
    }

    public function examVenues()
    {
        return $this->hasMany(ExamVenue::class, 'room_id', 'room_id');
    }
}