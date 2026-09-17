<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Major extends Model
{
    use HasFactory;

    protected $table = 'majors';
    protected $primaryKey = 'major_id';
    public $timestamps = false;

    protected $fillable = [
        'major_code',
        'major_name_kh',
        'major_name_en',
        'department_id',
        'faculty_id',
        'degree_id',
        'total_credits',
        'description',
        'is_active',
        'created_at',
        'created_by',
        'updated_at',
        'updated_by',
    ];

    protected $casts = [
        'is_active' => 'boolean',
        'created_at' => 'datetime',
        'updated_at' => 'datetime',
    ];

    // Relationships
    public function department()
    {
        return $this->belongsTo(Department::class, 'department_id', 'department_id');
    }

    public function faculty()
    {
        return $this->belongsTo(Faculty::class, 'faculty_id', 'faculty_id');
    }

    public function degree()
    {
        return $this->belongsTo(Degree::class, 'degree_id', 'degree_id');
    }

    public function courses()
    {
        return $this->hasMany(Course::class, 'major_id', 'major_id');
    }

    public function classes()
    {
        return $this->hasMany(Classes::class, 'major_id', 'major_id');
    }

    public function universityStudents()
    {
        return $this->hasMany(UniversityStudent::class, 'major_id', 'major_id');
    }

    public function applications()
    {
        return $this->hasMany(Application::class, 'applied_major_id', 'major_id');
    }

    public function createdBy()
    {
        return $this->belongsTo(User::class, 'created_by', 'user_id');
    }

    public function updatedBy()
    {
        return $this->belongsTo(User::class, 'updated_by', 'user_id');
    }
}