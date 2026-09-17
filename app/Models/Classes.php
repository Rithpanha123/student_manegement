<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Classes extends Model
{
    use HasFactory;

    protected $table = 'classes';
    protected $primaryKey = 'class_id';
    public $timestamps = false;

    protected $fillable = [
        'class_code',
        'class_name',
        'major_id',
        'year_level',
        'semester_id',
        'instructor_id',
        'created_at',
    ];

    protected $casts = [
        'created_at' => 'datetime',
    ];

    // Relationships
    public function major()
    {
        return $this->belongsTo(Major::class, 'major_id', 'major_id');
    }

    public function semester()
    {
        return $this->belongsTo(Semester::class, 'semester_id', 'semester_id');
    }

    public function instructor()
    {
        return $this->belongsTo(Instructor::class, 'instructor_id', 'instructor_id');
    }

    public function studentCourses()
    {
        return $this->hasMany(StudentCourse::class, 'class_id', 'class_id');
    }

    public function studentAttendances()
    {
        return $this->hasMany(StudentAttendance::class, 'class_id', 'class_id');
    }

    public function schedules()
    {
        return $this->hasMany(Schedule::class, 'class_id', 'class_id');
    }

    public function examSchedules()
    {
        return $this->hasMany(ExamSchedule::class, 'class_id', 'class_id');
    }
}