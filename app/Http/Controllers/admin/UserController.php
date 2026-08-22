<?php

namespace App\Http\Controllers\admin;

use App\Http\Controllers\Controller;
use App\Models\User;
use App\Models\Order;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Hash;

class UserController extends Controller
{
    public function index(Request $request)
    {
        $query = User::query();

        if ($request->has('role')) {
            $query->where('role', $request->role);
        } elseif (!$request->boolean('include_admins')) {
            $query->where('role', '!=', 'admin');
        }

        $users = $query->get()->map(function (User $user) {
            $ordersQuery = Order::where('user_id', $user->id);

            $ordersCount = $ordersQuery->count();
            $totalSpent = $ordersQuery->sum('total_amount');

            $userArray = $user->toArray();
            $userArray['orders_count'] = $ordersCount;
            $userArray['total_spent'] = floatval($totalSpent);

            return $userArray;
        });

        return response()->json([
            'status' => 200,
            'success' => 'Users found successfully',
            'data' => $users
        ], 200);
    }

    public function show($id)
    {
        $user = User::findOrFail($id);
        return response()->json([
            'status' => 200,
            'data' => $user,
            'message' => 'User details found'
        ], 200);
    }

    public function store(Request $request)
    {
        $validated = $request->validate([
            'name' => 'required|string|max:255',
            'email' => 'required|email|unique:users,email',
            'phone' => 'nullable|string|max:50',
            'address' => 'nullable|string|max:500',
            'password' => 'required|string|min:6',
            'role' => 'required|in:admin,customer',
        ]);

        $validated['password'] = Hash::make($validated['password']);
        $user = User::create($validated);

        return response()->json([
            'status' => 201,
            'data' => $user,
            'message' => 'User created successfully'
        ], 201);
    }

    public function update(Request $request, $id)
    {
        $user = User::findOrFail($id);

        $validated = $request->validate([
            'name' => 'sometimes|string|max:255',
            'email' => 'sometimes|email|unique:users,email,' . $id,
            'phone' => 'nullable|string|max:50',
            'address' => 'nullable|string|max:500',
            'password' => 'nullable|string|min:6',
            'role' => 'sometimes|in:admin,customer',
        ]);

        unset($validated['email']);

        if (!empty($validated['password'])) {
            $validated['password'] = Hash::make($validated['password']);
        } else {
            unset($validated['password']);
        }

        $user->update($validated);

        return response()->json([
            'status' => 200,
            'data' => $user,
            'message' => 'User updated successfully'
        ], 200);
    }

    public function destroy($id)
    {
        $user = User::findOrFail($id);
        $user->delete();

        return response()->json([
            'status' => 200,
            'message' => 'User deleted successfully'
        ], 200);
    }
}

