<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\Hash;
use App\Models\User;
use App\Models\Brand;
use App\Models\Category;
use App\Models\Product;
use App\Models\ProductImage;
use App\Models\Order;
use App\Models\OrderItem;
use App\Models\ShippingMethod;
use App\Models\OrderShipping;
use App\Models\Review;

class BlunelSeeder extends Seeder
{
    public function run(): void
    {
        // 1. Seed Users - Clean database to keep ONLY TWO ACCOUNTS
        User::query()->delete();

        $admin = User::create([
            'email' => 'admin@gmail.com',
            'name' => 'Admin User',
            'password' => Hash::make('11111111'),
            'role' => 'admin',
        ]);

        $customer = User::create([
            'email' => 'customer@gmail.com',
            'name' => 'Customer User',
            'password' => Hash::make('11111111'),
            'role' => 'customer',
        ]);

        // 2. Seed Brand
        $brand = Brand::firstOrCreate(
            ['name' => 'Blunel'],
            ['status' => 1]
        );

        // 3. Seed Shipping Methods
        $insideDhaka = ShippingMethod::updateOrCreate(
            ['name' => 'Inside Dhaka'],
            ['description' => 'Delivery within Dhaka city (24-48 hours)', 'fee' => 80.00]
        );

        $outsideDhaka = ShippingMethod::updateOrCreate(
            ['name' => 'Outside Dhaka'],
            ['description' => 'Delivery across all Bangladesh districts (2-4 days)', 'fee' => 150.00]
        );

        // 4. Seed Categories
        $categoriesData = [
            [
                'name' => 'Salwar Kameez',
                'description' => 'Designer, Embroidered & Printed Salwar Suits',
                'image' => 'https://images.unsplash.com/photo-1583391733956-3750e0ff4e8b?auto=format&fit=crop&w=600&q=80',
            ],
            [
                'name' => 'Saree',
                'description' => 'Georgette, Katan, Silk & Traditional Sarees',
                'image' => 'https://images.unsplash.com/photo-1610030469983-98e550d6193c?auto=format&fit=crop&w=600&q=80',
            ],
            [
                'name' => "Women's Fashion",
                'description' => 'Gowns, Co-Ord Sets & Designer Wear',
                'image' => 'https://images.unsplash.com/photo-1617627143750-d86bc21e42bb?auto=format&fit=crop&w=600&q=80',
            ],
            [
                'name' => 'Modest Fashion',
                'description' => 'Dubai Abayas, Kaftans & Premium Hijabs',
                'image' => 'https://images.unsplash.com/photo-1567401893414-76b7b1e5a7a5?auto=format&fit=crop&w=600&q=80',
            ],
            [
                'name' => 'Jewelry & Accessories',
                'description' => 'Kundan Sets, Diamond Cut Earrings & Bangles',
                'image' => 'https://images.unsplash.com/photo-1535632066927-ab7c9ab60908?auto=format&fit=crop&w=600&q=80',
            ],
            [
                'name' => 'Kurti & Tops',
                'description' => 'Trendy Kurtis & Everyday Tops',
                'image' => 'https://images.unsplash.com/photo-1583391733956-3750e0ff4e8b?auto=format&fit=crop&w=600&q=80',
            ],
            [
                'name' => 'Unstitched Suits',
                'description' => '3-Piece & 4-Piece Unstitched Collection',
                'image' => 'https://images.unsplash.com/photo-1617627143750-d86bc21e42bb?auto=format&fit=crop&w=600&q=80',
            ],
        ];

        $categories = [];
        foreach ($categoriesData as $catData) {
            $cat = Category::updateOrCreate(
                ['name' => $catData['name']],
                [
                    'description' => $catData['description'],
                    'image' => $catData['image'],
                    'status' => 1,
                ]
            );
            $categories[$catData['name']] = $cat->id;
        }

        // 5. Seed Products
        $productsData = [
            [
                'name' => 'Premium Embroidered Shiffon Georgette 4-Piece AR-505',
                'category' => 'Salwar Kameez',
                'price' => 1245,
                'stock' => 24,
                'sku' => 'AR-505-PST',
                'image' => 'https://images.unsplash.com/photo-1617627143750-d86bc21e42bb?auto=format&fit=crop&w=600&q=80',
                'description' => 'Gorgeous 4-Piece Embroidered Shiffon Georgette suit set with heavy embroidery on shirt and dupatta.',
            ],
            [
                'name' => 'Georgette Embroidered Saree for Women S-4060',
                'category' => 'Saree',
                'price' => 2690,
                'stock' => 15,
                'sku' => 'S-4060-PEST',
                'image' => 'https://images.unsplash.com/photo-1610030469983-98e550d6193c?auto=format&fit=crop&w=600&q=80',
                'description' => 'Elegant Georgette saree featuring intricate thread embroidery work with unstitched blouse piece.',
            ],
            [
                'name' => "Luxury Women's Gowns | Perfect for Every Occasion AR-826",
                'category' => "Women's Fashion",
                'price' => 3250,
                'stock' => 10,
                'sku' => 'AR-826-BIS',
                'image' => 'https://images.unsplash.com/photo-1566174053879-31528523f8ae?auto=format&fit=crop&w=600&q=80',
                'description' => 'High-end designer gown made from premium Silk blend fabric with shimmering zardozi highlights.',
            ],
            [
                'name' => 'Premium Soft Cotton Digital Print 3-Piece Salwar Kameez',
                'category' => 'Salwar Kameez',
                'price' => 1550,
                'stock' => 30,
                'sku' => 'CP-301-DIG',
                'image' => 'https://images.unsplash.com/photo-1515886657613-9f3515b0c78f?auto=format&fit=crop&w=600&q=80',
                'description' => '100% breathable summer cotton 3-piece suit with vibrant digital floral printing.',
            ],
            [
                'name' => 'Embroidered Georgette Sharara Suit Set AR-84',
                'category' => 'Salwar Kameez',
                'price' => 2890,
                'stock' => 18,
                'sku' => 'AR-84-BK',
                'image' => 'https://images.unsplash.com/photo-1617627143750-d86bc21e42bb?auto=format&fit=crop&w=600&q=80',
                'description' => 'Partywear flared Sharara suit set with mirror work detailing and organza dupatta.',
            ],
            [
                'name' => 'Casual Embroidered Kaftan Set – CEY Fabric',
                'category' => 'Modest Fashion',
                'price' => 1850,
                'stock' => 20,
                'sku' => 'KFT-102-CEY',
                'image' => 'https://images.unsplash.com/photo-1567401893414-76b7b1e5a7a5?auto=format&fit=crop&w=600&q=80',
                'description' => 'Relaxed fit embroidered kaftan dress crafted from non-iron CEY crushed fabric.',
            ],
            [
                'name' => 'Elegant Bloom Popcorn 1 Piece Gown | LB-1101',
                'category' => "Women's Fashion",
                'price' => 1450,
                'stock' => 25,
                'sku' => 'LB-1101-POP',
                'image' => 'https://images.unsplash.com/photo-1583391733956-3750e0ff4e8b?auto=format&fit=crop&w=600&q=80',
                'description' => 'Stylish 1-piece gown in popcorn textured stretch fabric with belt tie.',
            ],
            [
                'name' => 'Green Georgette Saree with Golden Embroidery Work',
                'category' => 'Saree',
                'price' => 2450,
                'stock' => 12,
                'sku' => 'SR-502-GRN',
                'image' => 'https://images.unsplash.com/photo-1610030469983-98e550d6193c?auto=format&fit=crop&w=600&q=80',
                'description' => 'Royal emerald green Georgette saree with intricate zari borders and pallu.',
            ],
            [
                'name' => 'Premium CEY Fabric Co-Ord Set (Two Piece) | LB-201',
                'category' => "Women's Fashion",
                'price' => 1690,
                'stock' => 22,
                'sku' => 'LB-201-CORD',
                'image' => 'https://images.unsplash.com/photo-1617627143750-d86bc21e42bb?auto=format&fit=crop&w=600&q=80',
                'description' => 'Modern 2-piece top & trousers co-ord set suitable for casual outings.',
            ],
            [
                'name' => 'Georgette Semi Stitched Salwar Suit AR-503',
                'category' => 'Salwar Kameez',
                'price' => 1345,
                'stock' => 28,
                'sku' => 'AR-503-PU',
                'image' => 'https://images.unsplash.com/photo-1583391733956-3750e0ff4e8b?auto=format&fit=crop&w=600&q=80',
                'description' => 'Semi-stitched designer Georgette kameez with heavy neck work and chiffon dupatta.',
            ],
            [
                'name' => 'Katan Silk Traditional Printed Saree ST-902',
                'category' => 'Saree',
                'price' => 3100,
                'stock' => 9,
                'sku' => 'ST-902-KAT',
                'image' => 'https://images.unsplash.com/photo-1610030469983-98e550d6193c?auto=format&fit=crop&w=600&q=80',
                'description' => 'Traditional Bangladeshi Katan silk saree with royal motif weaves.',
            ],
            [
                'name' => 'Dubai Nida Abaya with Matching Hijab MB-301',
                'category' => 'Modest Fashion',
                'price' => 2950,
                'stock' => 14,
                'sku' => 'MB-301-ABY',
                'image' => 'https://images.unsplash.com/photo-1567401893414-76b7b1e5a7a5?auto=format&fit=crop&w=600&q=80',
                'description' => 'Imported Dubai Nida fabric front-open abaya with stone embellished sleeves and hijab.',
            ],
            [
                'name' => 'Premium Pearl Chiffon Instant Hijab Combo Pack',
                'category' => 'Modest Fashion',
                'price' => 890,
                'stock' => 40,
                'sku' => 'HJB-3PK-PRL',
                'image' => 'https://images.unsplash.com/photo-1567401893414-76b7b1e5a7a5?auto=format&fit=crop&w=600&q=80',
                'description' => 'Pack of 3 instant pull-on pearl chiffon hijabs in pastel color combinations.',
            ],
            [
                'name' => 'Elegant Diamond Cut Earrings | ER-2007',
                'category' => 'Jewelry & Accessories',
                'price' => 450,
                'stock' => 50,
                'sku' => 'ER-2007-DMC',
                'image' => 'https://images.unsplash.com/photo-1535632066927-ab7c9ab60908?auto=format&fit=crop&w=600&q=80',
                'description' => 'Lightweight gold-plated diamond cut drop earrings with crystal stones.',
            ],
            [
                'name' => 'Gold Plated Kundan Necklace Set with Earrings',
                'category' => 'Jewelry & Accessories',
                'price' => 1850,
                'stock' => 16,
                'sku' => 'NK-102-KDN',
                'image' => 'https://images.unsplash.com/photo-1535632066927-ab7c9ab60908?auto=format&fit=crop&w=600&q=80',
                'description' => 'Bridal Kundan choker necklace set with pearl drops and matching earrings.',
            ],
            [
                'name' => 'Handcrafted Traditional Jhumka Earrings Box',
                'category' => 'Jewelry & Accessories',
                'price' => 650,
                'stock' => 35,
                'sku' => 'ER-3010-JMK',
                'image' => 'https://images.unsplash.com/photo-1535632066927-ab7c9ab60908?auto=format&fit=crop&w=600&q=80',
                'description' => 'Traditional antique finished oxidized silver Jhumka earrings with meenakari work.',
            ],
        ];

        $createdProducts = [];

        foreach ($productsData as $pData) {
            $catId = $categories[$pData['category']] ?? $categories['Salwar Kameez'];
            
            $prod = Product::updateOrCreate(
                ['sku' => $pData['sku']],
                [
                    'category_id' => $catId,
                    'brand_id' => $brand->id,
                    'name' => $pData['name'],
                    'base_price' => $pData['price'],
                    'stock_quantity' => $pData['stock'],
                    'description' => $pData['description'],
                    'status' => 'active',
                ]
            );

            ProductImage::updateOrCreate(
                ['product_id' => $prod->id, 'image_url' => $pData['image']],
                ['is_primary' => true]
            );

            $createdProducts[] = $prod;
        }
    }
}
