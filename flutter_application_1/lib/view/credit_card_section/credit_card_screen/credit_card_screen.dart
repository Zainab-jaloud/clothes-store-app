import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_application_1/controllers/root_detection_controller.dart';
import 'package:flutter_application_1/core/constants/app_colors.dart';
import 'package:flutter_application_1/core/constants/app_text_style.dart';
import 'package:flutter_application_1/core/router/app_routes.dart';
import 'package:flutter_application_1/core/services/notifications_services/notification_service.dart';
import 'package:flutter_application_1/view/credit_card_section/widgets/card_number_format.dart';
import 'package:flutter_application_1/view/credit_card_section/widgets/credit_card_shape.dart';
import 'package:flutter_application_1/view/credit_card_section/widgets/cvv_text_field.dart';
import 'package:flutter_application_1/widget/app_button.dart';
import 'package:flutter_application_1/widget/app_text_form_field.dart';
import 'package:get/get.dart';

class AddCard extends StatefulWidget {
  const AddCard({
    super.key,
    this.cardNumber,
    this.userCard,
    this.cardExp,
    this.cardCvv,
  });

  final String? cardNumber;
  final String? cardExp;
  final String? cardCvv;
  final String? userCard;

  @override
  State<AddCard> createState() => _AddCardState();
}

class _AddCardState extends State<AddCard> {
  final TextEditingController _customName = TextEditingController();
  final TextEditingController _cardNumber = TextEditingController();
  final TextEditingController _cardCvv = TextEditingController();
  final TextEditingController _cardExp = TextEditingController();

  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();

    _cardNumber.text = widget.cardNumber ?? '';
    _customName.text = widget.userCard ?? '';
    _cardExp.text = widget.cardExp ?? '';
    _cardCvv.text = widget.cardCvv ?? '';

    _cardNumber.addListener(() {
      setState(() {});
    });
  }

  @override
  void dispose() {
    _customName.dispose();
    _cardNumber.dispose();
    _cardCvv.dispose();
    _cardExp.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: InkWell(
          onTap: () {
            Get.offAllNamed(AppRoutes.home);
          },
          child: const Icon(Icons.arrow_back),
        ),
        title: Text(
          'Favorite',
          style: AppTextStyle.title.copyWith(
            fontSize: 17,
            color: AppColors.titleColor,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                CridetCardShap(
                  cardNumber: _cardNumber,
                  cardName: _customName,
                  cardExp: _cardExp,
                ),

                const SizedBox(height: 40),

                AuthTextField(
                  controller: _customName,
                  labelText: 'Name',
                  hintText: 'Brooklyn Simmons',
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Please enter your name';
                    }

                    if (RegExp(r'\d').hasMatch(value)) {
                      return 'Name must not contain numbers';
                    }

                    return null;
                  },
                  icon: '',
                ),

                const SizedBox(height: 16),

                AuthTextField(
                  controller: _cardNumber,
                  labelText: 'Card Number',
                  hintText: '1234************',
                  inputFormatters: [
                    CardNumberFormatter(),
                    LengthLimitingTextInputFormatter(22),
                  ],
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter card number';
                    }

                    final digitsOnly = value.replaceAll('  ', '');

                    if (digitsOnly.length < 16) {
                      return 'Card number must be 16 digits';
                    }

                    return null;
                  },
                  icon: '',
                ),

                const SizedBox(height: 16),

                Row(
                  children: [
                    Expanded(
                      child: CvvTextField(
                        label: 'Expired',
                        controller: _cardExp,
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Please enter Expired';
                          }

                          return null;
                        },
                      ),
                    ),

                    const SizedBox(width: 16),

                    Expanded(
                      child: CvvTextField(
                        label: 'Cvv',
                        controller: _cardCvv,
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Please enter CVC';
                          }

                          return null;
                        },
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 55),

                AppButton(
                  title: 'USE THIS CARD',
                 
ontap: () async {
  // 1. Validate payment form
  if (!_formKey.currentState!.validate()) {
    Get.toNamed(AppRoutes.error);
    return;
  }

  if (!mounted) return;

  // 2. Check device security
  final isSafe = await Get.find<RootDetectionController>()
      .checkDeviceSecurity();

  if (!mounted) return;

  // 3. Block payment if device is rooted or check failed
  if (!isSafe) {
    Get.defaultDialog(
      title: 'Security Warning',
      middleText:
          'Payment is blocked because your device is rooted or its security could not be verified.',
      textConfirm: 'OK',
      onConfirm: () => Get.back(),
    );
    return;
  }

  // 4. Continue only if device is safe
  await Get.find<NotificationService>().sendNotification(
    title: 'Payment Successful',
    body: 'Your payment has been completed successfully!',
  );

  if (!mounted) return;

  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(
      content: Text('payment successful!'),
      duration: Duration(seconds: 2),
    ),
  );

  Get.offAllNamed(AppRoutes.congrats);
},

                  icon: false,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}