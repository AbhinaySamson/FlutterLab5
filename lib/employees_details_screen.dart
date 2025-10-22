import 'package:flutter/material.dart';
import 'employee_data_model.dart';

class EmployeesDetailsScreen extends StatefulWidget {
  const EmployeesDetailsScreen({super.key});

  @override
  State<EmployeesDetailsScreen> createState() => _EmployeesDetailsScreenState();
}

class _EmployeesDetailsScreenState extends State<EmployeesDetailsScreen> {

  final _formkey = GlobalKey<FormState>();
  final _namecontroller = TextEditingController();
  final _idcontroller = TextEditingController();
  final _basicsalarycontroller = TextEditingController();
  final _allowancescontroller = TextEditingController();
  final _deductionscontroller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Employee Details Form"),),
      body: Container(
        padding: EdgeInsets.all(20),
        child: Form(
          key: _formkey,
          child: SingleChildScrollView(
            child: Column(
              children: [
                TextFormField(
                  controller: _namecontroller,
                  decoration: InputDecoration(
                    labelText: "Enter Name",
                    border: OutlineInputBorder()
                  ),
                  validator: (value) {
                    if(value == null || value.isEmpty){
                      return "Enter your name";
                    }
                    return null;
                  },
                ),
                SizedBox(height: 20,),
                TextFormField(
                  controller: _idcontroller,
                  decoration: InputDecoration(
                    labelText: "Enter ID",
                    border: OutlineInputBorder()
                  ),
                  validator: (value) {
                    if(value == null || value.isEmpty){
                      return "Enter your ID";
                    }
                    return null;
                  },
                ),
                SizedBox(height: 20,),
                TextFormField(
                  controller: _basicsalarycontroller,
                  decoration: InputDecoration(
                    labelText: "Enter Basic Salary",
                    border: OutlineInputBorder()
                  ),
                  validator: (value) {
                    if(value == null || value.isEmpty){
                      return "Enter your salary";
                    }
                    return null;
                  },
                ),
                SizedBox(height: 20,),
                TextFormField(
                  controller: _allowancescontroller,
                  decoration: InputDecoration(
                    labelText: "Enter Allowances",
                    border: OutlineInputBorder()
                  ),
                  validator: (value) {
                    if(value == null || value.isEmpty){
                      return "Enter your allowancws";
                    }
                    return null;
                  },
                ),
                SizedBox(height: 20,),
                TextFormField(
                  controller: _deductionscontroller,
                  decoration: InputDecoration(
                    labelText: "Enter Deductions",
                    border: OutlineInputBorder()
                  ),
                  validator: (value) {
                    if(value == null || value.isEmpty){
                      return "Enter your deductions";
                    }
                    return null;
                  },
                ),
                SizedBox(height: 20,),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(),
                  onPressed: (){
                    if(_formkey.currentState!.validate()){
                      final employee = Employee(
                        name: _namecontroller.text,
                        id: int.parse(_idcontroller.text),
                        basicSalary: int.parse(_basicsalarycontroller.text),
                        allowances: int.parse(_allowancescontroller.text),
                        deductions: int.parse(_deductionscontroller.text),
                      );
                      Navigator.pushNamed(
                        context, '/result',
                        arguments: employee
                      );
                    }
                  },
                  child: Text("Submit Details"))
              ],
            ),
          )),
      ),
    );
  }
}