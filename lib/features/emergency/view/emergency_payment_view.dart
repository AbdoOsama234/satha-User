import 'package:flutter/material.dart';
import '../../home/data/tow_provider_model.dart';

class EmergencyPaymentView extends StatefulWidget {
  final TowProvider provider;

  const EmergencyPaymentView({
    super.key,
    required this.provider,
  });

  @override
  State<EmergencyPaymentView> createState() =>
      _EmergencyPaymentViewState();
}

class _EmergencyPaymentViewState
    extends State<EmergencyPaymentView> {

  String? _selectedMethod;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        title: const Text(
          'طريقة الدفع',
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [

          /// ===== Provider Card =====
          Container(
            margin: const EdgeInsets.all(16),
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: const Color(0xFF1C1C1E),
              borderRadius: BorderRadius.circular(22),
              border: Border.all(color: Colors.white12),
            ),
            child: Row(
              children: [

                /// Icon
                CircleAvatar(
                  radius: 28,
                  backgroundColor:
                  Colors.redAccent.withOpacity(0.2),
                  child: const Icon(
                    Icons.local_shipping_rounded,
                    color: Colors.redAccent,
                    size: 28,
                  ),
                ),

                const SizedBox(width: 14),

                /// Name + Coverage
                Expanded(
                  child: Column(
                    crossAxisAlignment:
                    CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.provider.name,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        widget.provider.coverage,
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),

                /// Price
                Text(
                  '${widget.provider.price.toStringAsFixed(0)} ر.س',
                  style: const TextStyle(
                    color: Colors.greenAccent,
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 10),

          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Align(
              alignment: Alignment.centerRight,
              child: Text(
                'اختر طريقة الدفع',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),

          const SizedBox(height: 12),

          /// ===== Payment Options =====
          _paymentOption(
            icon: Icons.money,
            title: 'الدفع كاش',
            subtitle: 'ادفع عند وصول السطحة',
            color: Colors.greenAccent,
            value: 'cash',
          ),

          _paymentOption(
            icon: Icons.credit_card,
            title: 'بطاقة بنكية',
            subtitle: 'Visa / MasterCard',
            color: Colors.blueAccent,
            value: 'card',
          ),

          const Spacer(),

          /// ===== Confirm Button =====
          Padding(
            padding: const EdgeInsets.all(16),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              width: double.infinity,
              height: 58,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor:
                  _selectedMethod == null
                      ? Colors.grey.shade800
                      : Colors.redAccent,
                  shape: RoundedRectangleBorder(
                    borderRadius:
                    BorderRadius.circular(18),
                  ),
                  elevation: 14,
                ),
                onPressed: _selectedMethod == null
                    ? null
                    : () {
                  ScaffoldMessenger.of(context)
                      .showSnackBar(
                    SnackBar(
                      content: Text(
                        'تم اختيار ${_selectedMethod == 'cash' ? 'الدفع كاش' : 'الدفع بالبطاقة'}',
                      ),
                      backgroundColor:
                      Colors.redAccent,
                    ),
                  );
                },
                child: const Text(
                  'تأكيد وتنفيذ الطلب',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                    color: Colors.black,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// ===== Payment Card =====
  Widget _paymentOption({
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
    required String value,
  }) {
    final selected = _selectedMethod == value;

    return GestureDetector(
      onTap: () =>
          setState(() => _selectedMethod = value),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        margin:
        const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: selected
              ? color.withOpacity(0.12)
              : const Color(0xFF1C1C1E),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: selected ? color : Colors.white12,
            width: selected ? 1.5 : 1,
          ),
        ),
        child: Row(
          children: [

            CircleAvatar(
              backgroundColor:
              color.withOpacity(0.2),
              child: Icon(icon, color: color),
            ),

            const SizedBox(width: 14),

            Expanded(
              child: Column(
                crossAxisAlignment:
                CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight:
                      FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),

            if (selected)
              const Icon(
                Icons.check_circle,
                color: Colors.white,
              ),
          ],
        ),
      ),
    );
  }
}
