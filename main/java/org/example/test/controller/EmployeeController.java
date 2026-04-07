package org.example.test.controller;

import org.example.test.model.Employee;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;

import java.util.Arrays;
import java.util.List;

@Controller
@RequestMapping(value = {"/","/employees"})
public class EmployeeController {

    @GetMapping
    public String getEmployees(Model model) {
        List<Employee> employees = Arrays.asList(
                new Employee(1, "Nguyễn Việt Trung", "CEO", 12000.0),
                new Employee(2, "Đinh Quang Huy", "Nhân Viên", 8000.0),
                new Employee(3, "Nguyễn Đình Sơn", "Nhân Viên", 10000.0)
        );
        model.addAttribute("employees", employees);
        return "employee-list";
    }
}
