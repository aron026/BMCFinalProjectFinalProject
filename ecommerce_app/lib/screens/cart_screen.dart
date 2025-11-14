import 'package:ecommerce_app/providers/cart_provider.dart';
import 'package:ecommerce_app/screens/payment_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// IMPORT YOUR VEGAN COLORS (same as main.dart)
const Color kVeganGreen = Color(0xFF4CAF50);
const Color kDarkLeafGreen = Color(0xFF2E7D32);
const Color kSoftBeige = Color(0xFFF7F5E6);
const Color kCarrotOrange = Color(0xFFFF9F45);
const Color kEarthBrown = Color(0xFF795548);

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Your Cart"),
        centerTitle: true,
      ),

      body: Column(
        children: [

          // 🧺 CART ITEMS
          Expanded(
            child: cart.items.isEmpty
                ? const Center(
                    child: Text(
                      "Your cart is empty.",
                      style: TextStyle(
                        fontSize: 18,
                        color: kEarthBrown,
                      ),
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.all(12),
                    itemCount: cart.items.length,
                    itemBuilder: (context, index) {
                      final item = cart.items[index];

                      return Card(
                        elevation: 1,
                        margin: const EdgeInsets.only(bottom: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: Row(
                            children: [
                              // 🍃 Item Icon
                              CircleAvatar(
                                backgroundColor: kVeganGreen.withOpacity(0.15),
                                child: Text(
                                  item.name[0],
                                  style: const TextStyle(
                                    color: kDarkLeafGreen,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),

                              const SizedBox(width: 12),

                              // 📦 Item info
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      item.name,
                                      style: const TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                        color: kEarthBrown,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      "Qty: ${item.quantity}",
                                      style: TextStyle(
                                        color: Colors.grey[700],
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              // PRICE + DELETE BUTTON
                              Column(
                                children: [
                                  Text(
                                    "₱${(item.price * item.quantity).toStringAsFixed(2)}",
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: kDarkLeafGreen,
                                    ),
                                  ),
                                  IconButton(
                                    icon: const Icon(Icons.delete, color: Colors.red),
                                    onPressed: () => cart.removeItem(item.id),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),

          // 🧾 PRICE SUMMARY CARD
          Card(
            margin: const EdgeInsets.all(16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  _buildPriceLine("Subtotal:", cart.subtotal),
                  const SizedBox(height: 8),
                  _buildPriceLine("VAT (12%):", cart.vat),
                  const Divider(height: 20, thickness: 1),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "Total:",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: kEarthBrown,
                        ),
                      ),
                      Text(
                        "₱${cart.totalPriceWithVat.toStringAsFixed(2)}",
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: kVeganGreen,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          // 🌱 PROCEED BUTTON
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                minimumSize: const Size.fromHeight(55),
                backgroundColor: kVeganGreen,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              onPressed: cart.items.isEmpty
                  ? null
                  : () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              PaymentScreen(totalAmount: cart.totalPriceWithVat),
                        ),
                      );
                    },
              child: const Text(
                "Proceed to Payment",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Helper: Price Row
  Widget _buildPriceLine(String title, double value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(fontSize: 16, color: kEarthBrown),
        ),
        Text(
          "₱${value.toStringAsFixed(2)}",
          style: const TextStyle(fontSize: 16, color: kDarkLeafGreen),
        ),
      ],
    );
  }
}
