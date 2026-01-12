const {onRequest} = require("firebase-functions/v2/https");
const admin = require("firebase-admin");

admin.initializeApp();

exports.revenueCatWebhook = onRequest(async (req, res) => {
  try {
    const event = req.body.event;

    if (!event) {
      return res.status(400).send("No event");
    }

    const eventType = event.type;
    const uid = event.app_user_id; // Firebase UID
    const productId = event.product_id; // course id

    console.log("Event:", eventType, uid, productId);

    if (
      eventType === "INITIAL_PURCHASE" ||
      eventType === "NON_RENEWING_PURCHASE"
    ) {
      await admin.firestore()
          .collection("UserData")
          .doc(uid)
          .set(
              {
                purchasedCourses: {
                  [productId]: true,
                },
                contentPurchase: true,
              },
              {merge: true},
          );
    }

    return res.status(200).send("OK");
  } catch (e) {
    console.error(e);
    return res.status(500).send("Error");
  }
});

