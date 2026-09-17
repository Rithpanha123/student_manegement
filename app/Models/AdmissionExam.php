<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class AdmissionExam extends Model
{
    use HasFactory;

    protected $table = 'admission_exams';
    protected $primaryKey = 'exam_id';
    public $timestamps = false;

    protected $fillable = [
        'application_id',
        'exam_date',
        'score',
        'result',
    ];

    protected $casts = [
        'exam_date' => 'datetime',
        'score' => 'decimal:2',
    ];

    // Relationships
    public function application()
    {
        return $this->belongsTo(Application::class, 'application_id', 'application_id');
    }
}