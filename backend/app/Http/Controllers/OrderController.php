<?php

namespace App\Http\Controllers;

use App\Models\Orders;
use Illuminate\Http\Request;

class OrderController extends Controller
{
    public function index()
    {
        $orders = Orders::all();
        return response()->json($orders);
    }

    public function getOrderPerUser($id)
    {
        $orders = Orders::with('product')->where('user_id', $id)->get();
        return response()->json($orders);
    }

    /**
     * Store a newly created resource in storage.
     */
    public function store(Request $request)
    {
        $validated = $request->validate([
            'user_id' => 'required|integer|exists:users,id',
            'products' => 'required|array|min:1',
            'products.*.product_id' => 'required|integer|exists:products,id',
            'products.*.quantity' => 'required|integer|min:1',
        ]);

        try {
            foreach ($validated['products'] as $product) {
                $order = new Orders();
                $order->product_id = $product['product_id'];
                $order->user_id = $validated['user_id'];
                $order->quantity = $product['quantity'];
                $order->order_status = 1;
                $order->save();
            }

            return response()->json([
                'message' => 'Order created successfully!',
            ], 201);
        } catch (\Exception $exception) {
            return response()->json([
                'message' => 'Order creation failed',
                'error' => $exception->getMessage(),
            ], 500);
        }
    }

    /**
     * Display the specified resource.
     */
    public function show(Orders $order)
    {
        return response()->json($order);
    }

    /**
     * Update the specified resource in storage.
     */
    public function update(Request $request, Orders $order)
    {
        //
    }

    /**
     * Remove the specified resource from storage.
     */
    public function destroy(Orders $order)
    {
        $order->delete();
        return response()->json(['message' => 'Order deleted successfully']);
    }
}