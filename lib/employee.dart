class Employee {
  int id;
  String fullName;
  DateTime birthday;
  String address;
  String phoneNumber;

  Employee({
    required this.id,
    required this.fullName,
    required this.birthday,
    required this.address,
    required this.phoneNumber,
  });

  @override
  String toString() {
    return 'ID: $id, Name: $fullName, Birthday: ${birthday.toIso8601String().split('T')[0]}, Address: $address, Phone: $phoneNumber';
  }
}

class EmployeeManager {
  List<Employee> _employees = [];

  void addNewEmployee(Employee employee) {
    _employees.add(employee);
    print('Employee ${employee.fullName} added successfully.\n');
  }

  List<Employee> getAllEmployee() {
    return _employees;
  }

  void updateEmployee(int id,
      {String? fullName,
      DateTime? birthday,
      String? address,
      String? phoneNumber}) {
    for (var emp in _employees) {
      if (emp.id == id) {
        if (fullName != null) emp.fullName = fullName;
        if (birthday != null) emp.birthday = birthday;
        if (address != null) emp.address = address;
        if (phoneNumber != null) emp.phoneNumber = phoneNumber;
        print('Employee with ID $id updated successfully.\n');
        return;
      }
    }
    print('Employee with ID $id not found.\n');
  }

  void showAllEmployee() {
    if (_employees.isEmpty) {
      print('No employees found.\n');
      return;
    }
    print('--- All Employees ---');
    for (var emp in _employees) {
      print(emp);
    }
    print('');
  }
}
