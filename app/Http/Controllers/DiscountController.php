<?php

namespace App\Http\Controllers;

use App\Models\Discount;
use Illuminate\Http\Request;

class DiscountController extends Controller
{
    public function index()
    {
        $discounts = Discount::with(['product', 'category'])->get();

        return response()->json([
            'data' => $discounts,
            'status' => 200,
            'message' => 'Discount data successfully retrieved',
        ], 200);
    }

    public function store(Request $request)
    {
        $validated = $request->validate([
            'title' => 'nullable|string|max:255',
            'product_id' => 'nullable|exists:products,id',
            'category_id' => 'nullable|exists:categories,id',
            'discount_type' => 'nullable|in:percentage,fixed',
            'discount_value' => 'nullable|numeric|min:0',
            'discount_percentage' => 'nullable|numeric|min:0',
            'valid_from' => 'nullable|date',
            'valid_to' => 'nullable|date',
            'start_date' => 'nullable|date',
            'end_date' => 'nullable|date',
        ]);

        if (empty($validated['title'])) {
            $validated['title'] = 'Promotional Discount Offer';
        }

        if (empty($validated['discount_value']) && !empty($validated['discount_percentage'])) {
            $validated['discount_value'] = $validated['discount_percentage'];
        }

        if (empty($validated['discount_type'])) {
            $validated['discount_type'] = 'percentage';
        }

        if (empty($validated['valid_from']) && !empty($validated['start_date'])) {
            $validated['valid_from'] = $validated['start_date'];
        }

        if (empty($validated['valid_to']) && !empty($validated['end_date'])) {
            $validated['valid_to'] = $validated['end_date'];
        }

        $discount = Discount::create($validated);

        return response()->json([
            'data' => $discount,
            'status' => 201,
            'message' => 'Discount successfully created',
        ], 201);
    }

    public function show($id)
    {
        $discount = Discount::with(['product', 'category'])->findOrFail($id);

        return response()->json([
            'data' => $discount,
            'status' => 200,
            'message' => 'Discount details found',
        ], 200);
    }

    public function update(Request $request, $id)
    {
        $discount = Discount::findOrFail($id);

        $validated = $request->validate([
            'title' => 'nullable|string|max:255',
            'product_id' => 'nullable|exists:products,id',
            'category_id' => 'nullable|exists:categories,id',
            'discount_type' => 'nullable|in:percentage,fixed',
            'discount_value' => 'nullable|numeric|min:0',
            'discount_percentage' => 'nullable|numeric|min:0',
            'valid_from' => 'nullable|date',
            'valid_to' => 'nullable|date',
            'start_date' => 'nullable|date',
            'end_date' => 'nullable|date',
        ]);

        if (empty($validated['discount_value']) && !empty($validated['discount_percentage'])) {
            $validated['discount_value'] = $validated['discount_percentage'];
        }

        if (empty($validated['valid_from']) && !empty($validated['start_date'])) {
            $validated['valid_from'] = $validated['start_date'];
        }

        if (empty($validated['valid_to']) && !empty($validated['end_date'])) {
            $validated['valid_to'] = $validated['end_date'];
        }

        $discount->update($validated);

        return response()->json([
            'data' => $discount->load(['product', 'category']),
            'status' => 200,
            'message' => 'Discount successfully updated',
        ], 200);
    }

    public function destroy($id)
    {
        $discount = Discount::findOrFail($id);
        $discount->delete();

        return response()->json([
            'status' => 200,
            'message' => 'Discount successfully deleted',
        ], 200);
    }
}
