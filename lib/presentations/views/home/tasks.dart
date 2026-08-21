import 'package:flovix_workforce/utils/app_colors.dart';
import 'package:flovix_workforce/utils/app_constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TaskScreen extends StatefulWidget {
  const TaskScreen({super.key});

  @override
  State<TaskScreen> createState() => _TaskScreenState();
}

class _TaskScreenState extends State<TaskScreen> {

  // TASK DATA
  final List<Map<String, dynamic>> tasks = [
    {
      "order": "#1",
      "time": "Today, 8:00 AM",
      "status": "New",
      "statusColor": Colors.blue,
      "description":
      "Safety inspection for Unit 4 completed. All electrical systems verified and signed off.",
      "expectedTime": "2h 30mins",
      "completionTime": "—",
      "buttonText": "Start Task",
      "buttonColor": Colors.black,
      "icon": Icons.play_arrow,
    },
    {
      "order": "#2",
      "time": "Today, 9:30 AM",
      "status": "Pending",
      "statusColor": Colors.orange,
      "description":
      "Safety inspection for Unit 4 completed. All electrical systems verified and signed off.",
      "expectedTime": "2h 30mins",
      "completionTime": "—",
      "buttonText": "Start Task",
      "buttonColor": Colors.black,
      "icon": Icons.play_arrow,
    },
    {
      "order": "#3",
      "time": "Today, 11:00 AM",
      "status": "In Progress",
      "statusColor": Colors.orange,
      "description":
      "Safety inspection for Unit 4 completed. All electrical systems verified and signed off.",
      "expectedTime": "2h 30mins",
      "completionTime": "1h 15mins",
      "buttonText": "Pause",
      "buttonColor": Colors.black,
      "icon": Icons.pause,
      "secondButton": "Complete",
    },
    {
      "order": "#4",
      "time": "Today, 1:30 PM",
      "status": "Overdue",
      "statusColor": Colors.red,
      "description":
      "Safety inspection for Unit 4 completed. All electrical systems verified and signed off.",
      "expectedTime": "2h 30mins",
      "completionTime": "1h 15mins",
      "buttonText": "Resume",
      "buttonColor": Colors.black,
      "icon": Icons.play_arrow,
      "extraText": "Due 30 mins ago",
    },
    {
      "order": "#5",
      "time": "Today, 3:30 PM",
      "status": "Completed",
      "statusColor": Colors.green,
      "description":
      "Safety inspection for Unit 4 completed. All electrical systems verified and signed off.",
      "expectedTime": "2h 30mins",
      "completionTime": "2h 20mins",
      "buttonText": "Completed",
      "buttonColor": Colors.green,
      "icon": Icons.check,
    },

    // Example Approved task
    {
      "order": "#6",
      "time": "Today, 4:30 PM",
      "status": "Approved",
      "statusColor": Colors.green,
      "description":
      "Maintenance task reviewed and approved by the supervisor.",
      "expectedTime": "1h 30mins",
      "completionTime": "1h 20mins",
      "buttonText": "Approved",
      "buttonColor": Colors.green,
      "icon": Icons.check_circle,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 5,
      child: Scaffold(
        backgroundColor: Colors.white,
        // APP BAR
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          title: Text(
            "Tasks",
            style: TextStyle(
              fontSize: 22.sp,
              fontWeight: FontWeight.w700,
              color: Colors.black,
            ),
          ),
          actions: [
            Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.grey.withOpacity(0.12),
              ),
              child: Padding(
                padding: EdgeInsets.all(8.sp),
                child: Image.asset(
                  AssetsConstants.searchIcon,
                  width: 18.w,
                ),
              ),
            ),

            SizedBox(width: 5.w),

            Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.darkColor,
              ),
              child: Padding(
                padding: EdgeInsets.all(8.sp),
                child: Image.asset(
                  AssetsConstants.notifyIcon,
                  color: AppColors.whiteColor,
                  width: 18.w,
                ),
              ),
            ),

            SizedBox(width: 10.w),
          ],
        ),
        // BODY
        body: Column(
          children: [
            // FILTER SECTION
            Container(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Column(
                children: [
                  Divider(
                    color: Colors.grey.shade200,
                    height: 1.h,
                  ),

                  SizedBox(height: 12.h),
                  // SEARCH
                  TextField(
                    decoration: InputDecoration(
                      fillColor: Colors.grey.withOpacity(0.08),
                      filled: true,
                      hintText: "Search here....",
                      hintStyle: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w500,
                        color: Colors.grey,
                      ),

                      prefixIcon: Icon(
                        Icons.search,
                        color: Colors.grey,
                        size: 20.sp,
                      ),

                      contentPadding: EdgeInsets.symmetric(
                        vertical: 14.h,
                      ),

                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(100.r),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),

                  SizedBox(height: 15.h),
                  // ORDER + DATE
                  Row(
                    children: [
                      // ORDER
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [

                            Text(
                              "ORDER",
                              style: TextStyle(
                                fontSize: 11.sp,
                                fontWeight: FontWeight.w600,
                                color: Colors.grey.shade600,
                              ),
                            ),

                            SizedBox(height: 5.h),

                            Container(
                              height: 45.h,
                              padding: EdgeInsets.symmetric(
                                horizontal: 12.w,
                              ),

                              decoration: BoxDecoration(
                                borderRadius:
                                BorderRadius.circular(12.r),

                                border: Border.all(
                                  color: Colors.grey.shade200,
                                ),
                              ),

                              child: Row(
                                children: [

                                  Expanded(
                                    child: Text(
                                      "Order",
                                      style: TextStyle(
                                        fontSize: 13.sp,
                                        color: Colors.grey,
                                      ),
                                    ),
                                  ),

                                  Icon(
                                    Icons.keyboard_arrow_down,
                                    color: Colors.grey,
                                    size: 20.sp,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),

                      SizedBox(width: 12.w),

                      // DATE
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [

                            Text(
                              "DATE",
                              style: TextStyle(
                                fontSize: 11.sp,
                                fontWeight: FontWeight.w600,
                                color: Colors.grey.shade600,
                              ),
                            ),

                            SizedBox(height: 5.h),

                            Container(
                              height: 45.h,
                              padding: EdgeInsets.symmetric(
                                horizontal: 12.w,
                              ),

                              decoration: BoxDecoration(
                                borderRadius:
                                BorderRadius.circular(12.r),

                                border: Border.all(
                                  color: Colors.grey.shade200,
                                ),
                              ),

                              child: Row(
                                children: [

                                  Expanded(
                                    child: Text(
                                      "Today",
                                      style: TextStyle(
                                        fontSize: 13.sp,
                                        color: Colors.grey,
                                      ),
                                    ),
                                  ),

                                  Icon(
                                    Icons.calendar_today_outlined,
                                    color: Colors.grey,
                                    size: 17.sp,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 15.h),
                  // STATUS
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "Status",
                      style: TextStyle(
                        fontSize: 15.sp,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),

                  SizedBox(height: 8.h),

                  SizedBox(
                    height: 38.h,

                    child: TabBar(
                      isScrollable: true,
                      tabAlignment: TabAlignment.start,

                      indicator: BoxDecoration(
                        color: Colors.black,
                        borderRadius: BorderRadius.circular(30.r),
                      ),

                      indicatorSize: TabBarIndicatorSize.tab,
                      dividerColor: Colors.transparent,

                      labelColor: Colors.white,
                      unselectedLabelColor: Colors.black87,

                      labelStyle: TextStyle(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w600,
                      ),

                      unselectedLabelStyle: TextStyle(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w500,
                      ),

                      tabs: const [
                        Tab(text: "All"),
                        Tab(text: "Pending"),
                        Tab(text: "In Progress"),
                        Tab(text: "Completed"),
                        Tab(text: "Approved"),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 15.h),
            // TODAY'S TASKS TITLE
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),

              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [

                  Text(
                    "Today's Tasks",
                    style: TextStyle(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w700,
                    ),
                  ),

                  Text(
                    "${tasks.length} Total",
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: Colors.grey.shade600,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 10.h),

            // TASK LIST ACCORDING TO STATUS
            Expanded(
              child: TabBarView(
                children: [
                  // ALL
                  _buildTaskList(
                    tasks,
                  ),
                  // PENDING
                  _buildTaskList(
                    tasks
                        .where(
                          (task) => task["status"] == "Pending",
                    )
                        .toList(),
                  ),

                  // IN PROGRESS
                  _buildTaskList(
                    tasks
                        .where(
                          (task) => task["status"] == "In Progress",
                    )
                        .toList(),
                  ),
                  // COMPLETED
                  _buildTaskList(
                    tasks
                        .where(
                          (task) => task["status"] == "Completed",
                    )
                        .toList(),
                  ),
                  // APPROVED
                  _buildTaskList(
                    tasks
                        .where(
                          (task) => task["status"] == "Approved",
                    )
                        .toList(),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // BUILD TASK LIST
  Widget _buildTaskList(
      List<Map<String, dynamic>> taskList,
      ) {
    if (taskList.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            Icon(
              Icons.task_alt_outlined,
              size: 50.sp,
              color: Colors.grey.shade400,
            ),

            SizedBox(height: 10.h),

            Text(
              "No tasks found",
              style: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.w600,
                color: Colors.grey.shade600,
              ),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: EdgeInsets.symmetric(
        horizontal: 16.w,
        vertical: 5.h,
      ),

      itemCount: taskList.length,

      itemBuilder: (context, index) {

        final task = taskList[index];

        return _taskCard(
          order: task["order"],
          time: task["time"],
          status: task["status"],
          statusColor: task["statusColor"],
          description: task["description"],
          expectedTime: task["expectedTime"],
          completionTime: task["completionTime"],
          buttonText: task["buttonText"],
          buttonColor: task["buttonColor"],
          icon: task["icon"],
          secondButton: task["secondButton"],
          extraText: task["extraText"],
        );
      },
    );
  }

  // TASK CARD

  Widget _taskCard({
    required String order,
    required String time,
    required String status,
    required Color statusColor,
    required String description,
    required String expectedTime,
    required String completionTime,
    required String buttonText,
    required Color buttonColor,
    required IconData icon,
    String? secondButton,
    String? extraText,
  }) {
    return Container(
      margin: EdgeInsets.only(bottom: 12.h),

      padding: EdgeInsets.all(14.sp),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius: BorderRadius.circular(15.r),

        border: Border.all(
          color: Colors.grey.shade200,
        ),

        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ORDER + TIME

          Row(
            children: [

              Text(
                "Order $order",
                style: TextStyle(
                  fontSize: 12.sp,
                  color: Colors.grey.shade700,
                  fontWeight: FontWeight.w600,
                ),
              ),

              SizedBox(width: 8.w),

              Text(
                "•",
                style: TextStyle(
                  color: Colors.grey,
                ),
              ),

              SizedBox(width: 8.w),

              Text(
                "Plant (Unit)",
                style: TextStyle(
                  fontSize: 12.sp,
                  color: Colors.grey.shade700,
                  fontWeight: FontWeight.w600,
                ),
              ),

              const Spacer(),

              Text(
                time,
                style: TextStyle(
                  fontSize: 12.sp,
                  color: Colors.grey.shade600,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),

          SizedBox(height: 14.h),
          // STATUS CHIP
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: 10.w,
              vertical: 6.h,
            ),

            decoration: BoxDecoration(
              color: statusColor.withOpacity(0.08),

              borderRadius: BorderRadius.circular(30.r),

              border: Border.all(
                color: statusColor.withOpacity(0.2),
              ),
            ),

            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [

                Container(
                  width: 6.w,
                  height: 6.w,

                  decoration: BoxDecoration(
                    color: statusColor,
                    shape: BoxShape.circle,
                  ),
                ),

                SizedBox(width: 6.w),

                Text(
                  status,
                  style: TextStyle(
                    fontSize: 11.sp,
                    color: statusColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),

          SizedBox(height: 12.h),
          // DESCRIPTION
          Text(
            description,
            style: TextStyle(
              fontSize: 13.sp,
              height: 1.4,
              color: Colors.black87,
              fontWeight: FontWeight.w400,
            ),
          ),

          SizedBox(height: 12.h),

          Divider(
            color: Colors.grey.shade200,
            height: 1.h,
          ),

          SizedBox(height: 12.h),
          // TIME INFORMATION
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    Text(
                      "Expected time",
                      style: TextStyle(
                        fontSize: 11.sp,
                        color: Colors.grey.shade600,
                        fontWeight: FontWeight.w500,
                      ),
                    ),

                    SizedBox(height: 5.h),

                    Text(
                      expectedTime,
                      style: TextStyle(
                        fontSize: 13.sp,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [

                    Text(
                      "Completion time",
                      style: TextStyle(
                        fontSize: 11.sp,
                        color: Colors.grey.shade600,
                        fontWeight: FontWeight.w500,
                      ),
                    ),

                    SizedBox(height: 5.h),

                    Text(
                      completionTime,
                      style: TextStyle(
                        fontSize: 13.sp,
                        fontWeight: FontWeight.w700,

                        color: status == "Completed"
                            ? Colors.green
                            : status == "Overdue"
                            ? Colors.red
                            : Colors.black,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          SizedBox(height: 12.h),
          // BUTTONS
          Row(
            children: [

              ElevatedButton.icon(
                onPressed: () {},

                icon: Icon(
                  icon,
                  size: 15.sp,
                ),

                label: Text(
                  buttonText,
                  style: TextStyle(
                    fontSize: 11.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),

                style: ElevatedButton.styleFrom(
                  backgroundColor: buttonColor,
                  foregroundColor: Colors.white,
                  elevation: 0,

                  padding: EdgeInsets.symmetric(
                    horizontal: 12.w,
                    vertical: 9.h,
                  ),

                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20.r),
                  ),
                ),
              ),

              // SECOND BUTTON

              if (secondButton != null) ...[
                SizedBox(width: 8.w),

                ElevatedButton(
                  onPressed: () {},

                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    foregroundColor: Colors.white,
                    elevation: 0,

                    padding: EdgeInsets.symmetric(
                      horizontal: 14.w,
                      vertical: 9.h,
                    ),

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20.r),
                    ),
                  ),

                  child: Text(
                    secondButton,
                    style: TextStyle(
                      fontSize: 11.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],

              // EXTRA TEXT

              if (extraText != null) ...[
                SizedBox(width: 10.w),

                Text(
                  extraText,
                  style: TextStyle(
                    fontSize: 10.sp,
                    color: Colors.grey.shade700,
                  ),
                ),
              ],

              const Spacer(),

              // ARROW BUTTON

              Container(
                width: 38.w,
                height: 38.w,

                decoration: BoxDecoration(
                  color: AppColors.darkColor,
                  borderRadius: BorderRadius.circular(10.r),
                ),

                child: Icon(
                  Icons.visibility_outlined,
                  color: Colors.white,
                  size: 19.sp,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}