<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Building extends Model
{
    use HasFactory;

    protected $table = 'buildings';
    protected $primaryKey = 'building_id';
    public $timestamps = false;

    protected $fillable = [
        'building_name',
    ];

    // Relationships
    public function rooms()
    {
        return $this->hasMany(Room::class, 'building_id', 'building_id');
    }
}