import 'package:flutter/material.dart';

import '../q&a_screen.dart' show AnswerScreen;

class HelpPage extends StatelessWidget {
  HelpPage({super.key});

  final List<Map<String, String>> courseFaqs = [
    {
      'question': 'How do I access my course after purchase?',
      'answer':
          'After your payment is successfully processed, our team will manually verify the transaction. Once verified, the course will be automatically added to your “My Courses” section.\n⏳ Please allow 1–2 hours for this process to complete.',
    },
    {
      'question': 'What is included in the course?',
      'answer':
          'The course includes pre-recorded video lessons that you can watch at your own pace, anytime.',
    },
    {
      'question': 'How long will I have access to the course?',
      'answer':
          'You will have full access to the course for 1 year. During this period, you can watch the videos unlimited times.',
    },
    {
      'question': 'Is this course suitable for beginners?',
      'answer':
          '✅ Yes! This course is perfect for beginners. It covers everything from basic to advanced topics in a simple, step-by-step format.',
    },
    {
      'question': 'Can I upgrade my learning after completing this course?',
      'answer':
          '✅ Yes! After completing this course, you can enroll in the Situation Vocabulary Course to further enhance your speaking skills and fluency.',
    },
  ];
  final List<Map<String, String>> paymentFaqs = [
    {
      'question': 'What payment methods do you accept?',
      'answer':
          'We accept payments only via UPI. Please use any UPI app to scan the QR code provided during checkout to complete your payment.',
    },
    {
      'question': 'How do I complete the payment process?',
      'answer':
          'Follow these simple steps:\n1. Scan the QR code using any UPI app and make the payment\n2. After successful payment, press the "Continue" button\n3. On the next page, upload the payment success screenshot\n4. Your payment will be verified within 1-2 hours',
    },

    {
      'question': 'Do you offer refunds for recorded courses?',
      'answer':
          'No, we don\'t offer refunds for recorded courses as they provide immediate digital access. Please check course details carefully before scanning the QR and making payment.',
    },
  ];
  final List<Map<String, String>> technicalFaqs = [
    {
      'question': 'Video Not Playing - How do I Fix It?',
      'answer':
          'Follow these simple steps:\n1.Check your internet connection strength.\n2.Update the app to latest version.\n3. Restart the app or your device.',
    },
    {
      'question': 'App crashing or freezing - what should I do?',
      'answer': 'Ensure Sufficient Storage space(minimum 1GB free).',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Row(
          children: [
            Icon(Icons.arrow_back),
            SizedBox(width: 10),
            Text(
              "FAQs",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ],
        ),
        toolbarHeight: 60,
        backgroundColor: Colors.grey.shade300,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(15.0),

          child: Column(
            children: [
              Text(
                "Course Related",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 20),
              ListView.separated(
                physics: NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                itemBuilder: (context, index) {
                  return InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => AnswerScreen(
                            valueBool: true,
                            valueListQuestion: courseFaqs[index]["question"]!,
                            valueListAnswer: courseFaqs[index]["answer"]!,
                          ),
                        ),
                      );
                    },
                    child: SizedBox(
                      height: 40,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            courseFaqs[index]['question']!,
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Icon(Icons.arrow_forward_ios, size: 17),
                        ],
                      ),
                    ),
                  );
                },
                separatorBuilder: (context, index) {
                  return Divider(color: Colors.grey.shade200);
                },
                itemCount: courseFaqs.length,
              ),
              SizedBox(height: 20),
              Text(
                "Payment Related",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 20),
              ListView.separated(
                physics: NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                itemBuilder: (context, index) {
                  return InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => AnswerScreen(
                            valueBool: true,
                            valueListQuestion: paymentFaqs[index]["question"]!,
                            valueListAnswer: paymentFaqs[index]["answer"]!,
                          ),
                        ),
                      );
                    },
                    child: SizedBox(
                      height: 40,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            paymentFaqs[index]['question']!,

                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Icon(Icons.arrow_forward_ios, size: 17),
                        ],
                      ),
                    ),
                  );
                },
                separatorBuilder: (context, index) {
                  return Divider(color: Colors.grey.shade200);
                },
                itemCount: paymentFaqs.length,
              ),

              SizedBox(height: 20),
              Text(
                "Technical issue",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 20),
              ListView.separated(
                physics: NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                itemBuilder: (context, index) {
                  return InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => AnswerScreen(
                            valueBool: false,
                            valueListQuestion:  technicalFaqs[index]["question"]!,
                            valueListAnswer:  technicalFaqs[index]["answer"]!,
                          ),
                        ),
                      );
                    },
                    child: SizedBox(
                      height: 40,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                             technicalFaqs[index]['question']!,

                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Icon(Icons.arrow_forward_ios, size: 17),
                        ],
                      ),
                    ),
                  );
                },
                separatorBuilder: (context, index) {
                  return Divider(color: Colors.grey.shade200);
                },
                itemCount:  technicalFaqs.length,
              ),
              SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}

