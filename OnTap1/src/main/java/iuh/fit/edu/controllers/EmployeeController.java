/*
 * @ (#) .java    1.0
 * Copyright (c)  IUH. All rights reserved.
 */
package iuh.fit.edu.controllers;

import iuh.fit.edu.entities.Company;
import iuh.fit.edu.entities.Employee;
import iuh.fit.edu.services.CompanyService;
import iuh.fit.edu.services.EmployeeService;
import org.springframework.format.annotation.DateTimeFormat;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;

/*
 * @description
 * @author: Huu Thai
 * @date:
 * @version: 1.0
 */
@Controller
@RequestMapping("/employees")
public class EmployeeController {
    private final EmployeeService employeeService;
    private final CompanyService companyService;

    public EmployeeController(EmployeeService employeeService, CompanyService companyService) {
        this.employeeService = employeeService;
        this.companyService = companyService;
    }

    @GetMapping
    public String getListEmployee(@RequestParam(value = "companyId", defaultValue = "-1") Long companyId, Model model) {
        List<Employee> employees = companyId == -1
                ? this.employeeService.handleFindAll()
                : this.employeeService.handleFindByCompanyId(companyId);
        List<Company> companies = this.companyService.handleFindAll();
        model.addAttribute("employees", employees);
        model.addAttribute("companies", companies);
        model.addAttribute("companyId", companyId);
        return "list";
    }
    @PostMapping
    public String getListEmployeeFromKeyWordOrDate(@RequestParam("action") String action,
                                                   @RequestParam(value = "keyWord", required = false) String keyWord,
                                                   @RequestParam(value = "fromDate", required = false) LocalDate fromDate,
                                                   @RequestParam(value = "toDate", required = false)  LocalDate toDate,
                                                   Model model){
        List<Employee> employees = new ArrayList<>();

        if ("searchDate".equals(action)) {
            employees = employeeService.handleFindByDate(fromDate, toDate);
        } else if ("searchKeyWord".equals(action)) {
            employees = employeeService.handleFindByKeyWord(keyWord);
        }

        List<Company> companies = companyService.handleFindAll();

        model.addAttribute("employees", employees);
        model.addAttribute("companies", companies);
        model.addAttribute("fromDate", fromDate);
        model.addAttribute("toDate", toDate);
        model.addAttribute("keyWord", keyWord);

        return "list";

    }

    @GetMapping("/add")
    public String getAddEmployeePage(Model model) {
        List<Company> companies = this.companyService.handleFindAll();
        model.addAttribute("employee", new Employee());
        model.addAttribute("companies", companies);
        return "add";
    }

    @PostMapping("/add")
    public String addEmployee(@ModelAttribute("employee") Employee employee) {
        Employee newEmployee = this.employeeService.handleSaveEmployee(employee);
        if (newEmployee != null) {
            return "redirect:/employees";
        }
        return "redirect:/employees/add";
    }

    @GetMapping("/update/{id}")
    public String getUpdateEmployeePage(@PathVariable("id") Long id, Model model) {
        List<Company> companies = this.companyService.handleFindAll();
        Employee employee = this.employeeService.handleFindById(id);
        model.addAttribute("employee", employee);
        model.addAttribute("companies", companies);
        return "update";
    }

    @PostMapping("/update/{id}")
    public String updateEmployee(@ModelAttribute("employee") Employee employee) {
        Employee updatedEmployee = this.employeeService.handleSaveEmployee(employee);
        if (updatedEmployee != null) {
            return "redirect:/employees";
        }
        return "redirect:/employees/update/{id}";
    }
    @PostMapping("/delete/{id}")
    public String deleteEmployee(@PathVariable("id") Long id){
        this.employeeService.handleDeleteEmployee(id);
        return "redirect:/employees";
    }


}
