
import 'dart:convert';

import 'package:flutter_dotenv/flutter_dotenv.dart';
import  'package:http/http.dart' as http;

Future<Map<String, dynamic>> createPaymentIntent({
  required String currency,
  required String amount,
}) async {
  try {
    final url = Uri.parse('https://api.stripe.com/v1/payment_intents');
    final secretKey = dotenv.env["STRIPE_SECRET_KEY"]!;
    

    final body = {
      'amount': (double.parse(amount) * 100).toStringAsFixed(0), 
      'currency': currency.toLowerCase(),
      'automatic_payment_methods[enabled]': 'true',
      'description': "Athenos fitness app",
    };

    final response = await http.post(url,
        headers: {
          "Authorization": "Bearer $secretKey",
          'Content-Type': 'application/x-www-form-urlencoded'
        },
        body: body);

    if (response.statusCode == 200) {
      var json = jsonDecode(response.body);
      return json;
    } else {
      throw Exception('Failed to create payment intent: ${response.body}');
    }
  } catch (e) {
    print("Error creating payment intent: $e");
    rethrow;
  }
}