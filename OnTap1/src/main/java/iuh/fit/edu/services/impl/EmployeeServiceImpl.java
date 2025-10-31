/*
 * @ (#) .java    1.0
 * Copyright (c)  IUH. All rights reserved.
 */
package iuh.fit.edu.services.impl;

import iuh.fit.edu.entities.Employee;
import iuh.fit.edu.repositories.EmployeeRepository;
import org.springframework.stereotype.Service;

import java.time.LocalDate;
import java.util.List;

/*
 * @description
 * @author: Huu Thai
 * @date:
 * @version: 1.0
 */
@Service
public class EmployeeServiceImpl implements iuh.fit.edu.services.EmployeeService {
    private final EmployeeRepository employeeRepository;

    public EmployeeServiceImpl(EmployeeRepository employeeRepository) {
        this.employeeRepository = employeeRepository;
    }

    @Override
    public Employee handleSaveEmployee(Employee employee){
        return this.employeeRepository.save(employee);
    }
    @Override
    public void handleDeleteEmployee(Long id){
        this.employeeRepository.deleteById(id);
    }
    @Override
    public List<Employee> handleFindAll(){
        return this.employeeRepository.findAll();
    }
    @Override
    public Employee handleFindById(Long id){
        return this.employeeRepository.findById(id).orElse(null);
    }
    @Override
    public List<Employee> handleFindByCompanyId(Long id){
        return this.employeeRepository.findByCompany_Id(id);
    }
    @Override
    public List<Employee> handleFindByKeyWord(String keyWord){
        return this.employeeRepository.findByKeyWord(keyWord);
    }
    @Override
    public List<Employee> handleFindByDate(LocalDate fromDate, LocalDate toDate){
        return this.employeeRepository.findByDobBetween(fromDate, toDate);
    }
}
