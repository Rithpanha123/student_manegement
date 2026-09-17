<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class StudentCourse extends Model
{
    use HasFactory;

    protected $table = 'student_courses';
    protected $primaryKey = 'enrollment_id';
    public $timestamps = false;

    protected $fillable = [
        'student_id',
        'course_id',
        'class_id',
        'semester_id',
        'enrollment_date',
        'status',
    ];

    protected $casts = [
        'enrollment_date' => 'datetime',
    ];

    // Relationships
    public function student()
    {
        return $this->belongsTo(UniversityStudent::class, 'student_id', 'student_id');
    }

    public function course()
    {
        return $this->belongsTo(Course::class, 'course_id', 'course_id');
    }

    public function classes()
    {
        return $this->belongsTo(Classes::class, 'class_id', 'class_id');
    }

    public function semester()
    {
        return $this->belongsTo(Semester::class, 'semester_id', 'semester_id');
    }
}