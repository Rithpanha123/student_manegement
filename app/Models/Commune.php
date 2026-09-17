<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Commune extends Model
{
    use HasFactory;

    protected $table = 'communes';
    protected $primaryKey = 'commune_id';
    public $timestamps = false;

    protected $fillable = [
        'commune_name',
        'district_id',
    ];

    // Relationships
    public function district()
    {
        return $this->belongsTo(District::class, 'district_id', 'district_id');
    }

    public function villages()
    {
        return $this->hasMany(Village::class, 'commune_id', 'commune_id');
    }

    public function staffHomeCommune()
    {
        return $this->hasMany(Staff::class, 'home_commune_id', 'commune_id');
    }

    public function staffCurrentCommune()
    {
        return $this->hasMany(Staff::class, 'current_commune_id', 'commune_id');
    }

    public function instructorHomeCommune()
    {
        return $this->hasMany(Instructor::class, 'home_commune_id', 'commune_id');
    }

    public function instructorCurrentCommune()
    {
        return $this->hasMany(Instructor::class, 'current_commune_id', 'commune_id');
    }

    public function studentHomeCommune()
    {
        return $this->hasMany(UniversityStudent::class, 'home_commune_id', 'commune_id');
    }

    public function studentCurrentCommune()
    {
        return $this->hasMany(UniversityStudent::class, 'current_commune_id', 'commune_id');
    }
}