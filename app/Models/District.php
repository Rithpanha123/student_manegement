<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class District extends Model
{
    use HasFactory;

    protected $table = 'districts';
    protected $primaryKey = 'district_id';
    public $timestamps = false;

    protected $fillable = [
        'district_name',
        'city_id',
    ];

    // Relationships
    public function city()
    {
        return $this->belongsTo(City::class, 'city_id', 'city_id');
    }

    public function communes()
    {
        return $this->hasMany(Commune::class, 'district_id', 'district_id');
    }

    public function staffHomeDistrict()
    {
        return $this->hasMany(Staff::class, 'home_district_id', 'district_id');
    }

    public function staffCurrentDistrict()
    {
        return $this->hasMany(Staff::class, 'current_district_id', 'district_id');
    }

    public function instructorHomeDistrict()
    {
        return $this->hasMany(Instructor::class, 'home_district_id', 'district_id');
    }

    public function instructorCurrentDistrict()
    {
        return $this->hasMany(Instructor::class, 'current_district_id', 'district_id');
    }

    public function studentHomeDistrict()
    {
        return $this->hasMany(UniversityStudent::class, 'home_district_id', 'district_id');
    }

    public function studentCurrentDistrict()
    {
        return $this->hasMany(UniversityStudent::class, 'current_district_id', 'district_id');
    }
}