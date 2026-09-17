<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class MoneyType extends Model
{
    use HasFactory;

    protected $table = 'money_types';
    protected $primaryKey = 'money_type_id';
    public $timestamps = false;

    protected $fillable = [
        'money_type_name',
        'is_active',
    ];

    protected $casts = [
        'is_active' => 'boolean',
    ];

    // Relationships
    public function payments()
    {
        return $this->hasMany(Payment::class, 'money_type_id', 'money_type_id');
    }
}