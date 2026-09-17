<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class TransferCredit extends Model
{
    use HasFactory;

    protected $table = 'transfer_credits';
    protected $primaryKey = 'transfer_id';
    public $timestamps = false;

    protected $fillable = [
        'student_id',
        'source_institution',
        'external_course_name',
        'external_credits',
        'mapped_course_id',
        'grade',
    ];

    // Relationships
    public function student()
    {
        return $this->belongsTo(UniversityStudent::class, 'student_id', 'student_id');
    }

    public function mappedCourse()
    {
        return $this->belongsTo(Course::class, 'mapped_course_id', 'course_id');
    }
}