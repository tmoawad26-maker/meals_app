import 'package:flutter/material.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:meals_app/core/utils/custom_box_shadow.dart';
import 'package:meals_app/helper/show_alert_dialog.dart';
import '../../../../core/global/theme/app_colors/app_colors_light.dart';
import '../../../product/ui/widgets/payment_widget.dart';
import '../widgets/calculate_total_price_order.dart';
import '../widgets/custom_payment_methods.dart';
import '../widgets/estimate_delivery_time.dart';
import '../widgets/order_details.dart';
import '../widgets/save_payment_order.dart';
import '../widgets/title_order_widget.dart';

class CheckoutView extends StatelessWidget {
  const CheckoutView({super.key});

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
     appBar: AppBar(),
      body:  SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Gap(15),
            const TitleOrderWidget(title: 'Order summary',),
            const Gap(16),
            const OrderDetails(orderDetails: 'Order',price: 16.48),
            const Gap(16),
            const OrderDetails(orderDetails: 'Taxes', price: 0.3,
            ),
            const Gap(16),
            const OrderDetails(orderDetails: 'Delivery fees', price: 1.5,),
              const Gap(10),
              const Divider(
                indent: 40,
                endIndent: 40,
                thickness: 1,
              ),
            const Gap(10),
           const CalculateTotalPriceOrder(totalPrice: 18.9, title:  'Total:'),
            const Gap(12),
            const EstimateDeliveryTime(
                delivery: 'Estimated delivery time:',
                estimateDeliveryTime: '15 - 30 mins'
            ),
            const Gap(40),
            const TitleOrderWidget(title: 'Payment methods'),
            const Gap(20),
           Padding(
             padding: const EdgeInsets.only(top: 16),
             child: CustomBoxShadow(widgetName: CustomPaymentMethods(
               listTileColor:   const Color(0xff3C2F2F),
               textTitleColor: Colors.white,
               image: 'assets/images/doller_image.png',
               icon: Icon(
                 Icons.radio_button_checked ,
                 color: AppColorsLight.kTextFormFieldColor,),
               imageWidth: 72,
               imageHeight: 72,
               title: 'Cash on Delivery',
             ),
             ),
           ),
            const Gap(10),
            const Padding(
              padding: EdgeInsets.only(top: 16),
              child: CustomPaymentMethods(
                   listTileColor:  Color(0xffF3F4F6),
                  icon: Icon(Icons.radio_button_off,),
                  title: 'Debit Card',
                  subTitle: '3566 **** **** 0505',
                  textTitleColor: Color(0xff3C2F2F),
                  image: 'assets/images/visa_image.png',
                  textSubTitleColor: Color(0xff808080),
                  imageWidth: 83,
                  imageHeight: 33.2,
              ),
            ),
            const Gap(10),
            const SavePaymentOrder(),
            const Gap(100),
            PaymentWidget(
                title: 'total price',
                color: const Color(0xff808080),
                totalPrice: 18.19,
                text: 'Pay Now',
                onPressed: (){
                  showDialogAlert(context);
                }
            )
          ],
        ),
      ),
    );
  }
}










