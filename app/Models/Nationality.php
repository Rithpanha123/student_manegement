<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Nationality extends Model
{
    use HasFactory;

    protected $table = 'nationalities';
    protected $primaryKey = 'nationality_id';
    public $timestamps = false;

    protected $fillable = [
        'nationality_name',
    ];

    // Relationships
    public function staff()
    {
        return $this->hasMany(Staff::class, 'nationality_id', 'nationality_id');
    }

    public function instructors()
    {
        return $this->hasMany(Instructor::class, 'nationality_id', 'nationality_id');
    }

    public function universityStudents()
    {
        return $this->hasMany(UniversityStudent::class, 'nationality_id', 'nationality_id');
    }
}