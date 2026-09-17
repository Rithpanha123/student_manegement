<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class BookLoan extends Model
{
    use HasFactory;

    protected $table = 'book_loans';
    protected $primaryKey = 'loan_id';
    public $timestamps = false;

    protected $fillable = [
        'copy_id',
        'student_id',
        'loan_date',
        'due_date',
        'return_date',
        'is_returned',
    ];

    protected $casts = [
        'loan_date' => 'datetime',
        'due_date' => 'datetime',
        'return_date' => 'datetime',
        'is_returned' => 'boolean',
    ];

    // Relationships
    public function copy()
    {
        return $this->belongsTo(BookCopy::class, 'copy_id', 'copy_id');
    }

    public function student()
    {
        return $this->belongsTo(UniversityStudent::class, 'student_id', 'student_id');
    }
}