<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Str;

class CategorySeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        $categories = [
            [
                'id' => 1,
                'name' => 'Salwar Kameez',
                'description' => 'Designer, Embroidered & Printed Salwar Suits',
                'image' => 'https://images.unsplash.com/photo-1583391733956-3750e0ff4e8b?auto=format&fit=crop&w=800&q=80',
                'status' => 1,
            ],
            [
                'id' => 2,
                'name' => 'Saree',
                'description' => 'Georgette, Katan, Silk & Traditional Sarees',
                'image' => 'https://images.unsplash.com/photo-1610030469983-98e550d6193c?auto=format&fit=crop&w=800&q=80',
                'status' => 1,
            ],
            [
                'id' => 3,
                'name' => "Women's Fashion",
                'description' => 'Gowns, Co-Ord Sets & Designer Wear',
                'image' => 'https://images.unsplash.com/photo-1617627143750-d86bc21e42bb?auto=format&fit=crop&w=800&q=80',
                'status' => 1,
            ],
            [
                'id' => 4,
                'name' => 'Modest Fashion',
                'description' => 'Dubai Abayas, Kaftans & Premium Hijabs',
                'image' => 'https://images.unsplash.com/photo-1567401893414-76b7b1e5a7a5?auto=format&fit=crop&w=800&q=80',
                'status' => 1,
            ],
            [
                'id' => 5,
                'name' => 'Jewelry & Accessories',
                'description' => 'Kundan Sets, Diamond Cut Earrings & Bangles',
                'image' => 'https://images.unsplash.com/photo-1535632066927-ab7c9ab60908?auto=format&fit=crop&w=800&q=80',
                'status' => 1,
            ],
            [
                'id' => 6,
                'name' => 'Kurti & Tops',
                'description' => 'Trendy Kurtis & Everyday Fashion Tops',
                'image' => 'https://images.unsplash.com/photo-1515886657613-9f3515b0c78f?auto=format&fit=crop&w=800&q=80',
                'status' => 1,
            ],
            [
                'id' => 7,
                'name' => 'Unstitched Suits',
                'description' => '3-Piece & 4-Piece Premium Unstitched Lawn Collection',
                'image' => 'https://images.unsplash.com/photo-1525507119028-ed4c629a60a3?auto=format&fit=crop&w=800&q=80',
                'status' => 1,
            ],
        ];

        foreach ($categories as $cat) {
            \App\Models\Category::updateOrCreate(
                ['id' => $cat['id']],
                [
                    'name' => $cat['name'],
                    'description' => $cat['description'],
                    'image' => $cat['image'],
                    'status' => $cat['status'],
                ]
            );
        }
    }
}
