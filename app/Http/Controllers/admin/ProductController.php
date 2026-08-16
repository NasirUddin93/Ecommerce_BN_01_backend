<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Models\Product;
use App\Models\ProductImage;
use App\Models\Category;
use App\Models\Brand;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Validator;
use Illuminate\Support\Facades\Storage;
use Illuminate\Support\Str;

class ProductController extends Controller
{
    /**
     * 🧾 List all products with images
     */
    public function index(Request $request)
    {
        $query = Product::with([
            'category.discounts',
            'brand',
            'images',
            'discounts',
            'reviews.user',
            'wishlists.user',
            'orderItems.order'
        ]);

        // Handle status filter: 'all' returns all items, specific values filter by status
        if ($request->has('status')) {
            $status = $request->query('status');
            if ($status !== 'all') {
                $query->where('status', $status);
            }
        } elseif (!$request->user('sanctum') && !$request->bearerToken()) {
            $query->where('status', 'active');
        }

        $products = $query->latest()->get();

        // Fetch storewide discounts if any
        $storewideDiscount = \App\Models\Discount::whereNull('product_id')
            ->whereNull('category_id')
            ->latest()
            ->first();

        $today = date('Y-m-d');

        // Append calculated delivered sales_count attribute & active discount calculation
        $products->transform(function ($p) use ($storewideDiscount, $today) {
            $validItems = $p->orderItems ? $p->orderItems->filter(function ($item) {
                return $item->order && $item->order->status !== 'cancelled';
            }) : collect();

            $deliveredItems = $validItems->filter(function ($item) {
                return strtolower($item->order->status) === 'delivered';
            });

            $reservedItems = $validItems->filter(function ($item) {
                return in_array(strtolower($item->order->status), ['pending', 'processing']);
            });

            $p->sales_count = (int) $deliveredItems->sum('quantity');
            $p->sold_count = $p->sales_count;
            $p->reserved_stock = (int) $reservedItems->sum('quantity');
            $p->available_stock = (int) $p->stock_quantity;
            $p->warehouse_stock = (int) ($p->available_stock + $p->reserved_stock);
            unset($p->orderItems);

            // Find applicable active discount
            $activeDisc = collect($p->discounts)->first(function ($d) use ($today) {
                $validFrom = $d->valid_from ? date('Y-m-d', strtotime($d->valid_from)) : null;
                $validTo = $d->valid_to ? date('Y-m-d', strtotime($d->valid_to)) : null;
                $startOk = !$validFrom || $validFrom <= $today;
                $endOk = !$validTo || $validTo >= $today;
                return $startOk && $endOk;
            });

            if (!$activeDisc && $p->category) {
                $activeDisc = collect($p->category->discounts)->first(function ($d) use ($today) {
                    $validFrom = $d->valid_from ? date('Y-m-d', strtotime($d->valid_from)) : null;
                    $validTo = $d->valid_to ? date('Y-m-d', strtotime($d->valid_to)) : null;
                    $startOk = !$validFrom || $validFrom <= $today;
                    $endOk = !$validTo || $validTo >= $today;
                    return $startOk && $endOk;
                });
            }

            if (!$activeDisc && $storewideDiscount) {
                $validFrom = $storewideDiscount->valid_from ? date('Y-m-d', strtotime($storewideDiscount->valid_from)) : null;
                $validTo = $storewideDiscount->valid_to ? date('Y-m-d', strtotime($storewideDiscount->valid_to)) : null;
                $startOk = !$validFrom || $validFrom <= $today;
                $endOk = !$validTo || $validTo >= $today;
                if ($startOk && $endOk) {
                    $activeDisc = $storewideDiscount;
                }
            }

            if ($activeDisc) {
                $rate = floatval($activeDisc->discount_value ?? $activeDisc->discount_percentage ?? 0);
                if ($rate > 0) {
                    $originalPrice = floatval($p->base_price);
                    $discountedPrice = round($originalPrice * (1 - ($rate / 100)));
                    $p->original_price = $originalPrice;
                    $p->discount_badge = round($rate) . '% OFF';
                    $p->discount_percentage = round($rate);
                    $p->discount_valid_to = $activeDisc->valid_to;
                    $p->base_price = $discountedPrice;
                }
            }

            $revs = collect($p->reviews);
            $p->reviews_count = $revs->count();
            $p->rating = $revs->count() > 0 ? round($revs->avg('rating'), 1) : 0;

            return $p;
        });

        return response()->json([
            'success' => true,
            'status' => 200,
            'data' => $products
        ], 200);
    }

    /**
     * 🆕 Store new product with multiple images
     */
    /**
     * 🆕 Store new product with multiple images
     */
    public function store(Request $request)
    {
        // Resolve category_id if string category name passed
        $categoryId = $request->input('category_id');
        if (!$categoryId && $request->input('category')) {
            $cat = Category::where('name', $request->input('category'))->first();
            $categoryId = $cat ? $cat->id : Category::first()?->id;
        }
        if (!$categoryId) {
            $categoryId = Category::first()?->id ?? 1;
        }

        // Resolve brand_id if empty
        $brandId = $request->input('brand_id');
        if (!$brandId) {
            $brandId = Brand::first()?->id ?? 1;
        }

        $name = $request->input('name') ?? $request->input('title');
        $basePrice = $request->input('base_price') ?? $request->input('price');
        $stockQuantity = $request->input('stock_quantity') ?? $request->input('stock') ?? 10;
        $sku = $request->input('sku') ?? ('BLN-' . strtoupper(substr(md5(time()), 0, 6)));

        $request->merge([
            'category_id'    => $categoryId,
            'brand_id'       => $brandId,
            'name'           => $name,
            'base_price'     => $basePrice,
            'stock_quantity' => $stockQuantity,
            'sku'            => $sku,
        ]);

        $validator = Validator::make($request->all(), [
            'category_id'    => 'required|exists:categories,id',
            'brand_id'       => 'nullable|exists:brands,id',
            'name'           => 'required|string|max:255',
            'sku'            => 'required|string|max:100|unique:products,sku',
            'description'    => 'nullable|string',
            'base_price'     => 'required|numeric|min:0',
            'stock_quantity' => 'required|integer|min:0',
            'weight'         => 'nullable|numeric|min:0',
            'is_seasonal'    => 'nullable|boolean',
            'status'         => 'nullable|string',
        ]);

        if ($validator->fails()) {
            return response()->json([
                'success' => false,
                'status'  => 400,
                'message' => $validator->errors()->first(),
                'errors'  => $validator->errors()
            ], 400);
        }

        $product = Product::create($validator->validated());

        // Handle file upload images
        if ($request->hasFile('images')) {
            foreach ($request->file('images') as $key => $image) {
                $path = $image->store('uploads/products', 'public');
                ProductImage::create([
                    'product_id' => $product->id,
                    'image_url'  => '/storage/' . $path,
                    'is_primary' => $key === 0,
                ]);
            }
        }

        return response()->json([
            'success' => true,
            'message' => 'Product created successfully',
            'data'    => $product->load(['images', 'category'])
        ], 201);
    }

    /**
     * 📦 Show single product with images
     */
    public function show($id)
    {
        $product = Product::with([
            'category.discounts',
            'brand',
            'images',
            'discounts',
            'reviews.user',
            'wishlists.user',
            'orderItems.order'
        ])->find($id);

        if (!$product) {
            return response()->json(['success' => false, 'message' => 'Product not found'], 404);
        }

        $validItems = $product->orderItems ? $product->orderItems->filter(function ($item) {
            return $item->order && $item->order->status !== 'cancelled';
        }) : collect();

        $deliveredItems = $validItems->filter(function ($item) {
            return strtolower($item->order->status) === 'delivered';
        });

        $reservedItems = $validItems->filter(function ($item) {
            return in_array(strtolower($item->order->status), ['pending', 'processing']);
        });

        $product->sales_count = (int) $deliveredItems->sum('quantity');
        $product->sold_count = $product->sales_count;
        $product->reserved_stock = (int) $reservedItems->sum('quantity');
        $product->available_stock = (int) $product->stock_quantity;
        $product->warehouse_stock = (int) ($product->available_stock + $product->reserved_stock);
        unset($product->orderItems);

        $today = date('Y-m-d');
        $activeDisc = collect($product->discounts)->first(function ($d) use ($today) {
            $validFrom = $d->valid_from ? date('Y-m-d', strtotime($d->valid_from)) : null;
            $validTo = $d->valid_to ? date('Y-m-d', strtotime($d->valid_to)) : null;
            return (!$validFrom || $validFrom <= $today) && (!$validTo || $validTo >= $today);
        });

        if (!$activeDisc && $product->category) {
            $activeDisc = collect($product->category->discounts)->first(function ($d) use ($today) {
                $validFrom = $d->valid_from ? date('Y-m-d', strtotime($d->valid_from)) : null;
                $validTo = $d->valid_to ? date('Y-m-d', strtotime($d->valid_to)) : null;
                return (!$validFrom || $validFrom <= $today) && (!$validTo || $validTo >= $today);
            });
        }

        if (!$activeDisc) {
            $storewideDiscount = \App\Models\Discount::whereNull('product_id')
                ->whereNull('category_id')
                ->latest()
                ->first();
            if ($storewideDiscount) {
                $validFrom = $storewideDiscount->valid_from ? date('Y-m-d', strtotime($storewideDiscount->valid_from)) : null;
                $validTo = $storewideDiscount->valid_to ? date('Y-m-d', strtotime($storewideDiscount->valid_to)) : null;
                if ((!$validFrom || $validFrom <= $today) && (!$validTo || $validTo >= $today)) {
                    $activeDisc = $storewideDiscount;
                }
            }
        }

        if ($activeDisc) {
            $rate = floatval($activeDisc->discount_value ?? $activeDisc->discount_percentage ?? 0);
            if ($rate > 0) {
                $originalPrice = floatval($product->base_price);
                $discountedPrice = round($originalPrice * (1 - ($rate / 100)));
                $product->original_price = $originalPrice;
                $product->discount_badge = round($rate) . '% OFF';
                $product->discount_percentage = round($rate);
                $product->discount_valid_to = $activeDisc->valid_to;
                $product->base_price = $discountedPrice;
            }
        }

        $revs = collect($product->reviews);
        $product->reviews_count = $revs->count();
        $product->rating = $revs->count() > 0 ? round($revs->avg('rating'), 1) : 0;

        return response()->json(['success' => true, 'data' => $product], 200);
    }

    /**
     * ✏️ Update product with optional new images
     */
    public function update(Request $request, $id)
    {
        $product = Product::find($id);

        if (!$product) {
            return response()->json(['success' => false, 'message' => 'Product not found'], 404);
        }

        $categoryId = $request->input('category_id');
        if (!$categoryId && $request->input('category')) {
            $cat = Category::where('name', $request->input('category'))->first();
            if ($cat) $categoryId = $cat->id;
        }

        if ($categoryId) $product->category_id = $categoryId;
        if ($request->has('name') || $request->has('title')) $product->name = $request->input('name') ?? $request->input('title');
        if ($request->has('sku')) $product->sku = $request->input('sku');
        if ($request->has('base_price') || $request->has('price')) $product->base_price = $request->input('base_price') ?? $request->input('price');
        if ($request->has('stock_quantity') || $request->has('stock')) $product->stock_quantity = $request->input('stock_quantity') ?? $request->input('stock');
        if ($request->has('description')) $product->description = $request->input('description');
        if ($request->has('is_featured')) $product->is_featured = filter_var($request->input('is_featured'), FILTER_VALIDATE_BOOLEAN);

        $product->save();

        if ($request->hasFile('images')) {
            foreach ($request->file('images') as $key => $image) {
                $path = $image->store('uploads/products', 'public');
                ProductImage::create([
                    'product_id' => $product->id,
                    'image_url'  => '/storage/' . $path,
                    'is_primary' => $product->images()->count() === 0 && $key === 0,
                ]);
            }
        }

        return response()->json([
            'success' => true,
            'message' => 'Product updated successfully',
            'data'    => $product->load(['images', 'category'])
        ], 200);
    }

    /**
     * 🗑️ Soft delete product
     */
    public function destroy($id)
    {
        $product = Product::find($id);

        if (!$product) {
            return response()->json(['success' => false, 'message' => 'Product not found'], 404);
        }

        $product->delete();

        return response()->json(['success' => true, 'message' => 'Product deleted successfully'], 200);
    }

    public function getNewArrivalsLimit()
    {
        $limit = null;
        $path = storage_path('app/settings.json');
        if (file_exists($path)) {
            $data = json_decode(file_get_contents($path), true);
            if (isset($data['new_arrivals_limit']) && intval($data['new_arrivals_limit']) > 0) {
                $limit = intval($data['new_arrivals_limit']);
            }
        }
        return response()->json(['status' => 200, 'new_arrivals_limit' => $limit])
            ->header('Cache-Control', 'no-store, no-cache, must-revalidate')
            ->header('Pragma', 'no-cache');
    }

    public function setNewArrivalsLimit(Request $request)
    {
        $val = $request->input('new_arrivals_limit') ?? $request->json('new_arrivals_limit');
        $limit = intval($val);
        if ($limit < 1) {
            $limit = 10;
        }

        $path = storage_path('app/settings.json');
        $dir = dirname($path);
        if (!is_dir($dir)) {
            mkdir($dir, 0777, true);
        }
        $data = file_exists($path) ? (json_decode(file_get_contents($path), true) ?: []) : [];
        $data['new_arrivals_limit'] = $limit;
        file_put_contents($path, json_encode($data, JSON_PRETTY_PRINT));

        return response()->json(['status' => 200, 'message' => 'Setting updated', 'new_arrivals_limit' => $limit]);
    }
}
