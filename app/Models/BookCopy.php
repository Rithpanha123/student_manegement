<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class BookCopy extends Model
{
    use HasFactory;

    protected $table = 'book_copies';
    protected $primaryKey = 'copy_id';
    public $timestamps = false;

    protected $fillable = [
        'book_id',
        'copy_number',
        'is_available',
    ];

    protected $casts = [
        'is_available' => 'boolean',
    ];

    // Relationships
    public function book()
    {
        return $this->belongsTo(Book::class, 'book_id', 'book_id');
    }

    public function bookLoans()
    {
        return $this->hasMany(BookLoan::class, 'copy_id', 'copy_id');
    }
}