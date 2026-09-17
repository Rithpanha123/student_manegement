<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class StudyShift extends Model
{
    use HasFactory;

    protected $table = 'study_shifts';
    protected $primaryKey = 'shift_id';
    public $timestamps = false;

    protected $fillable = [
        'shift_name',
        'start_time',
        'end_time',
        'is_active',
    ];

    protected $casts = [
        'is_active' => 'boolean',
    ];

    // Relationships
    public function universityStudents()
    {
        return $this->hasMany(UniversityStudent::class, 'study_shift_id', 'shift_id');
    }
}