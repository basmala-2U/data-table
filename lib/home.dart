import 'package:flutter/material.dart';
import 'constants/app_colors.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // list of desserts with their calorie
  final List<Map<String, dynamic>> desserts = [
    {'name': 'Frozen yogurt', 'calories': 159, 'selected': false},
    {'name': 'Ice cream sandwich', 'calories': 237, 'selected': false},
    {'name': 'Eclair', 'calories': 262, 'selected': false},
    {'name': 'Cupcake', 'calories': 305, 'selected': false},
    {'name': 'Gingerbread', 'calories': 356, 'selected': false},
    {'name': 'Jelly bean', 'calories': 375, 'selected': false},
    {'name': 'Lollipop', 'calories': 392, 'selected': false},
    {'name': 'Honeycomb', 'calories': 408, 'selected': false},
    {'name': 'Donut', 'calories': 452, 'selected': false},
  ];

  // calculate total calories from selected items
  int getTotalCalories() {
    int total = 0;
    for (var dessert in desserts) {
      if (dessert['selected'] == true) {
        total += dessert['calories'] as int;
      }
    }
    return total;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.BGcolor,

      //app bar at the top
      appBar: AppBar(
        backgroundColor: AppColors.primaryColor,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: AppColors.whiteColor),
          onPressed: () {},
        ),
        title: Text(
          'Data tables',
          style: TextStyle(
            color: AppColors.whiteColor,
            fontSize: 20,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),

      // main body
      body: Column(
        children: [

          //nutrition table section
          Expanded(
            child: Container(
              margin: EdgeInsets.symmetric(horizontal: 24, vertical: 20),
              decoration: BoxDecoration(
                color: AppColors.whiteColor,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  // header text for nutrition section
                  Padding(
                    padding: EdgeInsets.all(20),
                    child: Text(
                      'Nutrition',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                        color: AppColors.blackColor,
                      ),
                    ),
                  ),

                  // scrollable data table
                  Expanded(
                    child: SingleChildScrollView(
                      child: DataTable(
                        headingRowHeight: 50,
                        columnSpacing: 16,
                        columns: [
                          DataColumn(
                            label: Text(
                              'Dessert (100g serving)',
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.grey[600],
                              ),
                            ),
                          ),
                          DataColumn(
                            label: Text(
                              'Calories',
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.grey[600],
                              ),
                            ),
                          ),
                        ],
                        rows: desserts.map((dessert) {
                          return DataRow(
                            selected: dessert['selected'],
                            onSelectChanged: (selected) {
                              // select/unselect row and update ui
                              setState(() {
                                dessert['selected'] = selected ?? false;
                              });
                            },
                            cells: [
                              DataCell(
                                Text(
                                  dessert['name'],
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: AppColors.blackColor,
                                  ),
                                ),
                              ),
                              DataCell(
                                Text(
                                  dessert['calories'].toString(),
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: AppColors.blackColor,
                                  ),
                                ),
                              ),
                            ],
                          );
                        }).toList(),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          //total calories display
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(25),
            decoration: BoxDecoration(
              color: AppColors.whiteColor,
              boxShadow: [
                BoxShadow(
                  color: Colors.grey,
                  blurRadius: 8,
                  offset: Offset(0, -2),
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Total Calories: ',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: AppColors.blackColor,
                  ),
                ),
                Text(
                  '${getTotalCalories()}',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: AppColors.primaryColor,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
