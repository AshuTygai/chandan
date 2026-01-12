import 'package:flutter/material.dart';
import 'package:purchases_flutter/purchases_flutter.dart';

// class RevenueCatTestScreen extends StatefulWidget {
//   @override
//   State<RevenueCatTestScreen> createState() => _RevenueCatTestScreenState();
// }
//
// class _RevenueCatTestScreenState extends State<RevenueCatTestScreen> {
//
//   String offeringBenginner = "lifetime" ;
//   String offeringAdvance = "lifetimeadvance" ;
//   String offeringVocaub = "lifetime_vocuab" ;
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text("RevenueCat Test")),
//       body: Center(
//         child: Column(
//           children: [
//             ElevatedButton(
//               child: Text("Buy Lifetime Course"),
//               onPressed: () async {
//                 openModelBottomSheet(offerings: offeringBenginner);
//               },
//             ),
//             SizedBox(height: 10,),
//             ElevatedButton(
//               child: Text("Buy advance Course"),
//               onPressed: () async {
//                 openModelBottomSheet(offerings: offeringAdvance);
//               },
//             ),
//             SizedBox(height: 10,),
//             ElevatedButton(
//               child: Text("Buy vocaub Course"),
//               onPressed: () async {
//                 openModelBottomSheet(offerings: offeringVocaub);
//               },
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
// }

Future<Offering> getOffer({required String offer}) async {
  final offerings = await Purchases.getOfferings();
  final offering = offerings.all[offer];
  return offering!;
}

void openModelBottomSheet({
  required String offerings,
  required BuildContext context,
  required String tittle,
  required String price,
  required String ImageData,
}) async {
  var offer = await getOffer(offer: offerings);
  final availablePackages = offer.lifetime;
  print(" yhe mera packages = $availablePackages");

  StoreProduct storeProduct = availablePackages!.storeProduct;

  showModalBottomSheet(
    isDismissible: false,
    enableDrag: false,
    barrierLabel: "",
    context: context,

    builder: (context) {
      return Container(
        height: 500,

        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: Colors.white,
        ),
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              // Container(
              //     height: 8, width: 100,
              //   decoration: BoxDecoration(
              //     color: Colors.grey,
              //     borderRadius: BorderRadius.circular(10),
              //   ),
              // ),
              ClipRRect(
                borderRadius: BorderRadius.circular(20),

                child: Image.network(
                   ImageData,
                  width: double.infinity,
                ),
              ),
              SizedBox(height: 20),
              RichText(
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: "Course Name : ",
                      style: TextStyle(
                        fontSize: 18,
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    TextSpan(
                      text: "$tittle.",
                      style: TextStyle(fontSize: 18, color: Colors.black),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 10),
              RichText(
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: "Fees",
                      style: TextStyle(
                        fontSize: 18,
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    TextSpan(
                      text: " :  ₹${price}/",
                      style: TextStyle(fontSize: 18, color: Colors.black),
                    ),
                    TextSpan(
                      text: "Includes Tax. ",
                      style: TextStyle(fontSize: 15, color: Colors.black),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 30),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(
                    height: 40,
                    width: 150,

                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.yellow.shade100,
                        foregroundColor: Colors.black,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      onPressed: () async {
                        Navigator.pop(context);
                        // PurchaseParams purchaseParams = PurchaseParams.package(
                        //   availablePackages,
                        // );
                        // await Purchases.purchase(purchaseParams);
                      },
                      child: Text(
                        "Cancel",
                        style: TextStyle(fontSize: 16, color: Colors.black),
                      ),
                    ),
                  ),
                  SizedBox(width: 10),
                  SizedBox(
                    height: 40,
                    width: 150,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.yellow,
                        foregroundColor: Colors.black,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      onPressed: () async {
                        PurchaseParams purchaseParams = PurchaseParams.package(
                          availablePackages,
                        );
                        await Purchases.purchase(purchaseParams);
                      },
                      child: Text(
                        "Confirm",
                        style: TextStyle(fontSize: 18, color: Colors.black),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      );
    },
  );
}
