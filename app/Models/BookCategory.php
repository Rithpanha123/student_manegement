<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class BookCategory extends Model
{
    use HasFactory;

    protected $table = 'book_categories';
    protected $primaryKey = 'book_category_id';
    public $timestamps = false;

    protected $fillable = [
        'book_category_name',
        'description',
        'is_active',
    ];

    protected $casts = [
        'is_active' => 'boolean',
    ];

    // Relationships
    public function books()
    {
        return $this->hasMany(Book::class, 'category_id', 'book_category_id');
    }
}