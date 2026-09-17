<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class ExamVenue extends Model
{
    use HasFactory;

    protected $table = 'exam_venues';
    protected $primaryKey = 'exam_venue_id';
    public $timestamps = false;

    protected $fillable = [
        'exam_schedule_id',
        'room_id',
        'proctor_id',
    ];

    // Relationships
    public function examSchedule()
    {
        return $this->belongsTo(ExamSchedule::class, 'exam_schedule_id', 'exam_schedule_id');
    }

    public function room()
    {
        return $this->belongsTo(Room::class, 'room_id', 'room_id');
    }

    public function proctor()
    {
        return $this->belongsTo(Instructor::class, 'proctor_id', 'instructor_id');
    }
}