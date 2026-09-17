<?php

namespace App\Models;

// use Illuminate\Contracts\Auth\MustVerifyEmail;
use Database\Factories\UserFactory;
use Illuminate\Database\Eloquent\Attributes\Fillable;
use Illuminate\Database\Eloquent\Attributes\Hidden;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Foundation\Auth\User as Authenticatable;
use Illuminate\Notifications\Notifiable;

#[Fillable(['name', 'email', 'password'])]
#[Hidden(['password', 'remember_token'])]
class User extends Authenticatable
{
    /** @use HasFactory<UserFactory> */
    use HasFactory, Notifiable;

    protected $primaryKey = 'user_id';

    public function getAuthPassword()
    {
        return $this->password_hash;
    }

    protected $fillable = [
        'username',
        'password_hash',
        'gender_id',
        'email',
        'role_id',
        'is_active',
        'last_login',
        'profile_picture',
        'created_at',
        'updated_at',
    ];

    protected $hidden =[
        'password_hash',
        'remember_token',
    ];

    protected $casts =[
        'is_active' => 'boolean',
        'last_login' => 'datetime',
        'created_at' => 'datetime',
        'updated_at' => 'datetime',
    ];

    /**
     * Get the attributes that should be cast.
     *
     * @return array<string, string>
     */
    protected function casts(): array
    {
        return [
            'email_verified_at' => 'datetime',
            'password' => 'hashed',
        ];
    }

    // Relationships
    public function gender()
    {
        return $this->belongsTo(Gender::class, 'gender_id', 'gender_id');
    }

    public function role()
    {
        return $this->belongsTo(Role::class, 'role_id', 'role_id');
    }

    public function auditLogs()
    {
        return $this->hasMany(AuditLog::class, 'user_id', 'user_id');
    }

    public function systemNotifications()
    {
        return $this->hasMany(SystemNotification::class, 'user_id', 'user_id');
    }

    public function userSettings()
    {
        return $this->hasMany(UserSetting::class, 'user_id', 'user_id');
    }

    // Created/Updated by relationships
    public function createdFaculties()
    {
        return $this->hasMany(Faculty::class, 'created_by', 'user_id');
    }

    public function updatedFaculties()
    {
        return $this->hasMany(Faculty::class, 'updated_by', 'user_id');
    }

    public function createdDepartments()
    {
        return $this->hasMany(Department::class, 'created_by', 'user_id');
    }

    public function updatedDepartments()
    {
        return $this->hasMany(Department::class, 'updated_by', 'user_id');
    }

    public function createdMajors()
    {
        return $this->hasMany(Major::class, 'created_by', 'user_id');
    }

    public function updatedMajors()
    {
        return $this->hasMany(Major::class, 'updated_by', 'user_id');
    }

    public function createdStaff()
    {
        return $this->hasMany(Staff::class, 'created_by', 'user_id');
    }

    public function updatedStaff()
    {
        return $this->hasMany(Staff::class, 'updated_by', 'user_id');
    }

    public function createdInstructors()
    {
        return $this->hasMany(Instructor::class, 'created_by', 'user_id');
    }

    public function updatedInstructors()
    {
        return $this->hasMany(Instructor::class, 'updated_by', 'user_id');
    }

    public function createdCourses()
    {
        return $this->hasMany(Course::class, 'created_by', 'user_id');
    }

    public function createdUniversityStudents()
    {
        return $this->hasMany(UniversityStudent::class, 'created_by', 'user_id');
    }

    public function updatedUniversityStudents()
    {
        return $this->hasMany(UniversityStudent::class, 'updated_by', 'user_id');
    }

    public function createdInvoices()
    {
        return $this->hasMany(Invoice::class, 'created_by', 'user_id');
    }

    public function createdPayments()
    {
        return $this->hasMany(Payment::class, 'created_by', 'user_id');
    }

    public function createdExpenses()
    {
        return $this->hasMany(Expense::class, 'created_by', 'user_id');
    }

    public function getStatusAttribute()
    {
        return $this->is_active ? 'Active' : 'Inactive';
    }

    public function getStatusBadgeAttribute()
    {
        return $this->is_active 
        ? '<span class="badge badge-success">Active</span>' : '<span class="badge badge-danger">Inactive</span>';
    }
}
