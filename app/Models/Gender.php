<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Gender extends Model
{
    use HasFactory;

    protected $table = 'genders';
    protected $primaryKey = 'gender_id';
    public $timestamps = false;

    protected $fillable = [
        'gender_name',
        'gender_code',
    ];

    // Relationships
    public function users()
    {
        return $this->hasMany(User::class, 'gender_id', 'gender_id');
    }

    public function staff()
    {
        return $this->hasMany(Staff::class, 'gender_id', 'gender_id');
    }

    public function instructors()
    {
        return $this->hasMany(Instructor::class, 'gender_id', 'gender_id');
    }

    public function universityStudents()
    {
        return $this->hasMany(UniversityStudent::class, 'gender_id', 'gender_id');
    }

    public function applications()
    {
        return $this->hasMany(Application::class, 'gender_id', 'gender_id');
    }
}