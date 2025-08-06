import 'package:flutter/material.dart';
import 'package:omnispeak/pallete.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
 class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('OmniSpeak'),
        leading: IconButton(
          icon: const Icon(Icons.menu),
          onPressed: () {
            // Handle menu button press
          },
        ),
        centerTitle: true,
        backgroundColor: Pallete.whiteColor,
      ),
      body: Column(
        children: [
          //
          Stack(
            children: [
              Center(
                child: Container(
                  height: 120,
                  width: 120,
                  margin: EdgeInsets.only(top: 4),
                  decoration: const BoxDecoration(
                    color: Pallete.assistantCircleColor,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
              Container(
                height: 124,
                decoration:BoxDecoration(
                  shape: BoxShape.circle,
                  image: DecorationImage(
                    image: AssetImage('assets/images/virtualAssistant.png'),
                    // fit: BoxFit.cover,
                  ),
                ),
              ),
            ],
          ),
          //chat bubble
          Container(
            padding: EdgeInsets.symmetric(horizontal: 20.h, vertical: 10.w),
            margin: EdgeInsets.symmetric(horizontal: 40.h).copyWith(top: 30.h),
            decoration: BoxDecoration(
              border: Border.all(
                color: Pallete.borderColor,
                width: 2,
              ),
              borderRadius: BorderRadius.circular(20.r).copyWith(
                topLeft: Radius.zero,
              ),
            ),
            child: Padding(
              padding: EdgeInsets.symmetric(vertical:10.h),
              child: Text(
                'Hello, How can I help you today?',
                style: TextStyle(
                  fontFamily: 'Cera Pro',
                  fontSize: 25.sp,
                  color: Pallete.mainFontColor,
                ),
              ),
            ),
          ),
          //suggestions
          Container(
            padding: EdgeInsets.all(10.h),
            alignment: Alignment.centerLeft,
            margin: EdgeInsets.only(left: 22.h, top: 10.h),
            child: Text('Some suggestions to get you started:',
              style: TextStyle(
                fontFamily: 'Cera Pro',
                fontSize: 20.sp,
                fontWeight: FontWeight.bold,
                color: Pallete.mainFontColor,
              ),
            ),
          ),
        ],
      ),
    );
  }
}