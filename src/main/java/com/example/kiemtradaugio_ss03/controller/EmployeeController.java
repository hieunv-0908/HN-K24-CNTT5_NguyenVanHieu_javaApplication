package com.example.kiemtradaugio_ss03.controller;

import com.example.kiemtradaugio_ss03.modal.Employee;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

import java.util.ArrayList;
import java.util.List;

@Controller
public class EmployeeController {

    @GetMapping("/employees")
    public String getEmployees(Model model) {

        List<Employee> employees = new ArrayList<>();
        employees.add(new Employee(1, "John", "IT", 5000));
        employees.add(new Employee(2, "Jane", "HR", 6000));
        employees.add(new Employee(3, "Jack", "Marketing", 7000));

        model.addAttribute("employees", employees);

        return "employee-list";
    }
}
