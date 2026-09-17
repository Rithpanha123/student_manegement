<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Religion extends Model
{
    use HasFactory;

    protected $table = 'religions';
    protected $primaryKey = 'religion_id';
    public $timestamps = false;

    protected $fillable = [
        'religion_name',
    ];

    // Relationships
    public function universityStudents()
    {
        return $this->hasMany(UniversityStudent::class, 'religion_id', 'religion_id');
    }
}