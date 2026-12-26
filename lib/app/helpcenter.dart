import 'package:material_ui/material_ui.dart';
import 'package:tech_store/storage/data.dart';

class Helpcenter extends StatelessWidget {
  const Helpcenter({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Help Center"), centerTitle: true),
      body: ListView(
        children: [
          Help.help(
            "How do I track my orders?",
            "Go to Account, then open My Orders to see all your orders.",
          ),
          Help.help(
            "What payment methods are available?",
            "You can choose Cash on Delivery or Card.",
          ),
          Help.help(
            "How long does delivery take?",
            "Your order is expected to arrive within 3 days.",
          ),
          Help.help(
            "How do I change my password?",
            "Go to Account, open Password & Security, and we will email you a reset link.",
          ),
          Help.help(
            "How do I change my profile information?",
            "Go to Account, then open Manage Profile. You can change your name, phone number, and birthday.",
          ),
          Help.help(
            "How do I add a product to my favorites?",
            "Open the product and tap the heart icon.",
          ),
          Help.help(
            "Will my cart be saved if I close the app?",
            "Yes, your cart is saved to your account.",
          ),
          Help.help(
            "I forgot my password. What should I do?",
            "On the Login page, tap Forgot Password and follow the steps sent to your email.",
          ),
          Help.help(
            "How do I switch to dark mode?",
            "Go to Account, then use the Theme option under Settings.",
          ),
          Help.help(
            "Can I change my email?",
            "No, the email is linked to your account and cannot be changed in the app.",
          ),
          Help.help(
            "How do I refresh my orders?",
            "Open My Orders and pull the list down.",
          ),
          Help.help(
            "How do I search for a product?",
            "Tap the search icon on the Home or Categories page and type the product name.",
          ),
          SizedBox(height: 20),
        ],
      ),
    );
  }
}
