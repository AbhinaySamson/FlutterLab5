import 'package:flutter/material.dart';
import 'employees_details_screen.dart';
import 'employee_results_screen.dart';
void main() {
  runApp(MaterialApp(
    title: "Employee Details Form",
    initialRoute: '/',
    routes: {
      '/' : (context) => EmployeesDetailsScreen(),
      '/result' : (context) => EmployeeResultsScreen(),


    },
  ));
}
