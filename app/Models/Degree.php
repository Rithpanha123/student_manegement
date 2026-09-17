<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Degree extends Model
{
    use HasFactory;

    protected $table = 'degrees';
    protected $primaryKey = 'degree_id';
    public $timestamps = false;

    protected $fillable = [
        'degree_name_kh',
        'degree_name_en',
    ];

    // Relationships
    public function majors()
    {
        return $this->hasMany(Major::class, 'degree_id', 'degree_id');
    }

    public function staff()
    {
        return $this->hasMany(Staff::class, 'degree_id', 'degree_id');
    }

    public function instructors()
    {
        return $this->hasMany(Instructor::class, 'degree_id', 'degree_id');
    }

    public function universityStudents()
    {
        return $this->hasMany(UniversityStudent::class, 'degree_id', 'degree_id');
    }
}