<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Staff extends Model
{
    use HasFactory;

    protected $table = 'staff';
    protected $primaryKey = 'staff_id';
    public $timestamps = false;

    protected $fillable = [
        'staff_code',
        'staff_name_kh',
        'staff_name_en',
        'gender_id',
        'date_of_birth',
        'nationality_id',
        'degree_id',
        'id_card_number',
        'ntfs_number',
        'phone_number',
        'email',
        'position_id',
        'salary',
        'hire_date',
        'end_date',
        'home_number',
        'home_street',
        'home_village_id',
        'home_commune_id',
        'home_district_id',
        'home_city_id',
        'current_home_number',
        'current_street',
        'current_village_id',
        'current_commune_id',
        'current_district_id',
        'current_city_id',
        'photo',
        'is_active',
        'created_at',
        'created_by',
        'updated_at',
        'updated_by',
    ];

    protected $casts = [
        'date_of_birth' => 'date',
        'hire_date' => 'date',
        'end_date' => 'date',
        'is_active' => 'boolean',
        'created_at' => 'datetime',
        'updated_at' => 'datetime',
    ];

    // Relationships
    public function gender()
    {
        return $this->belongsTo(Gender::class, 'gender_id', 'gender_id');
    }

    public function nationality()
    {
        return $this->belongsTo(Nationality::class, 'nationality_id', 'nationality_id');
    }

    public function degree()
    {
        return $this->belongsTo(Degree::class, 'degree_id', 'degree_id');
    }

    public function position()
    {
        return $this->belongsTo(Position::class, 'position_id', 'position_id');
    }

    public function homeVillage()
    {
        return $this->belongsTo(Village::class, 'home_village_id', 'village_id');
    }

    public function homeCommune()
    {
        return $this->belongsTo(Commune::class, 'home_commune_id', 'commune_id');
    }

    public function homeDistrict()
    {
        return $this->belongsTo(District::class, 'home_district_id', 'district_id');
    }

    public function homeCity()
    {
        return $this->belongsTo(City::class, 'home_city_id', 'city_id');
    }

    public function currentVillage()
    {
        return $this->belongsTo(Village::class, 'current_village_id', 'village_id');
    }

    public function currentCommune()
    {
        return $this->belongsTo(Commune::class, 'current_commune_id', 'commune_id');
    }

    public function currentDistrict()
    {
        return $this->belongsTo(District::class, 'current_district_id', 'district_id');
    }

    public function currentCity()
    {
        return $this->belongsTo(City::class, 'current_city_id', 'city_id');
    }

    public function contracts()
    {
        return $this->hasMany(Contract::class, 'staff_id', 'staff_id');
    }

    public function attendances()
    {
        return $this->hasMany(Attendance::class, 'staff_id', 'staff_id');
    }

    public function payrollRecords()
    {
        return $this->hasMany(PayrollRecord::class, 'staff_id', 'staff_id');
    }

    public function createdBy()
    {
        return $this->belongsTo(User::class, 'created_by', 'user_id');
    }

    public function updatedBy()
    {
        return $this->belongsTo(User::class, 'updated_by', 'user_id');
    }
}