<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Village extends Model
{
    use HasFactory;

    protected $table = 'villages';
    protected $primaryKey = 'village_id';
    public $timestamps = false;

    protected $fillable = [
        'village_name',
        'commune_id',
    ];

    // Relationships
    public function commune()
    {
        return $this->belongsTo(Commune::class, 'commune_id', 'commune_id');
    }

    public function staffHomeVillage()
    {
        return $this->hasMany(Staff::class, 'home_village_id', 'village_id');
    }

    public function staffCurrentVillage()
    {
        return $this->hasMany(Staff::class, 'current_village_id', 'village_id');
    }

    public function instructorHomeVillage()
    {
        return $this->hasMany(Instructor::class, 'home_village_id', 'village_id');
    }

    public function instructorCurrentVillage()
    {
        return $this->hasMany(Instructor::class, 'current_village_id', 'village_id');
    }

    public function studentHomeVillage()
    {
        return $this->hasMany(UniversityStudent::class, 'home_village_id', 'village_id');
    }

    public function studentCurrentVillage()
    {
        return $this->hasMany(UniversityStudent::class, 'current_village_id', 'village_id');
    }
}