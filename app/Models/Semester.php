<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Semester extends Model
{
    use HasFactory;

    protected $table = 'semesters';
    protected $primaryKey = 'semester_id';
    public $timestamps = false;

    protected $fillable = [
        'academic_year',
        'semester_number',
        'semester_name',
        'start_date',
        'end_date',
        'is_current',
        'created_at',
    ];

    protected $casts = [
        'start_date' => 'date',
        'end_date' => 'date',
        'is_current' => 'boolean',
        'created_at' => 'datetime',
    ];

    // Relationships
    public function classes()
    {
        return $this->hasMany(Classes::class, 'semester_id', 'semester_id');
    }

    public function studentCourses()
    {
        return $this->hasMany(StudentCourse::class, 'semester_id', 'semester_id');
    }

    public function studentAttendances()
    {
        return $this->hasMany(StudentAttendance::class, 'semester_id', 'semester_id');
    }

    public function studentScores()
    {
        return $this->hasMany(StudentScore::class, 'semester_id', 'semester_id');
    }

    public function invoices()
    {
        return $this->hasMany(Invoice::class, 'semester_id', 'semester_id');
    }
}