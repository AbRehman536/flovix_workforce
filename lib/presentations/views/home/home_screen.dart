import 'package:flovix_workforce/presentations/views/auth/login.dart';
import 'package:flovix_workforce/presentations/views/home/tasks.dart';
import 'package:flovix_workforce/utils/app_constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../utils/app_colors.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: AppColors.backgroundColor,
        surfaceTintColor: Colors.transparent,
        iconTheme: IconThemeData(
          color: Colors.black,
          size: 22.sp,
        ),
        actions: [
          Padding(
            padding:  EdgeInsets.only(right: 20.w),
            child: Image.asset(AssetsConstants.notifyIcon,width: 20.w,),
          )
        ],
      ),

      drawer: Drawer(
        backgroundColor: AppColors.whiteColor,
        child: SafeArea(
          child: ListView(
            padding: EdgeInsets.zero,
            children: [

              Container(
                height: 130.h,
                color: AppColors.primaryColor,
                padding: EdgeInsets.symmetric(horizontal: 15.w),
                child: Row(
                  children: [

                    IconButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      icon: Icon(
                        Icons.arrow_back,
                        color: AppColors.whiteColor,
                        size: 18.sp,
                      ),
                    ),

                    Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppColors.whiteColor,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 8,
                          ),
                        ],
                      ),
                      child: CircleAvatar(
                        radius: 20.r,
                        backgroundColor: AppColors.whiteColor,
                        child: Image.asset(
                          AssetsConstants.personIcon,
                          width: 25.w,
                          height: 25.h,
                        ),
                      ),
                    ),

                    SizedBox(width: 10.w),

                    Text(
                      "Shazi & Co",
                      style: TextStyle(
                        color: AppColors.whiteColor,
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),

              // ================= PROFILE SECTION =================
              Container(
                height: 110.h,
                color: Colors.grey.withOpacity(0.08),
                padding: EdgeInsets.symmetric(
                  horizontal: 18.w,
                  vertical: 18.h,
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    Image.asset(
                      AssetsConstants.waveIcon,
                      width: 20.w,
                      height: 20.h,
                    ),

                    SizedBox(width: 6.w),

                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [

                          Text(
                            "Welcome Back",
                            style: TextStyle(
                              fontSize: 13.sp,
                              fontWeight: FontWeight.w500,
                              color: Colors.grey.shade600,
                            ),
                          ),

                          SizedBox(height: 4.h),

                          Text(
                            "Mohammad!",
                            style: TextStyle(
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w700,
                              color: Colors.black87,
                            ),
                          ),

                          SizedBox(height: 5.h),

                          Text(
                            "View Profile",
                            style: TextStyle(
                              fontSize: 13.sp,
                              fontWeight: FontWeight.w600,
                              color: AppColors.primaryColor,
                              decoration: TextDecoration.underline,
                              decorationColor: AppColors.primaryColor,
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Language
                    Container(
                      decoration: BoxDecoration(
                        color: AppColors.whiteColor,
                        borderRadius: BorderRadius.circular(20.r),
                        border: Border.all(
                          color: AppColors.primaryColor.withOpacity(0.1),
                        ),
                      ),
                      padding: EdgeInsets.symmetric(
                        vertical: 6.h,
                        horizontal: 10.w,
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [

                          Text(
                            "English",
                            style: TextStyle(
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w600,
                              color: AppColors.primaryColor,
                            ),
                          ),

                          SizedBox(width: 3.w),

                          Icon(
                            Icons.keyboard_arrow_down_sharp,
                            size: 15.sp,
                            color: AppColors.primaryColor,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 15.h),

              _drawerItem(
                icon: AssetsConstants.settingsIcon,
                title: "Settings",
              ),

              _drawerItem(
                icon: AssetsConstants.orderIcon,
                title: "My Orders",
              ),

              _drawerItem(
                icon: AssetsConstants.taskIcon,
                title: "My Tasks",
              ),

              _drawerItem(
                icon: AssetsConstants.attendanceIcon,
                title: "Attendance",
              ),

              _drawerItem(
                icon: AssetsConstants.logoutIcon,
                title: "Logout",
              ),

            ],
          ),
        ),
      ),

      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Padding(
          padding: EdgeInsets.all(16.sp),
          child: Column(
            children: [

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [

                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      Image.asset(
                        AssetsConstants.waveIcon,
                        width: 20.w,
                        height: 20.h,
                      ),

                      SizedBox(height: 5.h),

                      Text(
                        "Hello, Mohammad",
                        style: TextStyle(
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w500,
                          color: Colors.grey.shade600,
                        ),
                      ),

                      SizedBox(height: 5.h),

                      Text(
                        "Welcome Back",
                        style: TextStyle(
                          fontSize: 18.sp,
                          fontWeight: FontWeight.w700,
                          color: Colors.black87,
                        ),
                      ),
                    ],
                  ),

                  Padding(
                    padding:  EdgeInsets.only(right: 20.w),
                    child: Icon(Icons.person,
                    size: 120.sp,color: Colors.grey.withOpacity(0.3),),
                  ),
                ],
              ),

              SizedBox(height: 10.h),

              Container(
                width: double.infinity,
                padding: EdgeInsets.all(15.sp),
                decoration: BoxDecoration(
                  color: AppColors.whiteColor,
                  borderRadius: BorderRadius.circular(14.r),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.04),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [

                        Row(
                          children: [

                            Image.asset(
                              AssetsConstants.taskIcon,
                              width: 20.w,
                              height: 20.h,
                              color: Colors.black87,
                            ),

                            SizedBox(width: 8.w),

                            Text(
                              "Tasks",
                              style: TextStyle(
                                fontSize: 15.sp,
                                fontWeight: FontWeight.w600,
                                color: Colors.black87,
                              ),
                            ),
                          ],
                        ),

                        Row(
                          children: [

                            GestureDetector(
                              onTap : (){
                                Navigator.push(context, MaterialPageRoute(builder: (context)=> TaskScreen()));
                              },
                              child: Text(
                                "See All",
                                style: TextStyle(
                                  fontSize: 13.sp,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.primaryColor,
                                ),
                              ),
                            ),

                            SizedBox(width: 4.w),

                            Icon(
                              Icons.arrow_forward_rounded,
                              color: AppColors.primaryColor,
                              size: 16.sp,
                            ),
                          ],
                        ),
                      ],
                    ),

                    SizedBox(height: 15.h),

                    Divider(
                      height: 1.h,
                      color: Colors.grey.withOpacity(0.15),
                    ),

                    SizedBox(height: 15.h),

                    Row(
                      children: [

                        Expanded(
                          child: _taskStatus(
                            color: AppColors.primaryColor,
                            title: "New",
                            count: "23",
                          ),
                        ),

                        SizedBox(width: 20.w),

                        Expanded(
                          child: _taskStatus(
                            color: Colors.pink,
                            title: "In Progress",
                            count: "2",
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: 10.h),

                    Row(
                      children: [

                        Expanded(
                          child: _taskStatus(
                            color: Colors.red,
                            title: "Paused",
                            count: "6",
                          ),
                        ),

                        SizedBox(width: 20.w),

                        Expanded(
                          child: _taskStatus(
                            color: AppColors.primaryColor,
                            title: "Completed",
                            count: "2416",
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              SizedBox(height: 15.h),

              Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(
                  horizontal: 15.w,
                  vertical: 14.h,
                ),
                decoration: BoxDecoration(
                  color: AppColors.whiteColor,
                  borderRadius: BorderRadius.circular(14.r),
                  border: Border.all(
                    color: AppColors.blueColor,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.primaryColor.withOpacity(0.18),
                      blurRadius: 12,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: Padding(
                  padding:  EdgeInsets.symmetric(vertical: 25.h),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(
                        AssetsConstants.attendanceIcon,
                        width: 23.w,
                        height: 23.h,
                        color: AppColors.blueColor,
                      ),

                      SizedBox(width: 10.w),

                      Text(
                        "Mark Attendance",
                        style: TextStyle(
                          fontSize: 15.sp,
                          fontWeight: FontWeight.w600,
                          color: AppColors.blueColor,
                        ),
                      ),

                      Icon(
                        Icons.arrow_forward_rounded,
                        color: AppColors.whiteColor,
                        size: 20.sp,
                      ),
                    ],
                  ),
                ),
              ),

              SizedBox(height: 20.h),
            ],
          ),
        ),
      ),
    );
  }

  // TASK STATUS
  Widget _taskStatus({
    required String title,
    required String count,
    required Color color,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [

        Text(
          title,
          style: TextStyle(
            fontSize: 12.sp,
            fontWeight: FontWeight.w500,
            color: Colors.grey.shade600,
          ),
        ),

        Container(
          decoration: BoxDecoration(
            color: color.withOpacity(0.2),
            borderRadius: BorderRadius.circular(20.r),
          ),
          child: Padding(
            padding:  EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.sp),
            child: Text(
              count,
              style: TextStyle(
                fontSize: 12.sp,
                fontWeight: FontWeight.w700,
                color: Colors.black87,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _drawerItem({
    required String icon,
    required String title,
  }) {
    return ListTile(
      dense: true,
      contentPadding: EdgeInsets.symmetric(horizontal: 20.w),
      horizontalTitleGap: 5.w,

      leading: Image.asset(
        icon,
        width: 18.w,
        height: 18.h,
        color: Colors.grey.shade600,
      ),

      title: Text(
        title,
        style: TextStyle(
          fontSize: 14.sp,
          fontWeight: FontWeight.w600,
          color: Colors.grey.shade700,
        ),
      ),


      onTap: () {
        if (title == "logout") {
          Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=> LoginScreen()));
        }
      },
    );
  }
}