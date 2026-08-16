<?php

namespace Database\Seeders;

use App\Models\Product;
use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use Illuminate\Database\Seeder;

class ProductSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        $products = [
            // Category 1: Salwar Kameez
            [
                'name' => 'Royal Embroidered Georgette Salwar Suit',
                'sku' => 'BLN-SLW-001',
                'description' => 'Elegantly crafted georgette suit with intricate zari embroidery and matching dupatta.',
                'price' => 4500,
                'category_id' => 1,
                'image' => 'https://images.unsplash.com/photo-1583391733956-3750e0ff4e8b?auto=format&fit=crop&w=800&q=80',
            ],
            [
                'name' => 'Designer Silk Anarkali Suit',
                'sku' => 'BLN-ANK-003',
                'description' => 'Floor-length premium silk Anarkali gown with embellished neckwork.',
                'price' => 8900,
                'category_id' => 1,
                'image' => 'https://images.unsplash.com/photo-1617627143750-d86bc21e42bb?auto=format&fit=crop&w=800&q=80',
            ],
            // Category 2: Saree
            [
                'name' => 'Handloom Jamdani Cotton Saree',
                'sku' => 'BLN-SAR-002',
                'description' => 'Authentic hand-woven traditional Jamdani saree with fine floral motifs.',
                'price' => 6800,
                'category_id' => 2,
                'image' => 'https://images.unsplash.com/photo-1610030469983-98e550d6193c?auto=format&fit=crop&w=800&q=80',
            ],
            [
                'name' => 'Kanchipuram Silk Bridal Saree',
                'sku' => 'BLN-SAR-006',
                'description' => 'Rich heavy silk wedding saree with gold zari border and traditional body motifs.',
                'price' => 12500,
                'category_id' => 2,
                'image' => 'https://images.unsplash.com/photo-1617627143750-d86bc21e42bb?auto=format&fit=crop&w=800&q=80',
            ],
            // Category 3: Women's Fashion
            [
                'name' => 'Rose Pink Evening Gown',
                'sku' => 'BLN-WFM-009',
                'description' => 'Sophisticated layered chiffon gown with delicate embellishments.',
                'price' => 7400,
                'category_id' => 3,
                'image' => 'https://images.unsplash.com/photo-1566174053879-31528523f8ae?auto=format&fit=crop&w=800&q=80',
            ],
            [
                'name' => 'Contemporary Silk Co-Ord Set',
                'sku' => 'BLN-WFM-010',
                'description' => 'Modern 2-piece silk co-ord ensemble for festive gatherings.',
                'price' => 5600,
                'category_id' => 3,
                'image' => 'https://images.unsplash.com/photo-1509631179647-0177331693ae?auto=format&fit=crop&w=800&q=80',
            ],
            // Category 4: Modest Fashion
            [
                'name' => 'Dubai Luxury Black Embroidered Abaya',
                'sku' => 'BLN-MDF-011',
                'description' => 'Flowing Nidha fabric Abaya decorated with hand-stitched lace sleeve detail.',
                'price' => 6200,
                'category_id' => 4,
                'image' => 'https://images.unsplash.com/photo-1567401893414-76b7b1e5a7a5?auto=format&fit=crop&w=800&q=80',
            ],
            [
                'name' => 'Silk Chiffon Hijab & Kaftan Set',
                'sku' => 'BLN-MDF-012',
                'description' => 'Elegant kaftan silhouette featuring matching premium chiffon hijab.',
                'price' => 4800,
                'category_id' => 4,
                'image' => 'https://images.unsplash.com/photo-1585487000160-6ebcfceb0d03?auto=format&fit=crop&w=800&q=80',
            ],
            // Category 5: Jewelry & Accessories
            [
                'name' => 'Royal Kundan Choker Necklace Set',
                'sku' => 'BLN-JWL-013',
                'description' => 'Handcrafted Kundan necklace set with pearl drops and matching earrings.',
                'price' => 3900,
                'category_id' => 5,
                'image' => 'https://images.unsplash.com/photo-1535632066927-ab7c9ab60908?auto=format&fit=crop&w=800&q=80',
            ],
            [
                'name' => 'Gold-Plated Traditional Temple Bangles Set',
                'sku' => 'BLN-JWL-014',
                'description' => 'Classic antique gold finish temple jewelry bangles pair.',
                'price' => 2400,
                'category_id' => 5,
                'image' => 'https://images.unsplash.com/photo-1611591475281-8d9824f2b96f?auto=format&fit=crop&w=800&q=80',
            ],
            // Category 6: Kurti & Tops
            [
                'name' => 'Classic Cotton Block Print Kurti',
                'sku' => 'BLN-KRT-008',
                'description' => 'Hand-block printed pure cotton casual tunic top.',
                'price' => 1850,
                'category_id' => 6,
                'image' => 'https://images.unsplash.com/photo-1515886657613-9f3515b0c78f?auto=format&fit=crop&w=800&q=80',
            ],
            [
                'name' => 'Velvet Touch Festive Kurti Set',
                'sku' => 'BLN-KRT-004',
                'description' => 'Soft velvet kurti paired with comfortable trousers and sheer dupatta.',
                'price' => 3800,
                'category_id' => 6,
                'image' => 'https://images.unsplash.com/photo-1583391733956-3750e0ff4e8b?auto=format&fit=crop&w=800&q=80',
            ],
            // Category 7: Unstitched Suits
            [
                'name' => 'Pastel Floral Chiffon Unstitched 3-Piece',
                'sku' => 'BLN-CHF-005',
                'description' => 'Lightweight breathable chiffon ensemble suitable for custom tailoring.',
                'price' => 3200,
                'category_id' => 7,
                'image' => 'https://images.unsplash.com/photo-1525507119028-ed4c629a60a3?auto=format&fit=crop&w=800&q=80',
            ],
            [
                'name' => 'Embellished Partywear Pakistani Lawn Suit',
                'sku' => 'BLN-LWN-007',
                'description' => 'Premium 3-piece printed lawn set with cutwork lace and digital chiffon dupatta.',
                'price' => 5200,
                'category_id' => 7,
                'image' => 'https://images.unsplash.com/photo-1617627143750-d86bc21e42bb?auto=format&fit=crop&w=800&q=80',
            ],
        ];

        foreach ($products as $index => $item) {
            $p = Product::create([
                'category_id' => $item['category_id'],
                'brand_id' => 1,
                'name' => $item['name'],
                'sku' => $item['sku'],
                'description' => $item['description'],
                'base_price' => $item['price'],
                'stock_quantity' => rand(15, 50),
                'weight' => 60,
                'is_seasonal' => true,
                'seasonal_start_date' => '2025-01-01',
                'seasonal_end_date' => '2025-12-31',
                'status' => 'active',
            ]);

            \App\Models\ProductImage::create([
                'product_id' => $p->id,
                'image_url' => $item['image'],
                'is_primary' => true,
            ]);
        }
    }
}
