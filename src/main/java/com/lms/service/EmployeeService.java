package com.lms.service;

import com.lms.entity.Employee;
import com.lms.repository.EmployeeRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.Optional;

@Service
@Transactional
public class EmployeeService {

    @Autowired
    private EmployeeRepository employeeRepository;

    public List<Employee> getAllEmployees() {
        return employeeRepository.findAll();
    }

    public Optional<Employee> getEmployeeById(Long id) {
        return employeeRepository.findById(id);
    }

    public Employee saveEmployee(Employee employee) {
        if (employee.getEmail() != null && employeeRepository.existsByEmail(employee.getEmail())) {
            if (employee.getEmployeeId() == null || 
                !employeeRepository.findById(employee.getEmployeeId())
                    .map(e -> e.getEmail().equals(employee.getEmail()))
                    .orElse(false)) {
                throw new IllegalArgumentException("Email already exists");
            }
        }
        return employeeRepository.save(employee);
    }

    public Employee updateEmployee(Long id, Employee employeeDetails) {
        Employee employee = employeeRepository.findById(id)
                .orElseThrow(() -> new IllegalArgumentException("Employee not found with id: " + id));
        
        employee.setEmployeeName(employeeDetails.getEmployeeName());
        employee.setDepartment(employeeDetails.getDepartment());
        employee.setDesignation(employeeDetails.getDesignation());
        
        // Check if email is being changed and if new email already exists
        if (!employee.getEmail().equals(employeeDetails.getEmail())) {
            if (employeeRepository.existsByEmail(employeeDetails.getEmail())) {
                throw new IllegalArgumentException("Email already exists");
            }
            employee.setEmail(employeeDetails.getEmail());
        }
        
        return employeeRepository.save(employee);
    }

    public void deleteEmployee(Long id) {
        Employee employee = employeeRepository.findById(id)
                .orElseThrow(() -> new IllegalArgumentException("Employee not found with id: " + id));
        
        // Check if employee has any leave applications
        if (employee.getLeaveApplications() != null && !employee.getLeaveApplications().isEmpty()) {
            throw new IllegalArgumentException("Cannot delete employee with existing leave applications");
        }
        
        employeeRepository.deleteById(id);
    }

    public Optional<Employee> getEmployeeByEmail(String email) {
        return employeeRepository.findByEmail(email);
    }
}
