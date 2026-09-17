<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Scholarship extends Model
{
    use HasFactory;

    protected $table = 'scholarships';
    protected $primaryKey = 'scholarship_id';
    public $timestamps = false;

    protected $fillable = [
        'scholarship_code',
        'scholarship_name_kh',
        'scholarship_name_en',
        'provider_name',
        'coverage_percentage',
        'description',
        'is_active',
    ];

    protected $casts = [
        'coverage_percentage' => 'decimal:2',
        'is_active' => 'boolean',
    ];

    // Relationships
    public function universityStudents()
    {
        return $this->hasMany(UniversityStudent::class, 'scholarship_id', 'scholarship_id');
    }
}