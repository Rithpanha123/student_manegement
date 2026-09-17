<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Contract extends Model
{
    use HasFactory;

    protected $table = 'contracts';
    protected $primaryKey = 'contract_id';
    public $timestamps = false;

    protected $fillable = [
        'contract_number',
        'staff_id',
        'instructor_id',
        'start_date',
        'end_date',
        'contract_status',
        'CREATED_AT',
    ];

    protected $casts = [
        'start_date' => 'date',
        'end_date' => 'date',
        'CREATED_AT' => 'datetime',
    ];

    // Relationships
    public function staff()
    {
        return $this->belongsTo(Staff::class, 'staff_id', 'staff_id');
    }

    public function instructor()
    {
        return $this->belongsTo(Instructor::class, 'instructor_id', 'instructor_id');
    }
}