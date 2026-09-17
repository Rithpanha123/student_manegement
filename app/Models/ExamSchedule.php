<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class ExamSchedule extends Model
{
    use HasFactory;

    protected $table = 'exam_schedules';
    protected $primaryKey = 'exam_schedule_id';
    public $timestamps = false;

    protected $fillable = [
        'class_id',
        'exam_type',
        'course_id',
        'exam_date',
        'start_time',
        'end_time',
    ];

    protected $casts = [
        'exam_date' => 'date',
    ];

    // Relationships
    public function classes()
    {
        return $this->belongsTo(Classes::class, 'class_id', 'class_id');
    }

    public function course()
    {
        return $this->belongsTo(Course::class, 'course_id', 'course_id');
    }

    public function examVenues()
    {
        return $this->hasMany(ExamVenue::class, 'exam_schedule_id', 'exam_schedule_id');
    }

    public function examAttendances()
    {
        return $this->hasMany(ExamAttendance::class, 'exam_schedule_id', 'exam_schedule_id');
    }
}