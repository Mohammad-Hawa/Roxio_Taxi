import 'package:flutter/material.dart';
import 'package:roxio_taxi/ui/shared/colors.dart';

class CreditCardPaymentScreen extends StatefulWidget {
  @override
  _CreditCardPaymentScreenState createState() =>
      _CreditCardPaymentScreenState();
}

class _CreditCardPaymentScreenState extends State<CreditCardPaymentScreen> {
  final _cardNumberController = TextEditingController();
  final _expiryDateController = TextEditingController();
  final _cvvController = TextEditingController();

  @override
  void dispose() {
    _cardNumberController.dispose();
    _expiryDateController.dispose();
    _cvvController.dispose();
    super.dispose();
  }

  // دالة للتأكيد على الدفع
  void _processPayment() {
    if (_cardNumberController.text.isNotEmpty &&
        _expiryDateController.text.isNotEmpty &&
        _cvvController.text.isNotEmpty) {
      // هنا يمكنك تنفيذ عملية الدفع الفعلية باستخدام خدمة الدفع (مثل Stripe أو Razorpay)
      // لكن هنا سنعرض فقط رسالة تأكيد الدفع
      showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: Text('تم الدفع بنجاح'),
            content: Text('تم معالجة الدفع باستخدام البطاقة الائتمانية.'),
            actions: <Widget>[
              TextButton(
                child: Text('موافق'),
                onPressed: () {
                  Navigator.of(context).pop();
                },
              ),
            ],
          );
        },
      );
    } else {
      // إذا كانت الحقول فارغة
      showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: Text('خطأ'),
            content: Text('يرجى إدخال جميع التفاصيل بشكل صحيح.'),
            actions: <Widget>[
              TextButton(
                child: Text('موافق'),
                onPressed: () {
                  Navigator.of(context).pop();
                },
              ),
            ],
          );
        },
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('دفع باستخدام البطاقة الائتمانية'),
        backgroundColor: Colors.indigo[900],
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 30.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'أدخل تفاصيل بطاقتك الائتمانية',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.indigo[900],
                ),
              ),
              SizedBox(height: 20),
              // رقم البطاقة
              _buildTextField(
                controller: _cardNumberController,
                label: 'رقم البطاقة الائتمانية',
                hintText: 'XXXX XXXX XXXX XXXX',
                icon: Icons.credit_card,
                inputType: TextInputType.number,
              ),
              SizedBox(height: 20),
              // تاريخ الانتهاء ورمز CVV
              Row(
                children: [
                  Expanded(
                    child: _buildTextField(
                      controller: _expiryDateController,
                      label: 'تاريخ الانتهاء',
                      hintText: 'MM/YY',
                      icon: Icons.calendar_today,
                      inputType: TextInputType.number,
                    ),
                  ),
                  SizedBox(width: 20),
                  Expanded(
                    child: _buildTextField(
                      controller: _cvvController,
                      label: 'رمز CVV',
                      hintText: 'XXX',
                      icon: Icons.lock,
                      inputType: TextInputType.number,
                      obscureText: true,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 30),
              // زر الدفع
              Center(
                child: ElevatedButton(
                  onPressed: _processPayment,
                  style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.blackcolor,
                    padding: EdgeInsets.symmetric(horizontal: 100, vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: Text(
                    'تأكيد الدفع',
                    style: TextStyle(fontSize: 18),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // دالة لبناء حقول النصوص
  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required String hintText,
    required IconData icon,
    required TextInputType inputType,
    bool obscureText = false,
  }) {
    return TextField(
      controller: controller,
      obscureText: obscureText,
      keyboardType: inputType,
      decoration: InputDecoration(
        labelText: label,
        hintText: hintText,
        prefixIcon: Icon(icon, color: Colors.indigo[900]),
        filled: true,
        fillColor: Colors.grey[100],
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}


