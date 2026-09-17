<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class FeeType extends Model
{
    use HasFactory;

    protected $table = 'fee_types';
    protected $primaryKey = 'fee_type_id';
    public $timestamps = false;

    protected $fillable = [
        'fee_type_code',
        'fee_type_name',
        'default_amount',
        'description',
        'is_active',
    ];

    protected $casts = [
        'default_amount' => 'decimal:2',
        'is_active' => 'boolean',
    ];

    // Relationships
    public function invoices()
    {
        return $this->hasMany(Invoice::class, 'fee_type_id', 'fee_type_id');
    }
}