<?php

namespace Database\Seeders;
use App\Models\Products;
use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use Illuminate\Database\Seeder;

class ProductsSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        Products::create([
            'name'=>'toamto',
            'price'=>150,
            'category_id'=>2,
            'image'=>'products/tomato.jpg',
            'availability'=>1,
            'description'=>'juicy and fresh',
        ]);
        Products::create([
            'name'=>'Oranges',
            'price'=>200,
            'category_id'=>1,
            'image'=>'products/onions.jpg',
            'availability'=>1,
            'description'=>'juicy',
        ]);
    }
}
