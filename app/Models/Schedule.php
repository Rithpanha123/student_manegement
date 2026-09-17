<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Schedule extends Model
{
    use HasFactory;

    protected $table = 'schedules';
    protected $primaryKey = 'schedule_id';
    public $timestamps = false;

    protected $fillable = [
        'class_id',
        'room_id',
        'day_of_week',
        'start_time',
        'end_time',
    ];

    // Relationships
    public function classes()
    {
        return $this->belongsTo(Classes::class, 'class_id', 'class_id');
    }

    public function room()
    {
        return $this->belongsTo(Room::class, 'room_id', 'room_id');
    }
}