<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class UniversityStudent extends Model
{
    use HasFactory;

    protected $table = 'university_students';
    protected $primaryKey = 'student_id';
    public $timestamps = false;

    protected $fillable = [
        'student_code',
        's_name_kh',
        's_name_en',
        'gender_id',
        'date_of_birth',
        'nationality_id',
        'religion_id',
        'home_number',
        'home_street',
        'home_village_id',
        'home_commune_id',
        'home_district_id',
        'home_city_id',
        'phone_number',
        'email',
        'faculty_id',
        'department_id',
        'major_id',
        'admission_year',
        'study_shift_id',
        'academic_year',
        'scholarship_id',
        'degree_id',
        'generation',
        'current_home_number',
        'current_street',
        'current_village_id',
        'current_commune_id',
        'current_district_id',
        'current_city_id',
        'dad_name',
        'dad_phone',
        'mom_name',
        'mom_phone',
        'enrollment_date',
        'status_id',
        'photo',
        'created_at',
        'created_by',
        'updated_at',
        'updated_by',
    ];

    protected $casts = [
        'date_of_birth' => 'date',
        'enrollment_date' => 'date',
        'created_at' => 'datetime',
        'updated_at' => 'datetime',
    ];

    // Relationships
    public function gender()
    {
        return $this->belongsTo(Gender::class, 'gender_id', 'gender_id');
    }

    public function nationality()
    {
        return $this->belongsTo(Nationality::class, 'nationality_id', 'nationality_id');
    }

    public function religion()
    {
        return $this->belongsTo(Religion::class, 'religion_id', 'religion_id');
    }

    public function homeVillage()
    {
        return $this->belongsTo(Village::class, 'home_village_id', 'village_id');
    }

    public function homeCommune()
    {
        return $this->belongsTo(Commune::class, 'home_commune_id', 'commune_id');
    }

    public function homeDistrict()
    {
        return $this->belongsTo(District::class, 'home_district_id', 'district_id');
    }

    public function homeCity()
    {
        return $this->belongsTo(City::class, 'home_city_id', 'city_id');
    }

    public function currentVillage()
    {
        return $this->belongsTo(Village::class, 'current_village_id', 'village_id');
    }

    public function currentCommune()
    {
        return $this->belongsTo(Commune::class, 'current_commune_id', 'commune_id');
    }

    public function currentDistrict()
    {
        return $this->belongsTo(District::class, 'current_district_id', 'district_id');
    }

    public function currentCity()
    {
        return $this->belongsTo(City::class, 'current_city_id', 'city_id');
    }

    public function faculty()
    {
        return $this->belongsTo(Faculty::class, 'faculty_id', 'faculty_id');
    }

    public function department()
    {
        return $this->belongsTo(Department::class, 'department_id', 'department_id');
    }

    public function major()
    {
        return $this->belongsTo(Major::class, 'major_id', 'major_id');
    }

    public function studyShift()
    {
        return $this->belongsTo(StudyShift::class, 'study_shift_id', 'shift_id');
    }

    public function scholarship()
    {
        return $this->belongsTo(Scholarship::class, 'scholarship_id', 'scholarship_id');
    }

    public function degree()
    {
        return $this->belongsTo(Degree::class, 'degree_id', 'degree_id');
    }

    public function status()
    {
        return $this->belongsTo(StudentStatus::class, 'status_id', 'status_id');
    }

    public function studentCourses()
    {
        return $this->hasMany(StudentCourse::class, 'student_id', 'student_id');
    }

    public function transferCredits()
    {
        return $this->hasMany(TransferCredit::class, 'student_id', 'student_id');
    }

    public function studentDocuments()
    {
        return $this->hasMany(StudentDocument::class, 'student_id', 'student_id');
    }

    public function studentAttendances()
    {
        return $this->hasMany(StudentAttendance::class, 'student_id', 'student_id');
    }

    public function examAttendances()
    {
        return $this->hasMany(ExamAttendance::class, 'student_id', 'student_id');
    }

    public function studentScores()
    {
        return $this->hasMany(StudentScore::class, 'student_id', 'student_id');
    }

    public function invoices()
    {
        return $this->hasMany(Invoice::class, 'student_id', 'student_id');
    }

    public function payments()
    {
        return $this->hasMany(Payment::class, 'student_id', 'student_id');
    }

    public function bookLoans()
    {
        return $this->hasMany(BookLoan::class, 'student_id', 'student_id');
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