<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Book extends Model
{
    use HasFactory;

    protected $table = 'books';
    protected $primaryKey = 'book_id';
    public $timestamps = false;

    protected $fillable = [
        'category_id',
        'isbn',
        'book_title',
        'author',
        'publisher',
        'publication_year',
        'total_copies',
        'available_copies',
        'is_active',
    ];

    protected $casts = [
        'is_active' => 'boolean',
    ];

    // Relationships
    public function category()
    {
        return $this->belongsTo(BookCategory::class, 'category_id', 'book_category_id');
    }

    public function bookCopies()
    {
        return $this->hasMany(BookCopy::class, 'book_id', 'book_id');
    }
}