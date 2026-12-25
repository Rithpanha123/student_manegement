<?php

namespace App\Http\Middleware;

use Closure;
use Illuminate\Http\Request;
use Symfony\Component\HttpFoundation\Response;

class CheckRole
{
    public function handle(Request $request, Closure $next, ...$roles): Response
    {
        if (!auth()->check()) {
            return redirect('/login');
        }

        $userRole = strtolower(optional(auth()->user()->role)->role_name ?? '');

        foreach ($roles as $role) {
            if (strtolower(trim($role)) === $userRole) {
                return $next($request);
            }
        }

        abort(403, 'Unauthorized action.');
    }
}