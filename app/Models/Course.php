<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Course extends Model
{
    use HasFactory;

    protected $table = 'courses';
    protected $primaryKey = 'course_id';
    public $timestamps = false;

    protected $fillable = [
        'course_code',
        'course_name',
        'credits',
        'major_id',
        'department_id',
        'description',
        'created_at',
        'created_by',
    ];

    protected $casts = [
        'created_at' => 'datetime',
    ];

    // Relationships
    public function major()
    {
        return $this->belongsTo(Major::class, 'major_id', 'major_id');
    }

    public function department()
    {
        return $this->belongsTo(Department::class, 'department_id', 'department_id');
    }

    public function studentCourses()
    {
        return $this->hasMany(StudentCourse::class, 'course_id', 'course_id');
    }

    public function studentAttendances()
    {
        return $this->hasMany(StudentAttendance::class, 'course_id', 'course_id');
    }

    public function examSchedules()
    {
        return $this->hasMany(ExamSchedule::class, 'course_id', 'course_id');
    }

    public function studentScores()
    {
        return $this->hasMany(StudentScore::class, 'course_id', 'course_id');
    }

    public function transferCredits()
    {
        return $this->hasMany(TransferCredit::class, 'mapped_course_id', 'course_id');
    }

    public function createdBy()
    {
        return $this->belongsTo(User::class, 'created_by', 'user_id');
    }
}