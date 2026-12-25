<?php

return [
    'role_aliases' => [
        'admin' => ['administrator', 'adm', 'រដ្ឋបាល'],
        'manager' => ['អ្នកគ្រប់គ្រង'],
        'staff' => ['បុគ្គលិក'],
        'cashier' => ['អ្នកគិតលុយ'],
        'teacher' => ['គ្រូ'],
        'student' => ['សិស្ស'],
    ],
    'admin' => [
        'modules' => ['*'],
        'denied_routes' => [],
    ],
    'manager' => [
        'modules' => [
            'dashboard',
            'reports',
            'classes',
            'students',
            'staff',
            'invoices',
            'bills',
            'transport',
        ],
        'denied_routes' => [],
    ],
    'staff' => [
        'modules' => [
            'dashboard',
            'classes',
            'students',
        ],
        'denied_routes' => [
            'sales.pending',
            'sales.confirm',
            'sales.destroy',
        ],
    ],
    'cashier' => [
        'modules' => ['dashboard', 'invoices', 'bills'],
        'denied_routes' => [],
    ],
    'teacher' => [
        'modules' => ['dashboard', 'classes', 'scores', 'schedules','student-scores'],
        'denied_routes' => [],
    ],
    'student' => [
        'modules' => ['dashboard', 'scores', 'schedules','student-scores'],
        'denied_routes' => [],
    ],
];
