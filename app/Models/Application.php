<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Application extends Model
{
    use HasFactory;

    protected $table = 'applications';
    protected $primaryKey = 'application_id';
    public $timestamps = false;

    protected $fillable = [
        'first_name',
        'last_name',
        'gender_id',
        'date_of_birth',
        'phone_number',
        'email',
        'applied_major_id',
        'applied_department_id',
        'application_date',
        'status',
    ];

    protected $casts = [
        'date_of_birth' => 'date',
        'application_date' => 'datetime',
    ];

    // Relationships
    public function gender()
    {
        return $this->belongsTo(Gender::class, 'gender_id', 'gender_id');
    }

    public function appliedMajor()
    {
        return $this->belongsTo(Major::class, 'applied_major_id', 'major_id');
    }

    public function appliedDepartment()
    {
        return $this->belongsTo(Department::class, 'applied_department_id', 'department_id');
    }

    public function admissionExams()
    {
        return $this->hasMany(AdmissionExam::class, 'application_id', 'application_id');
    }
}