import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../models/product.dart';
import '../widgets/bottom_panel.dart';
import '../widgets/checkout_steps.dart';
import '../widgets/page_header.dart';
import '../widgets/primary_button.dart';
import '../widgets/radio_dot.dart';
import 'order_confirmed_page.dart';

class PaymentPage extends StatefulWidget {
  // Sans total, la page est ouverte depuis le Profil (rien à payer)
  final double? total;
  final int articleCount;

  const PaymentPage({super.key, this.total, this.articleCount = 0});

  @override
  State<PaymentPage> createState() => _PaymentPageState();
}

class _PaymentPageState extends State<PaymentPage> {
  final cardController = TextEditingController(text: '4821 •••• •••• 7390');
  final dateController = TextEditingController(text: '08 / 28');
  final cvvController = TextEditingController(text: '•••');

  // 0 carte, 1 à la livraison, 2 portefeuille mobile
  int selectedMethod = 0;

  @override
  void dispose() {
    cardController.dispose();
    dateController.dispose();
    cvvController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isCheckout = widget.total != null;

    return Scaffold(
      backgroundColor: AppColors.background,
      bottomNavigationBar: BottomPanel(
        child: isCheckout
            ? payPanel(widget.total!)
            : PrimaryButton(
                text: 'Enregistrer',
                onPressed: () {
                  Navigator.pop(context);
                },
              ),
      ),
      body: SafeArea(
        bottom: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const PageHeader(title: 'Paiement'),
              const SizedBox(height: 18),
              if (isCheckout) ...[
                const CheckoutSteps(currentStep: 2),
                const SizedBox(height: 18),
              ],
              const Text(
                'Moyen de paiement',
                style: TextStyle(
                  color: AppColors.black,
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 12),
              paymentMethod(
                index: 0,
                icon: Icons.credit_card,
                title: 'Carte bancaire',
                text: 'Visa, Mastercard, carte nationale',
              ),
              const SizedBox(height: 10),
              paymentMethod(
                index: 1,
                icon: Icons.payments_outlined,
                title: 'Paiement à la livraison',
                text: 'Espèces ou carte au livreur',
              ),
              const SizedBox(height: 10),
              paymentMethod(
                index: 2,
                icon: Icons.account_balance_wallet_outlined,
                title: 'Portefeuille mobile',
                text: 'Payez depuis votre téléphone',
              ),
              const SizedBox(height: 18),
              const Row(
                children: [
                  Icon(
                    Icons.verified_user_outlined,
                    size: 16,
                    color: AppColors.green,
                  ),
                  SizedBox(width: 8),
                  Text(
                    'Paiement 100 % sécurisé et crypté',
                    style: TextStyle(color: AppColors.grey, fontSize: 12),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget paymentMethod({
    required int index,
    required IconData icon,
    required String title,
    required String text,
  }) {
    final isSelected = index == selectedMethod;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedMethod = index;
        });
      },
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: isSelected ? AppColors.green : AppColors.divider,
            width: isSelected ? 1.5 : 1,
          ),
        ),
        child: Column(
          children: [
            Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: isSelected
                        ? AppColors.veryLightGreen
                        : AppColors.softGrey,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    icon,
                    size: 20,
                    color: isSelected ? AppColors.green : AppColors.grey,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          color: AppColors.black,
                          fontSize: 15,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        text,
                        style: const TextStyle(
                          color: AppColors.grey,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                RadioDot(isSelected: isSelected),
              ],
            ),
            // Le formulaire s'affiche seulement pour la carte
            if (index == 0 && isSelected) ...[
              const SizedBox(height: 14),
              cardForm(),
            ],
          ],
        ),
      ),
    );
  }

  Widget cardForm() {
    return Column(
      children: [
        cardField('Numéro de carte', cardController),
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(child: cardField('Expiration', dateController)),
            const SizedBox(width: 10),
            Expanded(child: cardField('CVV', cvvController)),
          ],
        ),
      ],
    );
  }

  Widget cardField(String label, TextEditingController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: AppColors.grey,
            fontSize: 12,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 6),
        TextField(
          controller: controller,
          keyboardType: TextInputType.number,
          style: const TextStyle(
            color: AppColors.black,
            fontSize: 14,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.3,
          ),
          decoration: InputDecoration(
            isDense: true,
            filled: true,
            fillColor: AppColors.fieldBackground,
            contentPadding: const EdgeInsets.all(14),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: AppColors.border),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: AppColors.green),
            ),
          ),
        ),
      ],
    );
  }

  Widget payPanel(double total) {
    const paymentNames = [
      'Carte •••• 7390',
      'À la livraison',
      'Portefeuille mobile',
    ];
    final articles = widget.articleCount > 1 ? 'articles' : 'article';

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                '${widget.articleCount} $articles · livraison incluse',
                style: const TextStyle(color: AppColors.grey, fontSize: 14),
              ),
            ),
            Text(
              formatPrice(total),
              style: const TextStyle(
                color: AppColors.black,
                fontSize: 20,
                fontWeight: FontWeight.w800,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        PrimaryButton(
          // Payé plus tard si c'est à la livraison
          text: selectedMethod == 1
              ? 'Confirmer la commande'
              : 'Payer ${formatPrice(total)}',
          onPressed: () {
            // On ne peut pas revenir au paiement après la confirmation
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(
                builder: (context) => OrderConfirmedPage(
                  total: total,
                  payment: paymentNames[selectedMethod],
                  isPaid: selectedMethod != 1,
                ),
              ),
              (route) => route.isFirst,
            );
          },
        ),
      ],
    );
  }
}
