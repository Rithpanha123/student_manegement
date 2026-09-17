<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class City extends Model
{
    use HasFactory;

    protected $table = 'cities';
    protected $primaryKey = 'city_id';
    public $timestamps = false;

    protected $fillable = [
        'city_name',
    ];

    // Relationships
    public function districts()
    {
        return $this->hasMany(District::class, 'city_id', 'city_id');
    }

    public function staffHomeCity()
    {
        return $this->hasMany(Staff::class, 'home_city_id', 'city_id');
    }

    public function staffCurrentCity()
    {
        return $this->hasMany(Staff::class, 'current_city_id', 'city_id');
    }

    public function instructorHomeCity()
    {
        return $this->hasMany(Instructor::class, 'home_city_id', 'city_id');
    }

    public function instructorCurrentCity()
    {
        return $this->hasMany(Instructor::class, 'current_city_id', 'city_id');
    }

    public function studentHomeCity()
    {
        return $this->hasMany(UniversityStudent::class, 'home_city_id', 'city_id');
    }

    public function studentCurrentCity()
    {
        return $this->hasMany(UniversityStudent::class, 'current_city_id', 'city_id');
    }
}