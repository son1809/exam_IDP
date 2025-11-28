import 'dart:io';
import 'package:dartexam/employee.dart';

void main() {
  EmployeeManager manager = EmployeeManager();

  while (true) {
    print('====== Employee Management System ======');
    print('1. Add New Employee');
    print('2. Get All Employees');
    print('3. Update Employee');
    print('4. Show All Employees');
    print('5. Exit');
    stdout.write('Enter your choice: ');
    String? choice = stdin.readLineSync();

    switch (choice) {
      case '1':
        addEmployeeInteractive(manager);
        break;
      case '2':
        getAllEmployeesInteractive(manager);
        break;
      case '3':
        updateEmployeeInteractive(manager);
        break;
      case '4':
        manager.showAllEmployee();
        break;
      case '5':
        print('Exiting...');
        return;
      default:
        print('Invalid choice. Please enter 1-5.\n');
    }
  }
}

void addEmployeeInteractive(EmployeeManager manager) {
  stdout.write('Enter ID: ');
  int id = int.parse(stdin.readLineSync()!);

  stdout.write('Enter Full Name: ');
  String name = stdin.readLineSync()!;

  stdout.write('Enter Birthday (yyyy-mm-dd): ');
  DateTime birthday = DateTime.parse(stdin.readLineSync()!);

  stdout.write('Enter Address: ');
  String address = stdin.readLineSync()!;

  stdout.write('Enter Phone Number: ');
  String phone = stdin.readLineSync()!;

  Employee emp = Employee(
      id: id, fullName: name, birthday: birthday, address: address, phoneNumber: phone);

  manager.addNewEmployee(emp);
}

void getAllEmployeesInteractive(EmployeeManager manager) {
  var employees = manager.getAllEmployee();
  if (employees.isEmpty) {
    print('No employees found.\n');
  } else {
    print('--- Employee List ---');
    for (var emp in employees) {
      print(emp);
    }
    print('');
  }
}

void updateEmployeeInteractive(EmployeeManager manager) {
  stdout.write('Enter ID of employee to update: ');
  int id = int.parse(stdin.readLineSync()!);

  stdout.write('Enter new Full Name (leave blank to keep unchanged): ');
  String? name = stdin.readLineSync();
  name = name!.isEmpty ? null : name;

  stdout.write('Enter new Birthday yyyy-mm-dd (leave blank to keep unchanged): ');
  String? birthdayInput = stdin.readLineSync();
  DateTime? birthday = birthdayInput!.isEmpty ? null : DateTime.parse(birthdayInput);

  stdout.write('Enter new Address (leave blank to keep unchanged): ');
  String? address = stdin.readLineSync();
  address = address!.isEmpty ? null : address;

  stdout.write('Enter new Phone Number (leave blank to keep unchanged): ');
  String? phone = stdin.readLineSync();
  phone = phone!.isEmpty ? null : phone;

  manager.updateEmployee(id,
      fullName: name, birthday: birthday, address: address, phoneNumber: phone);
}
