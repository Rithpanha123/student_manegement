<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Faculty extends Model
{
    use HasFactory;

    protected $table = 'faculties';
    protected $primaryKey = 'faculty_id';
    public $timestamps = false;

    protected $fillable = [
        'faculty_code',
        'faculty_name_kh',
        'faculty_name_en',
        'dean_name',
        'phone_number',
        'email',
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
    public function departments()
    {
        return $this->hasMany(Department::class, 'faculty_id', 'faculty_id');
    }

    public function majors()
    {
        return $this->hasMany(Major::class, 'faculty_id', 'faculty_id');
    }

    public function instructors()
    {
        return $this->hasMany(Instructor::class, 'faculty_id', 'faculty_id');
    }

    public function universityStudents()
    {
        return $this->hasMany(UniversityStudent::class, 'faculty_id', 'faculty_id');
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