<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class ExamAttendance extends Model
{
    use HasFactory;

    protected $table = 'exam_attendance';
    protected $primaryKey = 'exam_attendance_id';
    public $timestamps = false;

    protected $fillable = [
        'exam_schedule_id',
        'student_id',
        'is_present',
    ];

    protected $casts = [
        'is_present' => 'boolean',
    ];

    // Relationships
    public function examSchedule()
    {
        return $this->belongsTo(ExamSchedule::class, 'exam_schedule_id', 'exam_schedule_id');
    }

    public function student()
    {
        return $this->belongsTo(UniversityStudent::class, 'student_id', 'student_id');
    }
}