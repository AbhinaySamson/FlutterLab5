import 'package:flutter/material.dart';
import 'employee_data_model.dart';

class EmployeeResultsScreen extends StatelessWidget {
  const EmployeeResultsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final employee = ModalRoute.of(context)!.settings.arguments as Employee;
    final grosssalary = employee.basicSalary + employee.allowances;
    final netsalary = grosssalary - employee.deductions;

    return Scaffold(
      appBar: AppBar(
        title: Text("Employee Results Screen"),),
        body: Container(
          padding: EdgeInsets.all(20),
          child: Column(
            children: [
              Card(
                elevation: 4,
                margin: EdgeInsets.all(10),
                child: ListTile(
                  leading: Icon(Icons.person),
                  title: Text("Name: ${employee.name}"),
                  subtitle: Text("Employee Id: ${employee.id}"),
                ),
              ),
              Card(
                elevation: 4,
                margin: EdgeInsets.all(10),
                child: ListTile(
                  title: Text("Basic Salary: ${employee.basicSalary}"),
                  subtitle: Text("Allowances: ${employee.allowances}, Deductions: ${employee.deductions}"),
                ),
              ),
              Card(
                elevation: 4,
                margin: EdgeInsets.all(10),
                child: ListTile(
                  title: Text("Gross Salary: $grosssalary"),
                  subtitle: Text("Net Salary: $netsalary"),
                ),
              )
            ],
          ),
        ),
    );
  }
}